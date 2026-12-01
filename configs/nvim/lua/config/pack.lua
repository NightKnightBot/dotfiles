-- Plugins
vim.pack.add {
  {
    src = 'https://github.com/lewis6991/gitsigns.nvim',
    name = 'gitsigns'
  },
  {
    src = 'https://github.com/nvim-lualine/lualine.nvim',
    name = 'lua-line'
  },
  {
    src = 'https://github.com/famiu/bufdelete.nvim',
    name = 'bufdelete'
  },
  {
    src = 'https://github.com/3rd/image.nvim',
    name = 'image'
  },
  {
    src = 'https://github.com/NeogitOrg/neogit',
    name = 'neogit'
  },
  {
    src = 'https://github.com/nvim-treesitter/nvim-treesitter',
    name = 'treesitter'
  },
  'https://github.com/saghen/blink.lib', -- For Blink CMP
  'https://github.com/saghen/blink.cmp',
  {
    src = 'https://github.com/neovim-treesitter/treesitter-parser-registry',
    name = 'treesitter-registry'
  },
  {
    src = 'https://github.com/OXY2DEV/markview.nvim',
    name = 'markview'
  },
  {
    src = 'https://github.com/nvim-mini/mini.surround',
    name = 'surround'
  },
  {
    src = 'https://github.com/nvim-mini/mini.ai',
    name = 'ai (around)'
  },
  {
    src = 'https://github.com/nvim-mini/mini.move',
    name = 'move'
  },
  {
    src = 'https://github.com/nvim-mini/mini.pick',
    name = 'Picker'
  },
  {
    src = 'https://github.com/nvim-mini/mini.files',
    version = 'stable',
    name = 'Files'
  },
  {
    src = 'https://github.com/nvim-treesitter/nvim-treesitter-context',
    name = 'treesitter-context'
  },
  {
    src = 'https://github.com/HakonHarnes/img-clip.nvim',
    name = 'image-clip'
  },
  {
    src = 'https://github.com/akinsho/toggleterm.nvim',
    name = 'toggleterm'
  },
  {
    src = 'https://github.com/jghauser/follow-md-links.nvim',
    name = 'follow-markdown-links'
  },
  {
    src = 'https://github.com/rachartier/tiny-inline-diagnostic.nvim',
    name = 'tiny-inline-diagnostic'
  },
  {
    src = 'https://github.com/nanotee/zoxide.vim',
    name = 'zoxide'
  },
  {
    src = 'https://github.com/neovim/nvim-lspconfig',
    name = 'lspconfig'
  },
  {
    src = 'https://github.com/amitds1997/remote-nvim.nvim',
    name = 'remote'
  },
  {
    src = 'https://github.com/ej-shafran/compile-mode.nvim',
    name = 'compile-mode'
  },
  "https://github.com/nvim-lua/plenary.nvim",       -- Used by many
  "https://github.com/MunifTanjim/nui.nvim",        -- Used for UIs
  "https://github.com/m00qek/baleia.nvim",          -- Used for truecolor
  "https://github.com/esmuellert/codediff.nvim",    -- Used for neogit
  'https://github.com/nvim-tree/nvim-web-devicons', -- Used for icons
}

require('mini.surround').setup()
require('mini.ai').setup()
require('mini.pick').setup()
require('mini.move').setup()
require('mini.files').setup()
require('tiny-inline-diagnostic').setup()
require('toggleterm').setup()
require('gitsigns').setup()
require('remote-nvim').setup()
require 'treesitter-context'.setup { enable = true }
require('lualine').setup()
require("image").setup({
  backend = "ueberzug",
  processor = "magick_cli",
  integrations = {
    markdown = { enabled = true },
    neorg = { enabled = false },
  },
  hijack_file_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
})
local cmp = require('blink.cmp')
cmp.setup({
  fuzzy = { implementation = 'lua' },

  keymap = {
    ['<CR>'] = { 'select_and_accept', 'fallback' },
  },
  completion = {
    menu = { auto_show = true },
    list = { selection = { preselect = true } },
  }
})

---@module "compile-mode"
---@type CompileModeOpts
vim.g.compile_mode = {
  default_command = {
    python = "python %",
    lua = "lua %",
    javascript = "bun %",
    typescript = "bun %",
    c = "cc -o %:r % && ./%:r",
    cpp = "cc -std=c++23 -o %:r % && ./%:r",
    java = "javac % && java %:r",
    go = "go run %",
  },
  baleia_setup = true,
}
