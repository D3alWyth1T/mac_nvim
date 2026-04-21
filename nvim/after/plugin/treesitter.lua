-- nvim-treesitter main branch setup (for Neovim 0.12+)
require('nvim-treesitter').setup({
    install_dir = vim.fn.stdpath('data') .. '/site'
})

-- Install common parsers (only the ones actually missing)
local want = { 'lua', 'vim', 'vimdoc', 'markdown', 'markdown_inline' }
local missing = vim.tbl_filter(function(l)
    return not pcall(vim.treesitter.language.add, l)
end, want)
if #missing > 0 then require('nvim-treesitter').install(missing) end

-- Enable treesitter highlighting for common filetypes
vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'lua', 'vim', 'markdown', 'python', 'javascript', 'typescript', 'rust', 'go', 'c', 'cpp' },
    callback = function() vim.treesitter.start() end,
})
