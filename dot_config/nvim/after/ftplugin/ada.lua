-- Neovim's bundled Ada ftplugin (autoload/ada.vim, ada#Map_Menu) maps <Leader>aj and
-- <Leader>al (tag jump/list) in INSERT mode. With Space as leader, every space typed in
-- an Ada buffer then waits `timeoutlen` (650 ms) to see if "aj"/"al" follows.
-- Drop the insert-mode ones; the normal-mode maps and :Ada* commands stay.
for _, lhs in ipairs({ "<Space>aj", "<Space>al" }) do
	pcall(vim.keymap.del, "i", lhs, { buffer = true })
end
