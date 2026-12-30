vim.opt_local.expandtab = false
vim.opt_local.shiftwidth = 4
vim.opt_local.tabstop = 4

local jdtls = require 'jdtls'

local home = os.getenv 'HOME'
local jdtls_path = home .. '/.local/share/nvim/mason/packages/jdtls'
local config_path = jdtls_path .. '/config_linux'
local plugins_path = jdtls_path .. '/plugins'
local launcher_jar = vim.fn.glob(plugins_path .. '/org.eclipse.equinox.launcher_*.jar')

local workspace_dir = home .. '/.cache/jdtls/workspace/' .. vim.fn.fnamemodify(vim.fn.getcwd(), ':p:h:t')
local root_dir = vim.fs.root(0, { 'pom.xml' })

local lombok_path = home .. '/.m2/repository/org/projectlombok/lombok/1.18.32/lombok-1.18.32.jar'
local style_path = home .. '/.config/nvim/format/intellij-java-google-style.xml'

local config = {
  cmd = {
    'java',
    '-Declipse.application=org.eclipse.jdt.ls.core.id1',
    '-Dosgi.bundles.defaultStartLevel=4',
    '-Declipse.product=org.eclipse.jdt.ls.core.product',
    '-Dlog.protocol=true',
    '-Dlog.level=ALL',
    '-javaagent:' .. lombok_path,
    '-Xmx1g',
    '--add-modules=ALL-SYSTEM',
    '--add-opens', 'java.base/java.util=ALL-UNNAMED',
    '--add-opens', 'java.base/java.lang=ALL-UNNAMED',
    '-jar', launcher_jar,
    '-configuration', config_path,
    '-data', workspace_dir,
  },

  root_dir = root_dir,

  settings = {
    java = {
      project = {
        referencedLibraries = {},
      },
      format = {
        enabled = true,
        settings = {
          url = style_path,
          profile = 'GoogleStyle',
        },
      },
      completion = {
        importOrder = { '#', 'java', 'javax', 'org', 'com', '' },
      },
      sources = {
        organizeImports = {
          starThreshold = 9999,
          staticStarThreshold = 9999,
        },
      },
    },
  },

  init_options = {
    bundles = {},
  },
}

jdtls.start_or_attach(config)

vim.keymap.set('n', '<leader>f', function()
  require('jdtls').organize_imports()
  vim.defer_fn(function()
    vim.lsp.buf.format { async = true, name = 'jdtls' }
  end, 200)
end, { buffer = true, desc = '[F]ormat + organize imports' })
