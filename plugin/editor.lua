-- editor
vim.pack.add({
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/windwp/nvim-autopairs"},
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
})

-- autopairs
require("nvim-autopairs").setup {
	event = "InsertEnter"
}

-- lualine
require("lualine").setup({
	options = {
		theme = "kanagawa"
	}
})
