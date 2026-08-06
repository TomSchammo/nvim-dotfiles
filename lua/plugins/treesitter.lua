return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "main",
	build = ":TSUpdate",
	config = function()
		local lang_list = {
			"rust",
			"toml",
			"python",
			"c",
			"cpp",
			"cmake",
			"bash",
			"json",
			"json5",
			"make",
			"markdown",
			"markdown_inline",
			"bibtex",
			"latex",
			"vim",
			"diff",
			"gitcommit",
			"gitignore",
			"gitattributes",
			"git_rebase",
		}

		-- no-op for parsers that are already installed
		require("nvim-treesitter").install(lang_list)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = lang_list,
			callback = function()
				vim.treesitter.start()
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			end,
		})
	end,
}

-- return {
-- 	"nvim-treesitter/nvim-treesitter",
-- 	lazy = false,
-- 	branch = "main",
-- 	build = ":TSUpdate",
-- 	config = function()
-- 		local lang_list = {
-- 			"rust",
-- 			"toml",
-- 			"python",
-- 			"c",
-- 			"cpp",
-- 			"cmake",
-- 			"bash",
-- 			"json",
-- 			"json5",
-- 			"make",
-- 			"markdown",
-- 			"markdown_inline",
-- 			"bibtex",
-- 			"latex",
-- 			"vim",
-- 			"diff",
-- 			"gitcommit",
-- 			"gitignore",
-- 			"gitattributes",
-- 			"git_rebase",
-- 		}
-- 		local ts = require("nvim-treesitter")
-- 		ts.setup({
-- 			-- Directory to install parsers and queries to
-- 			install_dir = vim.fn.stdpath("data") .. "/site",
-- 		})
-- 		print(vim.inspect(require("nvim-treesitter.config").get_installed()))
-- 		local already_installed = require("nvim-treesitter.config").get_installed()
-- 		print(vim.inspect(already_installed))
-- 		local parsers_to_install = vim.iter(lang_list)
-- 			:filter(function(parser)
-- 				return not vim.tbl_contains(already_installed, parser)
-- 			end)
-- 			:totable()
--
-- 		vim.defer_fn(function()
-- 			ts.install({})
-- 		end, 0)
--
-- 		vim.api.nvim_create_autocmd("FileType", {
-- 			pattern = lang_list,
-- 			callback = function()
-- 				vim.treesitter.start()
-- 				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
-- 			end,
-- 		})
-- 	end,
-- }
