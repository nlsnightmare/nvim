return {
	"stevearc/conform.nvim",
	lazy = false,
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	keys = {
		{
			-- Customize or remove this keymap to your liking
			"<leader>f",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			typescript = { "prettierd", "prettier", stop_after_first = true },
			json = { "prettierd", "fixjson" },
			jsonc = { "prettierd", "fixjson" },
			scss = { "prettierd", "prettier", stop_after_first = true },
			css = { "prettierd", "prettier", stop_after_first = true },
			sh = { "shfmt" },
			markdown = { "prettierd", "prettier", stop_after_first = true },
			html = { "prettierd", "prettier", stop_after_first = true },
			htmlangular = { "prettierd", "prettier", stop_after_first = true },
			xml = { "prettierd", "xmlformatter" },
			sql = { "pg_format" },
			cs = { "csharpier" },
			javascript = { "prettierd", "prettier", stop_after_first = true },
			blade = { "blade-formatter" },
		},

		format_after_save = function(bufnr)
			if vim.b.disable_autoformat then
				return
			end

			return { timeout_ms = 100, lsp_format = "fallback" }
		end,

		-- Customize formatters
		formatters = {
			shfmt = {
				prepend_args = { "-i", "2" },
			},
		},
	},
	init = function()
		-- If you want the formatexpr, here is the place to set it
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
	end,
}
