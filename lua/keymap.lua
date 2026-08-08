-- Open explore on Leader+E
vim.keymap.set("n", "<leader>e", "<Cmd>Explore<CR>")

-- Comment line on CTRL+C
vim.keymap.set({"n", "v"}, "<C-c>", "gcc", { remap = true })


vim.keymap.set({"n", "v"}, "gh", "g^", { desc = "End of line" })
vim.keymap.set({"n", "v"}, "gl", "g_", { desc = "Start of line" })
vim.keymap.set("n", "<leader>f", function ()
	vim.lsp.buf.format({ async = true })
end, { desc = "Format file" })

