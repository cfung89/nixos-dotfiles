return {
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false,
		build = ':TSUpdate',
		config = function()
			require('nvim-treesitter').setup {
				install_dir = vim.fn.stdpath('data') .. '/treesitter-parsers'
			}
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "*",
				callback = function(args)
					local ft = vim.bo[args.buf].filetype
					if ft == "" then return end
					local lang = vim.treesitter.language.get_lang(ft) or ft
					if not pcall(vim.treesitter.query.get, lang, "highlights") then
						return
					end
					local ok, parser = pcall(vim.treesitter.get_parser, args.buf, lang)
					if ok and parser then
						vim.treesitter.start(args.buf, lang)
					end
				end,
			})
		end
	}
}
