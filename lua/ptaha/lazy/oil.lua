return {
	"stevearc/oil.nvim",
	opts = {},
	dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	lazy = false,

	config = function()
		require("oil").setup({
			default_file_explorer = true,

			show_hidden = true,
			is_hidden_file = function(name, bufnr)
				local m = name:match("^%.")
				return m ~= nil
			end,
			-- This function defines what will never be shown, even when `show_hidden` is set
		})
	end,
}
