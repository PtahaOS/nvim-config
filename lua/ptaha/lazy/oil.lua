return {
    "stevearc/oil.nvim",
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    lazy = false,

    opts = {
        default_file_explorer = true,

        keymaps = {
            ["<C-s>"] = { false },
            ["<C-h>"] = { false },
            ["<C-t>"] = { false },
        },

        view_options = {
            show_hidden = true,

            is_always_hidden = function(name)
                return name == ".." -- наверх и так ведёт "-"
            end,
        },
    },
}
