-- Mason
require("mason").setup()

-- Mason-LSPconfig
require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "gopls", "html", "cssls", "ts_ls", "jdtls"},
})

-- LSP (Neovim 0.11+ built-in config; nvim-lspconfig supplies each server's defaults)

-- Applies to every server
vim.lsp.config("*", {
    capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

vim.lsp.enable({ "lua_ls", "gopls", "html", "cssls", "ts_ls", "jdtls" })

-- ts_ls: manual folding, folds off (was its on_attach)
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client.name == "ts_ls" then
            vim.api.nvim_buf_call(args.buf, function()
                vim.opt_local.foldmethod = "manual"
                vim.opt_local.foldenable = false
            end)
        end
    end,
})
-- LSPconfig
--local capabilities = require("cmp_nvim_lsp").default_capabilities()
--
--local lspconfig = require("lspconfig")
--lspconfig.lua_ls.setup({
--    capabilities = capabilities
--})
--lspconfig.gopls.setup({
--    capabilities = capabilities
--})
--lspconfig.html.setup({
--    capabilities = capabilities
--})
--lspconfig.cssls.setup({
--    capabilities = capabilities
--})
--lspconfig.ts_ls.setup({
--    capabilities = capabilities,
--    on_attach = function (client, bufnr)
--        vim.opt_local.foldmethod = "manual"
--        vim.opt_local.foldenable = false
--    end
--})
--lspconfig.jdtls.setup({
--    capabilities = capabilities,
--})

-- Nonels
local null_ls = require("null-ls")
null_ls.setup({
	sources = {
		null_ls.builtins.formatting.stylua,
	},
})

vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "K", "<cmd>lua vim.lsp.buf.hover()<cr>")
vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<cr>")
vim.keymap.set("n", "gD", "<cmd>lua vim.lsp.buf.declaration()<cr>")
vim.keymap.set("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<cr>")
vim.keymap.set("n", "go", "<cmd>lua vim.lsp.buf.type_definition()<cr>")
vim.keymap.set("n", "gr", "<cmd>lua vim.lsp.buf.references()<cr>")
vim.keymap.set("n", "gs", "<cmd>lua vim.lsp.buf.signature_help()<cr>")
vim.keymap.set("n", "<F2>", "<cmd>lua vim.lsp.buf.rename()<cr>")
vim.keymap.set({ "n", "x" }, "<F3>", "<cmd>lua vim.lsp.buf.format({async = true})<cr>")
vim.keymap.set("n", "<F4>", "<cmd>lua vim.lsp.buf.code_action()<cr>")
