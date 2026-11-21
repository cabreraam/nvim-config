return {
	"mfussenegger/nvim-jdtls",
	dependencies = {
		"mfussenegger/nvim-dap",
		"mason-org/mason.nvim",
		"hrsh7th/cmp-nvim-lsp",
	},
	-- ftplugin/java.lua starts or attaches JDTLS for every Java buffer.
	ft = { "java" },
}
