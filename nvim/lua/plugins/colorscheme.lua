return {
	"ficcdaf/ashen.nvim",
	tag = "*",
	lazy = false,
	priority = 1000,
	opts = {
		style_presets = {
			bold_functions = true,
			italic_comments = true,
		},
		transparent = true,
	},
	config = function(_, opts)
		require("ashen").setup(opts)
		vim.cmd.colorscheme("ashen")
	end,
}
