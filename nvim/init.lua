if vim.loader then
	vim.loader.enable()
end

-- ADD THESE TWO LINES HERE:
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

if vim.loader then
	vim.loader.enable()
end

vim.opt.wrap = true
vim.keymap.set({ "i", "n", "v" }, "<Caps_Lock>", "<Esc>", { noremap = true, silent = true })
-- Navigate visual/wrapped lines instead of physical lines
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

_G.dd = function(...)
	require("util.debug").dump(...)
end
vim.print = _G.dd

require("config.lazy")
--
-- Override Shift+X to delete the current buffer
vim.keymap.set("n", "X", ":bdelete<CR>", { noremap = true, silent = true, desc = "Delete Buffer" })

if vim.g.neovide then
	-- The video uses a quick, snappy jump. 0.13 is the classic default that gives
	-- this exact "buttery smooth" vibe. (If you still want it *slightly* slower, try 0.15).
	vim.g.neovide_cursor_animation_length = 0.13

	-- He keeps the trail relatively tight (0.8) so it looks like a solid block moving,
	-- rather than a long, stretched-out shooting star.
	vim.g.neovide_cursor_trail_size = 0.8

	-- Important: He has no extra particle effects active, just the clean block.
	vim.g.neovide_cursor_vfx_mode = ""

	-- To match the smooth scrolling he demonstrates with his trackpad tool
	vim.g.neovide_scroll_animation_length = 0.3
end

vim.opt.shell = "/bin/zsh"
