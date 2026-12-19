-- ~/.config/nvim/lua/plugins/treesitter.lua

return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          "lua", "python", "c", "cpp", "javascript", "bash", "html", "css", "json",
	  "bash", "fish", "yaml", "markdown", "markdown_inline", "lua"
        },
	highlight = {enable = true}
      })
    end,
  },
}
