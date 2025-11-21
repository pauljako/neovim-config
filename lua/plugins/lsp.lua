return {
    {
        "williamboman/mason.nvim",
        config = function() require('mason').setup() end
    }, {
        "williamboman/mason-lspconfig.nvim",
        config = function() require('mason-lspconfig').setup() end
    }, {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        config = function()
            require('mason-tool-installer').setup {
                ensure_installed = {"pyright", "gopls", "luaformatter", "shfmt", "clang-format", "biome", "prettier"}
            }
        end
    }, {
        "neovim/nvim-lspconfig",
        config = function()

            vim.lsp.enable('pyright')
            vim.lsp.enable('gopls')
            vim.lsp.enable('nil')

            vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
            vim.keymap.set('n', 'gd', vim.lsp.buf.definition,
                           {desc = 'Go to definition'})
            vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action,
                           {desc = 'Show Code Actions'})
        end
    }
}
