return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	branch = "master",
	build = ":TSUpdate",
	config = function()
		local lang_list = {
			"toml",
			"python",
			"c",
			"cpp",
			"cmake",
			"bash",
			"make",
			"diff",
			"gitcommit",
			"gitignore",
			"gitattributes",
			"git_rebase",
		}

		require("nvim-treesitter.configs").setup({
			-- One of "all", "maintained" (parsers with maintainers), or a list of languages
			ensure_installed = lang_list,

			-- Install languages synchronously (only applied to `ensure_installed`)
			sync_install = false,

			-- Automatically install missing parsers when entering buffer
			-- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
			auto_install = true,

			-- List of parsers to ignore installing
			ignore_install = {},
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = lang_list,
			callback = function()
				vim.treesitter.start()
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			end,
		})
	end,
}
