require('telekasten').setup({
  home = vim.fn.expand("~/notes"),
  dailies = vim.fn.expand('~/notes/day'),
  image_subdir = vim.fn.expand('~/notes/img'),
  image_link_style = "markdown",
  template_dir = vim.fn.expand('~/notes/templates'),
  template_new_daily = vim.fn.expand("~/notes/templates/template_new_daily.md")
})

-- Most used functions
vim.keymap.set("n", "<leader>nf", "<cmd>Telekasten find_notes<CR>")
vim.keymap.set("n", "<leader>ns", "<cmd>Telekasten search_notes<CR>")
vim.keymap.set("n", "<leader>nt", "<cmd>Telekasten goto_today<CR>")
vim.keymap.set("n", "<leader>nl", "<cmd>Telekasten follow_link<CR>")
vim.keymap.set("n", "<leader>nn", "<cmd>Telekasten new_note<CR>")
vim.keymap.set("n", "<leader>nd", "<cmd>Telekasten show_calendar<CR>")
vim.keymap.set("n", "<leader>nb", "<cmd>Telekasten show_backlinks<CR>")
vim.keymap.set("n", "<leader>ni", "<cmd>Telekasten paste_img_and_link<CR>")
vim.keymap.set("n", "<leader>np", "<cmd>Telekasten new_templated_note<CR>")


vim.keymap.set('n', '<leader>nc', '<cmd>MdTocGenerate<cr>', { desc = 'Generate TOC' })
vim.keymap.set('n', '<leader>nu', '<cmd>MdTocUpdate<cr>', { desc = 'Update TOC' })
vim.keymap.set('n', '<leader>nh', '<cmd>MdTocGoto<cr>', { desc = 'Jump to heading' })

-- Call insert link automatically when we start typing a link
vim.keymap.set("i", "[[", "<cmd>Telekasten insert_link<CR>")
