require "core.options"
require"config.filetypes"

require "lazy-setup"

require "config.copilot"
require "config.copilot-chat"
require "core.kmaps"
--package.path = package.path .. ';config/?.lua'
require "config.telescope"
require "config.treesitter"
require "config.lsp"
require "config.cmp"
require "core.hlight"
require "kickstart.plugins.autoformat"

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 50
