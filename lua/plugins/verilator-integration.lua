return {
	"mfussenegger/nvim-lint",
	event = { "BufWritePost", "FileType" },
	config = function()
		require("lint").linters_by_ft = {
			verilog = { "verilator" },
			systemverilog = { "verilator" },
		}
		vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost" }, {
			callback = function()
				require("lint").try_lint()
			end,
		})
		require("lint").try_lint()
	end,
}
