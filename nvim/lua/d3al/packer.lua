-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'


  -- lua/plugins/rose-pine.lua
  use({
	  "rose-pine/neovim",
	  as = "rose-pine",
	  config = function()
		  vim.cmd("colorscheme rose-pine")
	  end
  })

  use ({
	  'nvim-treesitter/nvim-treesitter',
	  branch = 'main',
	  run = ':TSUpdate'
	})
  use ({
		  'nvim-telescope/telescope.nvim', tag = '0.1.8',
		  -- or                            , branch = '0.1.x',
		  requires = { {'nvim-lua/plenary.nvim'} }
	  })

  -- playground is now built into nvim-treesitter main branch (use :InspectTree)

  use "nvim-lua/plenary.nvim" -- don't forget to add this one if you don't have it yet!
  use ({
	  "ThePrimeagen/harpoon",
	  branch = "harpoon2",
	  requires = { {"nvim-lua/plenary.nvim"} }
  })
  use {
    'nvim-telekasten/telekasten.nvim',
    requires = {'nvim-telescope/telescope.nvim'}
  }
  use 'nvim-telekasten/calendar-vim'
  use {
    'D3alWyth1T/md_toc',
    config = function()
      require('md_toc').setup({
        -- Optional configuration (these are the defaults)
        style = 'gfm',              -- gfm, gitlab, redcarpet, marked
        list_marker = '*',          -- Character for list items
        indent_size = 4,            -- Spaces per indentation level
        min_level = 1,              -- Minimum heading level to include
        max_level = 6,              -- Maximum heading level to include
        auto_update = true,        -- Auto-update TOC on save
        fence_text = 'md_toc',      -- Text to use in fence comments
        telescope_navigation = true, -- Use Telescope for navigation
        telekasten_integration = true, -- Enable Telekasten integration
      })
    end
  }

  -- LSP Support
  use 'neovim/nvim-lspconfig'
  use 'hrsh7th/cmp-nvim-lsp'

  --Completion with nvim-cmp
  use ('mbbill/undotree')
  use ('tpope/vim-fugitive')
  use 'hrsh7th/nvim-cmp'
  use 'hrsh7th/cmp-buffer'
  use 'hrsh7th/cmp-path'
  use 'hrsh7th/cmp-cmdline'

  -- Snippets
  use 'L3MON4D3/LuaSnip'
  use 'saadparwaiz1/cmp_luasnip'
  use 'rafamadriz/friendly-snippets'
end)
