vim.g.mapleader = " "

-- Yank
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set({ "n" }, "<leader>Y", [["+Y]])

-- Paste without putting into clipboard
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set({ "n", "v" }, "<leader>d", '"_d')

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "Q", "<nop>")

-- Find and replace
vim.keymap.set("n", "<leader>rc", [[:%s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])

-- Editing
vim.keymap.set("n", "<leader>vs", "<cmd>vsplit<CR>")

-- Panes
vim.keymap.set("n", "<leader>rs", function()
	print("Window resize mode (h/j/k/l to resize, Esc to exit)")
	while true do
		local status, char = pcall(vim.fn.getchar)
		if not status then
			break
		end
		local key = type(char) == "number" and vim.fn.nr2char(char) or char
		if key == "h" then
			vim.cmd("vertical resize -2")
		elseif key == "l" then
			vim.cmd("vertical resize +2")
		elseif key == "k" then
			vim.cmd("resize -2")
		elseif key == "j" then
			vim.cmd("resize +2")
		else
			break
		end
		vim.cmd("redraw")
	end
	vim.api.nvim_echo({ { "", "" } }, false, {})
end, { desc = "Interactive window resize mode" })

-- Oil plugin
vim.keymap.set("n", "-", "<cmd>Oil<CR>")
vim.keymap.set("n", "<leader>q", "<cmd>Oil<CR>")

-- Todo
vim.keymap.set("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next todo comment" })

vim.keymap.set("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

vim.keymap.set("n", "<leader>td", "<cmd>TodoTelescope<cr>", { desc = "Search workspace Todos via Telescope" })
vim.keymap.set("n", "<leader>tq", "<cmd>TodoQuickFix<cr>", { desc = "Open workspace Todos in Quickfix list" })
