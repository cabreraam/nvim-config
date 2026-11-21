return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function(_, opts)
			require("config.lsp")
			require("mason-lspconfig").setup(opts)
		end,
		opts = {
			automatic_enable = { exclude = { "jdtls" } },
			ensure_installed = {
				"basedpyright",
				"lua_ls",
				"texlab",
				"bashls",
				"ruff",
				"vhdl_ls",
				"cmake",
				"neocmake",
				"jdtls",
				"marksman",
			},
		},
	},
	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = { "mason-org/mason.nvim", "mfussenegger/nvim-dap" },
		opts = {
			ensure_installed = {
				"cppdbg",
				"javadbg",
			}, -- or "codelldb"
			automatic_installation = true,
			handlers = {
				function(config)
					require("mason-nvim-dap").default_setup(config)
				end,
			},
		},
	},
	{
		"mfussenegger/nvim-lint",
		config = function()
			local lint = require("lint")
			lint.linters_by_ft = {
				latex = { "vale" },
			}
		end,
	},
	{
		"rshkarin/mason-nvim-lint",
		opts = {
			automatic_installation = true,
			ensure_installed = { "cpplint" },
		},
	},
	{
		"jay-babu/mason-null-ls.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"nvimtools/none-ls.nvim",
		},
		opts = {
			ensure_installed = {},
			automatic_installation = true,
		},
	},
}
