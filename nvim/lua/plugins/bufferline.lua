return {
	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",

		opts = {
			options = {
				mode = "buffers",
				separator_style = "none",
				show_buffer_close_icons = false,
				show_close_icon = false,

				offsets = {
					{
						filetype = "NvimTree",
						text = "Directory",
						highlight = "Directory",
						separator = false,
					},
				},
			},

			highlights = {
				fill = {
					bg = "#080303",
				},
				background = {
					bg = "#000000",
				},
				buffer_selected = {
					bg = "#505050",
				},
				buffer_visible = {
					bg = "#000000",
				},
				separator = {
					bg = "#000000",
				},
				separator_selected = {
					bg = "#000000",
				},
				separator_visible = {
					bg = "#000000",
				},
			},
		},

		config = function(_, opts)
			require("bufferline").setup(opts)

			local map = vim.keymap.set
			map("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })
			map("n", "<A-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev buffer" })
			map("n", "<leader>bc", "<cmd>bdelete<cr>", { desc = "Close buffer" })
		end,
	},
}
