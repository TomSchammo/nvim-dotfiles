return {
	-- 'tomschammo/typst-cheatsheet.nvim',
	dir = "~/Projects/typst-cheatsheet.nvim/",
	config = function()
		require("typst-cheatsheet").setup({
			keymap = "<leader>ts",
		})
	end,
}
