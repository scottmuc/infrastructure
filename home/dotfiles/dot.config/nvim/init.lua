-- :use :help <option> to see what these things do
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.opt.hlsearch = true
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.tabstop = 4
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.signcolumn = 'yes'
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.mouse = 'a'
vim.opt.clipboard = 'unnamedplus'

-- near top of file (nvim-tree recommends disabling netrw)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add({
  { src = 'https://github.com/folke/which-key.nvim', },
  { src = 'https://github.com/neovim/nvim-lspconfig', },
  { src = 'https://github.com/nvim-mini/mini.nvim', },
  { src = 'https://github.com/nvim-tree/nvim-tree.lua', },
  { src = 'https://github.com/scottmckendry/cyberdream.nvim', },
})

-- https://github.com/neovim/nvim-lspconfig/blob/master/lsp/lua_ls.lua
vim.lsp.enable({
  'ansiblels',
  'bashls',
  'lua_ls',
  'nixd',
})

vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = "Format Buffer" })

local handle = io.popen 'background'
if not handle then
  return
end

local output = handle:read '*a'
handle:close()

if not output then
  return
end

output = output:gsub('%s+', '')
vim.opt.background = output

require('cyberdream').setup({
  variant = 'auto',
  extensions = { mini = true, },
})

vim.cmd("colorscheme cyberdream")

require('which-key').setup {}

require('mini.comment').setup {}
require('mini.completion').setup {}
require('mini.diff').setup {}
require('mini.files').setup {}
require('mini.pick').setup {}

-- icons: nvim-tree uses nvim-web-devicons; mini.icons can stand in for it
require('mini.icons').setup {}
require('mini.icons').mock_nvim_web_devicons()
--
-- local minifiles_toggle = function(...)
--   if not MiniFiles.close() then MiniFiles.open(...) end
-- end
--
-- vim.keymap.set('n', '\\', minifiles_toggle)


require('nvim-tree').setup {
  view = { width = 30 },
  renderer = {
    group_empty = true,
    indent_markers = { enable = true },
  },
  update_focused_file = { enable = true },
  filters = { dotfiles = false },
}


vim.keymap.set('n', '\\', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle file tree' })
vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeFindFile<CR>', { desc = 'Reveal current file in tree' })


vim.keymap.set('n', '<leader>sf', function()
  require('mini.pick').builtin.files()
end, { desc = "Pick files" })
