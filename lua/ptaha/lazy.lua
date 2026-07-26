-- BootV
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim" if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
     -- { import = "plugins" },
     {
	     'nvim-telescope/telescope.nvim', version = '*',
	     dependencies = {
		     'nvim-lua/plenary.nvim',
		     -- optional but recommended
		     { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	     },
     }, 
     {
	     "rose-pine/neovim",
	     name = "rose-pine",
	     config = function()
		     require("rose-pine").setup({ 
			     styles = {
				     bold = true,
				     italic = false,        -- ← по умолчанию true
				     transparency = false,		
			     }
		     })
		     vim.cmd.colorscheme("rose-pine")
	     end
     },
     {
	     'nvim-treesitter/nvim-treesitter',
	     lazy = false,
	     build = ':TSUpdate',
     },
     { 'ThePrimeagen/harpoon' },
     { 'mbbill/undotree' },
     { 'tpope/vim-fugitive' },
},
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
-- vim.cmd("colorscheme rose-pine")
-- vim.cmd("colorscheme rose-pine-main")
-- vim.cmd("colorscheme rose-pine-dawn")

   checker = { enabled = true },
})
