return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons', -- not strictly required, but recommended
    'MunifTanjim/nui.nvim',
    'folke/snacks.nvim', -- Optional image support in preview window: See `# Preview Mode` for more information
  },
  lazy = false,
  keys = {
    { '<C-i>', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
    { '<leader>gs', '<cmd>Neotree float git_status<cr>', desc = 'Git status' },
  },
  opts = {
    close_if_last_window = true,
    filesystem = {
      hijack_netrw_behavior = 'disabled', -- Oil handles directories.
      window = {
        mappings = {
          ['<C-i>'] = 'close_window',
        },
      },
    },
    window = {
      mappings = {
        ['P'] = { 'toggle_preview', config = { use_float = false, use_snacks_image = true, use_image_nvim = false } },
      },
    },
  },
}
