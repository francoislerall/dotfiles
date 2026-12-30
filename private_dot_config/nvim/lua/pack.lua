-- Minimal plugin loading on top of Neovim's built-in |vim.pack|.
--
-- Every file under `lua/plugins/` returns one or more plugin specs:
--
--   { 'owner/repo', deps = { ... }, opts = { ... }, config = function() ... end }
--
-- Supported keys:
--   src / [1]        Repository (short 'owner/repo' or a full URL)
--   name             Directory name override (defaults to the repository name)
--   version/branch   Git branch, tag, or commit to follow
--   deps             Plugin specs that must be loaded first
--   enabled/cond     Skip the plugin when false (or a function returning false)
--   opts             Passed to `require(module).setup(opts)`
--   main             Module name to use for `opts` (defaults to the plugin name)
--   config           `true` for `setup()`, or a function called after loading
--   init             Function called after loading, before any `config`
--   keys             Keymaps to register after loading

local M = {}

local config_dir = vim.fn.stdpath 'config'
local plugins_dir = config_dir .. '/lua/plugins'

local specs = {}
local by_name = {}
local collected = false

local function module_name(name)
  return (name:gsub('%.nvim$', ''))
end

local function repo_name(src)
  return (src:gsub('%.git$', ''):match '[^/]+$')
end

local function is_enabled(value)
  if type(value) == 'function' then
    local ok, result = pcall(value)
    return ok and result
  end
  return value ~= false
end

---@param raw table|string
---@return table|nil
local function normalize(raw)
  local spec = type(raw) == 'string' and { src = raw } or vim.deepcopy(raw)
  local src = spec.src or spec[1]
  if not src then
    return nil
  end

  if not src:match '^%w[%w+.-]*://' and not src:match '^git@' then
    src = 'https://github.com/' .. src
  end
  if not src:match '%.git$' then
    src = src .. '.git'
  end

  local name = spec.name or repo_name(src)

  return {
    src = src,
    name = name,
    module = spec.main or module_name(name),
    version = spec.version or spec.branch,
    deps = spec.deps or spec.dependencies or {},
    opts = spec.opts,
    config = spec.config,
    init = spec.init,
    keys = spec.keys,
    enabled = spec.enabled,
    cond = spec.cond,
  }
end

local register

---@param raw table|string
register = function(raw)
  local spec = normalize(raw)
  if not spec then
    return
  end
  if not is_enabled(spec.enabled) or not is_enabled(spec.cond) then
    return
  end

  local existing = by_name[spec.name]
  if existing then
    -- A plugin can first appear as a dependency (bare spec) and later as a
    -- full spec in its own file. Keep the first position, fill in the rest.
    for _, dep in ipairs(spec.deps) do
      register(dep)
    end
    for _, field in ipairs { 'opts', 'config', 'init', 'keys' } do
      if existing[field] == nil then
        existing[field] = spec[field]
      end
    end
    existing.version = existing.version or spec.version
    return
  end

  -- Register before recursing so dependency cycles cannot hang.
  by_name[spec.name] = spec
  for _, dep in ipairs(spec.deps) do
    register(dep)
  end
  specs[#specs + 1] = spec
end

---Collect every plugin spec, dependencies first.
---@return table[]
function M.collect()
  if collected then
    return specs
  end
  collected = true

  local files = {}
  for name, kind in vim.fs.dir(plugins_dir, { depth = math.huge }) do
    if kind == 'file' and name:match '%.lua$' then
      files[#files + 1] = vim.fs.joinpath(plugins_dir, name)
    end
  end
  table.sort(files)

  for _, file in ipairs(files) do
    local mod = file:sub(#config_dir + 1):gsub('^/lua/', ''):gsub('%.lua$', ''):gsub('/', '.')
    local ok, chunk = pcall(require, mod)
    if not ok then
      error(('Failed to load plugin spec %s:\n%s'):format(mod, chunk))
    end

    local next_key = next(chunk, 1)
    local is_single = chunk.src ~= nil
      or (type(chunk[1]) == 'string' and type(next_key) == 'string')
    if is_single then
      register(chunk)
    else
      for _, raw in ipairs(chunk) do
        register(raw)
      end
    end
  end

  return specs
end

local function run_init(spec)
  if type(spec.init) == 'function' then
    spec.init()
  end
end

local function run_config(spec)
  if spec.config == true then
    require(spec.module).setup()
  elseif type(spec.config) == 'function' then
    spec.config()
  elseif spec.opts ~= nil then
    local opts = type(spec.opts) == 'function' and spec.opts() or spec.opts
    require(spec.module).setup(opts)
  end
end

local function register_keys(spec)
  if type(spec.keys) ~= 'table' then
    return
  end
  for _, key in ipairs(spec.keys) do
    local lhs = key[1] or key.lhs
    local rhs = key[2] or key.rhs
    if lhs and rhs then
      vim.keymap.set(key.mode or 'n', lhs, rhs, { desc = key.desc, remap = key.remap })
    end
  end
end

-- Commands that need to run after a plugin is installed or updated.
local builds = {
  LuaSnip = { 'make', 'install_jsregexp' },
  ['telescope-fzf-native.nvim'] = { 'make' },
}

local function register_build_hooks()
  vim.api.nvim_create_autocmd('PackChanged', {
    group = vim.api.nvim_create_augroup('pack-builds', { clear = true }),
    callback = function(ev)
      local cmd = builds[ev.data.spec.name]
      if not cmd or (ev.data.kind ~= 'install' and ev.data.kind ~= 'update') then
        return
      end
      local ok, result = pcall(function()
        return vim.system(cmd, { cwd = ev.data.path }):wait()
      end)
      if not ok or (result and result.code ~= 0) then
        vim.notify(('Build failed for %s'):format(ev.data.spec.name), vim.log.levels.WARN)
      end
    end,
  })
end

---Install (if needed), load, and configure every plugin.
function M.setup()
  local list = M.collect()

  register_build_hooks()

  local pack_specs = {}
  for _, spec in ipairs(list) do
    pack_specs[#pack_specs + 1] = { src = spec.src, name = spec.name, version = spec.version }
  end

  vim.pack.add(pack_specs, { load = true, confirm = false })

  for _, spec in ipairs(list) do
    run_init(spec)
  end

  for _, spec in ipairs(list) do
    local ok, err = pcall(run_config, spec)
    if not ok then
      vim.notify(('Error configuring %s:\n%s'):format(spec.name, err), vim.log.levels.ERROR)
    end
  end

  for _, spec in ipairs(list) do
    register_keys(spec)
  end
end

return M
