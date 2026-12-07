require("dir1")
vim.g.fuzzy = { implementation = 'lua' }
-- vim.cmd[[colorscheme catppuccin-mocha]]
vim.opt.number = true
vim.opt.relativenumber = true
local colorscheme = "tokyonight"
local ok, _ = pcall(vim.cmd, "colorscheme " .. colorscheme)
vim.o.background = "dark" -- or "light" for light mode
if not ok then
    vim.notify("colorscheme " .. colorscheme .. " not found!")
    return
end
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = false

vim.opt.smartindent = false

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
--vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.g.fast_cursor_move_acceleration = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

require'colorizer'.setup()
require('notebook').setup()

--require("origami").setup {
--	useLspFoldsWithTreesitterFallback = {
--		enabled = true,
--		foldmethodIfNeitherIsAvailable = "indent", ---@type string|fun(bufnr: number): string
--	},
--	pauseFoldsOnSearch = true,
--	foldtext = {
--		enabled = true,
--		padding = {
--			character = " ",
--			width = 3,  ---@type number|fun(win: number, foldstart: number, currentVirtualTextLength: number): number
--			hlgroup = nil,
--		},
--		lineCount = {
--			template = "%d lines", -- `%d` is replaced with the number of folded lines
--			hlgroup = "Comment",
--		},
--		diagnosticsCount = true, -- uses hlgroups and icons from `vim.diagnostic.config().signs`
--		gitsignsCount = true, -- requires `gitsigns.nvim` or `mini.diff`
--		disableOnFt = { "snacks_picker_input" }, ---@type string[]
--	},
--	autoFold = {
--		enabled = true,
--		kinds = { "comment", "imports" }, ---@type lsp.FoldingRangeKind[]
--	},
--	foldKeymaps = {
--		setup = true, -- modifies `h`, `l`, `^`, and `$`
--		closeOnlyOnFirstColumn = false, -- `h` and `^` only fold in the 1st column
--		scrollLeftOnCaret = false, -- `^` should scroll left (basically mapped to `0^`)
--	},
--}
