return {
  'yetone/avante.nvim',
  event = 'VeryLazy',
  version = false, -- Never set this value to "*"! Never!
  --@module 'avante'
  --@type avante.Config
  opts = {
    provider = 'openai',
    providers = {
      -- openai = {
      --   endpoint = 'https://api.openai.com/v1',
      --   model = 'gpt-4.1', -- your desired model (or use gpt-4o, etc.)
      --   extra_request_body = {
      --     timeout = 30000, -- Timeout in milliseconds, increase this for reasoning models
      --     temperature = 0.75,
      --     max_completion_tokens = 8192, -- Increase this to include reasoning tokens (for reasoning models)
      --     --reasoning_effort = "medium", -- low|medium|high, only used for reasoning models
      --   },
      -- },
      claude = {
        endpoint = 'https://api.anthropic.com',
        model = 'claude-sonnet-5-5',
        extra_request_body = {
          max_tokens = 20480,
        },
      },
    },
    file_selector = { provider = 'telescope' },
    input = { provider = 'snacks' },
  },
  -- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
  build = 'make',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    { 'ColinKennedy/mega.cmdparse', dependencies = { 'ColinKennedy/mega.logging' } },
    'nvim-treesitter/nvim-treesitter',
    'nvim-telescope/telescope.nvim', -- file_selector provider
    {
      'folke/snacks.nvim',
      priority = 1000,
      lazy = false,
      opts = { input = { enabled = true } },
    },
    'nvim-tree/nvim-web-devicons',
    'zbirenbaum/copilot.lua',
    {
      'MeanderingProgrammer/render-markdown.nvim',
      opts = {
        file_types = { 'markdown', 'markdown.Avante' },
        latex = { enabled = false },
      },
      ft = { 'markdown', 'Avante' },
    },
  },
}
