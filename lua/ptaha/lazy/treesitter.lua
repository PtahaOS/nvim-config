return {
    {
        "nvim-treesitter/nvim-treesitter-context",
    },
    {
        'nvim-treesitter/nvim-treesitter',
        build = ':TSUpdate',
        lazy = false,

        init = function()
            local parsers = {
                "rust",
                "c",
                "go",
                "lua",
                "bash",
                "python",
                "vim",
                "vimdoc",
                "query",
                "javascript",
                "typescript",
                "tsx",
                "html",
                "css",
                "json",
                "gitignore",
                "bash",
                "markdown",
                "zig",
                "zsh",
            }

            local group = vim.api.nvim_create_augroup("PtahaOSTreesitter", { clear = true })
            vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
                group = group,
                callback = function()
                    if vim.bo.buftype ~= "" then
                        return
                    end

                    pcall(vim.treesitter.start, 0)
                end,
            })

            vim.api.nvim_create_autocmd("User", {
                group = group,
                pattern = "VeryLazy",
                once = true,
                callback = function()
                    require("nvim-treesitter").install(parsers)
                end,
            })
        end
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        lazy = false,
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    enable = true,
                    lookahead = true,
                    keymaps = {
                        ["af"] = "@function.outer",
                        ["if"] = "@function.inner",
                    },
                },
            })
        end,
    },
    {
        {
            "nvim-treesitter/nvim-treesitter-textobjects",
            branch = "main",
            init = function()
                -- Disable entire built-in ftplugin mappings to avoid conflicts.
                -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
                vim.g.no_plugin_maps = true

                -- Or, disable per filetype (add as you like)
                -- vim.g.no_python_maps = true
                -- vim.g.no_ruby_maps = true
                -- vim.g.no_rust_maps = true
                -- vim.g.no_go_maps = true
            end,
            config = function()
                require("nvim-treesitter-textobjects").setup({ select = { lookahead = true } })
                local select = require("nvim-treesitter-textobjects.select")
                local move = require("nvim-treesitter-textobjects.move")
                local swap = require("nvim-treesitter-textobjects.swap")

                for lhs, obj in pairs({
                    af = "@function.outer",  ["if"] = "@function.inner",
                    ac = "@class.outer",     ic = "@class.inner",     -- struct / impl
                    aa = "@parameter.outer", ia = "@parameter.inner", -- аргумент
                }) do
                    vim.keymap.set({ "x", "o" }, lhs, function() select.select_textobject(obj, "textobjects") end)
                end
                vim.keymap.set({ "n", "x", "o" }, "]f", function() move.goto_next_start("@function.outer", "textobjects") end)
                vim.keymap.set({ "n", "x", "o" }, "[f", function() move.goto_previous_start("@function.outer", "textobjects") end)
                vim.keymap.set("n", "<leader>l", function() swap.swap_next("@parameter.inner") end)
                vim.keymap.set("n", "<leader>h", function() swap.swap_previous("@parameter.inner") end)
            end,

        }
    }
}
