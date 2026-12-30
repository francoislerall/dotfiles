return {
  {
    'nvim-telescope/telescope.nvim',
    version = 'master',
    deps = {
      'nvim-lua/plenary.nvim',
      {
        'nvim-telescope/telescope-fzf-native.nvim',
        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
      { 'nvim-telescope/telescope-live-grep-args.nvim' },
    },
    config = function()
      require('telescope').setup {
        defaults = {
          layout_strategy = 'horizontal',
          layout_config = {
            width = 0.95,
            height = 0.95,
            horizontal = {
              preview_width = 0.6,
            },
            center = {
              width = 0.8,
              height = 0.4,
              preview_cutoff = 120,
            },
          },
          path_display = { 'truncate' },
        },
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
          ['live_grep_args'] = {
            auto_quoting = true,
            mappings = {
              i = {
                ['<C-k>'] = require('telescope-live-grep-args.actions').quote_prompt(),
                ['<C-g>'] = require('telescope-live-grep-args.actions').quote_prompt { postfix = ' --iglob ' },
                ['<C-e>'] = require('telescope-live-grep-args.actions').quote_prompt { postfix = ' --type ' },
              },
            },
          },
        },
      }

      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')
      pcall(require('telescope').load_extension, 'prosession')
      pcall(require('telescope').load_extension, 'live-grep-args')

      local builtin = require 'telescope.builtin'
      local actions = require 'telescope.actions'
      local action_state = require 'telescope.actions.state'
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', function()
        builtin.find_files { hidden = true }
      end, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>so', function()
        local code_dir = vim.fn.expand '~/code'
        require('telescope.builtin').find_files {
          prompt_title = 'Select Directory',
          cwd = code_dir,

          find_command = {
            'fd',
            '.',
            code_dir,
            '--type',
            'd',
            '--hidden',
            '--exclude',
            '.git',
          },

          previewer = false,
          winblend = 10,
          path_display = { 'absolute' },

          attach_mappings = function(prompt_bufnr, map)
            local open_dir = function()
              local selection = action_state.get_selected_entry()
              actions.close(prompt_bufnr)

              local dir = vim.fs.normalize(selection.value or selection.path)

              require('oil').open(dir)
            end

            map('i', '<CR>', open_dir)
            map('n', '<CR>', open_dir)

            return true
          end,
        }
      end, { desc = '[S]earch directory and open in [O]il' })

      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', '<cmd>Telescope live_grep_args<CR>', { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader>sp', '<cmd>Telescope prosession<CR>', { desc = '[S]earch [P]rosession' })
      vim.keymap.set('n', '<leader>/', function()
        builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 10,
          previewer = false,
        })
      end, { desc = '[/] Fuzzily search in current buffer' })

      vim.keymap.set('n', '<leader>bb', function()
        builtin.buffers {
          only_cwd = true,
          sort_lastused = true,
        }
      end, { desc = 'Find existing [B]uffers' })

      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep {
          grep_open_files = true,
          prompt_title = 'Live Grep in Open Files',
        }
      end, { desc = '[S]earch [/] in Open Files' })

      vim.keymap.set('n', '<leader>sn', function()
        builtin.find_files { cwd = vim.fn.stdpath 'config' }
      end, { desc = '[S]earch [N]eovim files' })

      vim.keymap.set('n', '<leader>gf', builtin.git_files, { desc = '[G]it [F]iles' })
      vim.keymap.set('n', '<leader>gc', builtin.git_bcommits, { desc = '[G]it [C]ommits' })
      vim.keymap.set('n', '<leader>gs', builtin.git_status, { desc = '[G]it [S]tatus' })
      vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = '[G]it [B]ranches' })
      vim.keymap.set('n', '<leader>gh', builtin.git_stash, { desc = '[G]it stas[H]' })
    end,
  },
}
