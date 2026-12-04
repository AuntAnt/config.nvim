--fff.nvim
local fff_spec = { src = "https://github.com/dmtrKovalenko/fff.nvim" }

local function ensure_binary()
	local download = require("fff.download")
	if vim.uv.fs_stat(download.get_binary_path()) then
		return
	end
	download.download_or_build_binary() -- downloads the release, falls back to cargo build
end

-- installation (must be registered before vim.pack.add, otherwise "install" is missed)
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name ~= "fff.nvim" then
			return
		end
		if ev.data.kind ~= "install" and ev.data.kind ~= "update" then
			return
		end
		if not ev.data.active then
			vim.cmd.packadd("fff.nvim")
		end
		ensure_binary()
	end,
})

-- load = false: add to runtimepath only, plugin/fff.lua is sourced below after the
-- binary is guaranteed to exist (it initializes the rust backend on UIEnter)
vim.pack.add({ fff_spec }, { load = false })

-- already installed packages do not emit PackChanged, so cover the "plugin on disk,
-- binary missing" case explicitly
local ok, download = pcall(require, "fff.download")
if ok and not vim.uv.fs_stat(download.get_binary_path()) then
	download.download_or_build_binary()
end

vim.cmd.packadd("fff.nvim")

vim.keymap.set("n", "ff", function()
	require("fff").find_files()
end, { desc = "FFFind files" })

vim.keymap.set("n", "fg", function()
	require("fff").live_grep()
end, { desc = "Live grep" })
