return {

	-- Install markdown preview, use npx if available.
	"iamcco/markdown-preview.nvim",
	cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
	ft = { "markdown" },
	build = function(plugin)
		if vim.fn.executable("npx") == 1 then
			local result = vim.system({ "npx", "--yes", "yarn", "install" }, {
				cwd = plugin.dir .. "/app",
				text = true,
			}):wait()
			assert(result.code == 0, result.stderr)
		else
			vim.cmd([[Lazy load markdown-preview.nvim]])
			vim.fn["mkdp#util#install"]()
		end
	end,
	init = function()
		if vim.fn.executable("npx") == 1 then
			vim.g.mkdp_filetypes = { "markdown" }
		end
	end,
}
