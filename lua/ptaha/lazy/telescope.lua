return {

	'nvim-telescope/telescope.nvim', version = '*',
	dependencies = {
		"nvim-lua/plenary.nvim",
		-- optional but recommended
		{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	},


	config = function()
		require('telescope').setup({})

		local builtin = require('telescope.builtin')

        vim.keymap.set('n', '<leader>tg', builtin.git_files, { desc = 'Telescope find git files' })
        vim.keymap.set("n", "<leader>tl", builtin.live_grep)
        vim.keymap.set("n", "<leader>tb", builtin.buffers)
        vim.keymap.set("n", "<leader>td", builtin.diagnostics)
        vim.keymap.set("n", "<leader>tk", builtin.keymaps)
        vim.keymap.set("n", "<leader>tr", builtin.resume)
		vim.keymap.set('n', '<leader>tf', builtin.find_files, { desc = 'Telescope find files' })
		vim.keymap.set('n', '<leader>ts', function()
			builtin.grep_string({ search = vim.fn.input("Grep > ") });
		end)
	end

}
