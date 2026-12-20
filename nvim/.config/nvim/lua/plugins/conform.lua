return {
	"stevearc/conform.nvim",
	cmd = "ConformInfo",
	event = "BufWritePre",
	config = function()
		require("config.conform")
	end,
}
