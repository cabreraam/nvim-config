return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local treesitter = require("nvim-treesitter")
		treesitter.setup({})
		local available = {}
		for _, lang in ipairs(treesitter.get_available()) do
			available[lang] = true
		end
		local installing = {}

		local function start_highlighting(bufnr)
			if not vim.api.nvim_buf_is_valid(bufnr) or vim.bo[bufnr].buftype ~= "" then
				return
			end
			local lang = vim.treesitter.language.get_lang(vim.bo[bufnr].filetype)
			-- Preserve the language exclusions and the 100 KiB size limit.
			if not lang or lang == "c" or lang == "rust" then
				vim.treesitter.stop(bufnr)
				return
			end
			local size = vim.api.nvim_buf_get_offset(bufnr, vim.api.nvim_buf_line_count(bufnr))
			if size > 100 * 1024 then
				vim.treesitter.stop(bufnr)
				return
			end
			-- A parser may still be downloading on the first run.
			local started = pcall(vim.treesitter.start, bufnr, lang)
			if not started and available[lang] and lang ~= "javascript" and not installing[bufnr] then
				installing[bufnr] = true
				treesitter.install({ lang }):await(vim.schedule_wrap(function()
					if vim.api.nvim_buf_is_valid(bufnr) and vim.api.nvim_buf_is_loaded(bufnr) then
						start_highlighting(bufnr)
					end
					installing[bufnr] = nil
				end))
			end
		end

		vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter" }, {
			group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
			callback = function(event)
				start_highlighting(event.buf)
			end,
		})
		treesitter
			.install({ "c", "lua", "python", "vim", "vimdoc", "query", "markdown", "markdown_inline" })
			:await(vim.schedule_wrap(function(err)
				if err then
					vim.notify("Tree-sitter parser installation failed: " .. tostring(err), vim.log.levels.WARN)
					return
				end
				for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
					if vim.api.nvim_buf_is_loaded(bufnr) then
						start_highlighting(bufnr)
					end
				end
			end))
	end,
}
