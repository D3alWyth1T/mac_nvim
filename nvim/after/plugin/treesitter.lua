-- nvim-treesitter main branch setup (for Neovim 0.12+)
require('nvim-treesitter').setup({
    install_dir = vim.fn.stdpath('data') .. '/site'
})

-- Install common parsers
require('nvim-treesitter').install({ 'lua', 'vim', 'vimdoc', 'markdown', 'markdown_inline' })

-- Enable treesitter highlighting for common filetypes
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'lua', 'vim', 'markdown', 'python', 'javascript', 'typescript', 'rust', 'go', 'c', 'cpp' },
    callback = function() vim.treesitter.start() end,
})
