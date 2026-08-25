--fff.nvim
vim.pack.add({
	{ src = "https://github.com/dmtrKovalenko/fff.nvim" },
})

vim.keymap.set("n", "ff", function()
	require("fff").find_files()
end, { desc = "FFFind files" })

vim.keymap.set('n', 'fg', function() require('fff').live_grep() end, { desc = "Live grep" })

-- installation
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'fff.nvim' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then vim.cmd.packadd('fff.nvim') end
      require('fff.download').download_or_build_binary()
    end
  end,
})

