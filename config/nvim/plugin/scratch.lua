local scratch_buf = nil

local function toggle_scratch()
  if scratch_buf and vim.api.nvim_buf_is_valid(scratch_buf) then
    local win = vim.fn.bufwinid(scratch_buf)
    if win ~= -1 then
      vim.api.nvim_win_close(win, true)
      return
    end
  else
    scratch_buf = vim.api.nvim_create_buf(false, true)
    vim.bo[scratch_buf].bufhidden = "hide"
    vim.bo[scratch_buf].filetype = "markdown"

	vim.keymap.set("n", "<Esc>", "<cmd>close<cr>", {
      buffer = scratch_buf,
      silent = true,
      desc = "Close scratch window",
    })

    vim.api.nvim_create_autocmd("BufWritePost", {
      buffer = scratch_buf,
      once = true,
      callback = function(args)
        vim.bo[args.buf].buftype = ""
        vim.bo[args.buf].buflisted = true
        scratch_buf = nil
      end,
    })
  end

  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.7)

  vim.api.nvim_open_win(scratch_buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
    title = " Scratch (:w <path> to keep) ",
    title_pos = "center",
  })
end

vim.keymap.set("n", "<leader>no", toggle_scratch, { desc = "Toggle scratch buffer" })
