return {
	"catppuccin/nvim",
	main = "catppuccin",
	priority = 1000,
	opts = {
		flavour = "frappe",
		integrations = {
			cmp = true,
			gitsigns = true,
			nvimtree = true,
			treesitter = true,
			notify = false,
		},
	},
}
