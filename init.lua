----- misc -----
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "number"
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = false 
vim.opt.colorcolumn = "70"
vim.g.mapleader = ','
vim.api.nvim_set_option("clipboard", "unnamedplus")
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.cmd("filetype plugin indent on")

----- keybindings -----
vim.keymap.set('n', '<C-H>', 'db', { noremap = true }) -- compatibility
vim.keymap.set('n', '<C-BS>', 'db', { noremap = true })
vim.keymap.set('n', '<C-De>', 'dw', { noremap = true })
vim.keymap.set('n', '<C-a>', 'ggVG', { noremap = true })
vim.keymap.set('n', '.e', ':Neotree toggle<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>qq', ':wqa<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>q!', ':qa!<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<M-Up>', ':m .-2<CR>==', { noremap = true, silent = true })
vim.keymap.set('n', '<M-Down>', ':m .+1<CR>==', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>e', '<cmd>lua vim.diagnostic.open_float()<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<leader>r', function()
    vim.cmd("w")
    local runFile = vim.fn.expand("%:p")
    vim.cmd("term gpp \"" .. runFile .. "\"")
end, { noremap = true })
vim.keymap.set('n', '.rs', function()
    vim.cmd("w")
    local runFile = vim.fn.expand("'%:p'")
    vim.cmd("term gppsound \"" .. runFile .. "\"")
end, { noremap = true })
vim.keymap.set('n', '<C-_>', 'gcc', { remap = true }) -- compatibility
vim.keymap.set('n', '<C-/>', 'gcc', { remap = true })
vim.keymap.set('n', '<leader>s', ':w<CR>', {noremap = true})
vim.keymap.set('n', '<Esc>', '<cmd>noh<CR>', { desc = 'Clear search highlight' })
vim.keymap.set('n', 'S', '',  { remap = true, desc = 'kill deleteline keymap' })
vim.keymap.set('n', '<leader>S', ':w<CR>',  { remap = true, desc = 'save buffer extra keymap' })
vim.keymap.set('n', '<C-S>', ':w<CR>',  { remap = true, desc = 'save buffer extra keymap' })
vim.keymap.set('n', '<C-s>', ':w<CR>',  { remap = true, desc = 'save buffer extra keymap' })

vim.keymap.set('i', '<C-H>', '<C-w>', { noremap = true }) -- compatibility
vim.keymap.set('i', '<C-BS>', '<C-w>', { noremap = true })
vim.keymap.set('i', '<C-Del>', '<C-o>dw', { noremap = true })
vim.keymap.set('i', '<C-a>', '<Esc>ggVG', { noremap = true })

vim.keymap.set('v', '<M-Up>', ":m '<-2<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set('v', '<M-Down>', ":m '>+1<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set('v', '<Tab>', '>gv', { noremap = true, silent = true })
vim.keymap.set('v', '<S-Tab>', '<gv', { noremap = true, silent = true })
vim.keymap.set('v', '<C-_>', 'gcgv',  { remap = true }) -- compatibility
vim.keymap.set('v', '<C-/>', 'gcgv',  { remap = true })
vim.keymap.set('v', 'u', '',  { remap = true, desc = 'kill lowercase keymap' })

----- plugin configs -----
require("config.lazy")
vim.lsp.config['clangd'] = {
	cmd = {
		"clangd",
		"--background-index",
		"--clang-tidy",
		"--query-driver=C:/msys64/ucrt64/bin/g++.exe",
		"--function-arg-placeholders=false",
	},
	-- init_options = {
	-- 	fallbackFlags = { "-std=c++20" },
	-- },
	capabilities = require("cmp_nvim_lsp").default_capabilities(),
}
vim.lsp.enable('clangd')
local cmp = require("cmp")
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = 'path' },
        { name = 'cmdline' },
    },
})
cmp.setup({
	enabled = function()
		local context = require("cmp.config.context")
		if context.in_treesitter_capture("comment") or context.in_syntax_group("Comment") then
			return false
		end
		return true
	end,
	sources = {
        {
			name = 'nvim_lsp',
			entry_filter = function(entry, ctx)
				local kind = require("cmp.types").lsp.CompletionItemKind[entry:get_kind()]
				return kind ~= "Constructor"
			end,
		},
        {name = 'buffer'},
        {name = 'path'},
    },
	window = {
		documentation = cmp.config.enable
	},
})
require('Comment').setup({
	ignore = '^$',
})
require("neo-tree").setup({
	event_handlers = {
		{
			event = "neo_tree_buffer_enter",
			handler = function()
			vim.opt_local.relativenumber = true
			end,
		},
	},
})

vim.diagnostic.config({ signs = false })
vim.o.background = "dark"
vim.cmd([[colorscheme vscode]])
vim.cmd([[map q <Nop>]])
vim.cmd([[Cord enable]])
-- vim.cmd([[Neotree show]])
