return {
	"chomosuke/typst-preview.nvim",
	ft = "typst",
	build = function()
		require("typst-preview").update()
	end,
	opts = {
		["tinymist"] = vim.fn.expand("$MASON/bin/tinymist"),
	},
}
