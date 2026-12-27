return {
    {
        "saghen/blink.cmp",
        version = "1.*",
        dependencies = { "rafamadriz/friendly-snippets" },
        opts = {
            keymap = { preset = "default" }, -- C-n/C-p, C-y принять, Tab по сниппету
            signature = { enabled = true },
            completion = { documentation = { auto_show = true } },
        },
    },
    { "folke/lazydev.nvim", ft = "lua", opts = {} },
    { "j-hui/fidget.nvim", opts = {} },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "saghen/blink.cmp",
            { "mason-org/mason.nvim", opts = {} },
            "mason-org/mason-lspconfig.nvim",
        },
        config = function()
            vim.lsp.config("clangd", {
                cmd = { "clangd", "--background-index", "--clang-tidy", },
            })
            vim.lsp.config("gopls", {
                settings = { gopls = { staticcheck = true, gofumpt = true, }, },
            })

            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls", "clangd", "bashls", "gopls", },
                automatic_enable = { exclude = { "rust-analyzer", }, },
            })

            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true,
                float = { border = "rounded", source = true, },
            })
        end,
    },


    {
        "mrcjkb/rustaceanvim",
        version = "^9",
        lazy = false,
    },
    {
        "stevearc/conform.nvim",
        event = "BufWritePre", -- без этого format_on_save молчит до первого <leader>f
        cmd = "ConformInfo",
        opts = {
            formatters_by_ft = {
                rust = { "rustfmt" },
                c = { "clang-format" },
                lua = { "stylua" },
                go = { "goimports", "gofumpt" },
                sh = { "shfmt" },
                bash = { "shfmt" },
            },
            format_on_save = function(buf)
                -- C вручную: чужой код без .clang-format лучше не трогать
                if vim.bo[buf].filetype == "c" then return end
                return { timeout_ms = 1000, lsp_format = "fallback" }
            end,
        },
        keys = {
            { 
                "<leader>f", 
                function() 
                    require("conform").format({ lsp_format = "fallback" }) 
                end, 
                mode = { "n", "x" } 
            },
        },
    },
}
