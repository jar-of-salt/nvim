return {
    cmd = { 'rust-analyzer' },
    capabilities = capabilities,
    filetypes = { 'rust' },
    on_attach = function(client)
        client.server_capabilities.semanticTokensProvider = nil
        vim.api.nvim_create_autocmd('BufWritePre', {
            callback = function(args)
                vim.cmd[[RustFmt]]
            end
        })
    end
}
