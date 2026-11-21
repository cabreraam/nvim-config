return {
	"stevearc/aerial.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		layout = { default_direction = "left" },
		-- Keep hover selection quiet while browsing the outline.
		highlight_on_hover = false,
	},
}
