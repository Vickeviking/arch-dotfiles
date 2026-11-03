return {
	-- mason core
	{
		"mason-org/mason.nvim",
		tag = "v2.1.0",
		config = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},

	-- mason-lspconfig
	{
		"mason-org/mason-lspconfig.nvim",
		tag = "v2.1.0",
		dependencies = { "mason-org/mason.nvim" },
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"clangd",
					"rust_analyzer", -- Needed for rustaceanvim (uses standalone version)
					"jdtls",
					"basedpyright",
					"ruff",
					"sqls",
					"marksman",
					"prismals",
					"vue_ls",
					"ts_ls",
					"eslint",
					"tailwindcss",
					"html",
					"cssls",
					"emmet_language_server",
					"jsonls",
					"yamlls",
					"stylelint_lsp",
					"lua_ls",
					"gopls",
					"bashls",
					"taplo",
					"dockerls",
				},
				automatic_enable = false,
			})
		end,
	},

	-- optional: tools (formatters/linters)
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					"cpplint",
					"clang-format",
					-- the debugger for Rust, C and C++ (behind xray-dap). Pinned: 1.12.3's
					-- lldb segfaults on vector<unique_ptr<T>> (seen on the ThinkPad 2026-10-18)
					{ "codelldb", version = "v1.12.1" },
					"debugpy", -- the Python debugger (nvim-dap-python)
					-- rustfmt: not a mason package; provided by rustup/system (/usr/bin/rustfmt)
					"protolint",
					"ruff",
					"black",
					"stylua",
					"prismals",
					"google-java-format",
					"prettierd",
					"prettier",
					"stylelint",
					"markdownlint-cli2",
					"shfmt",
					"shellcheck",
					-- Ada: AdaCore's language server. mason-lspconfig 2.1 has no mapping
					-- for ada_ls, so it is installed here and enabled in lspconfig.lua.
					-- Needs gcc-ada on the system (sudo pacman -S gcc-ada) to find Ada.Text_IO etc.
					"ada-language-server",
				},
				auto_update = false,
				run_on_start = true,
				start_delay = 3000,
				debounce_hours = 24,
			})
		end,
	},
}
