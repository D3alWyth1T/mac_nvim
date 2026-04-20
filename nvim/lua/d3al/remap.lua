vim.g.mapleader = " "
vim.keymap.set("n", "<leader>ff", vim.cmd.Ex)
vim.keymap.set("n", "<leader>wc", function() vim.cmd("normal! g\7") end)
-- Map <leader>fr to prompt for the command
vim.keymap.set('n', '<leader>fr', function()
  local search = vim.fn.input('Search for: ')
  if search == '' then return end
  local replace = vim.fn.input('Replace with: ')
  
  -- Check if search term contains spaces (multi-word phrase)
  local pattern
  if string.find(search, ' ') then
    -- Multi-word phrase - use exact match without word boundaries
    pattern = vim.fn.escape(search, '/')
  else
    -- Single word - use word boundaries
    pattern = string.format('\\<%s\\>', vim.fn.escape(search, '/'))
  end
  
  vim.cmd(string.format('%%s/%s/%s/g', pattern, vim.fn.escape(replace, '/')))
end, { desc = 'Find and replace with smart word boundaries' })
-- Toggle comment on visual selection
vim.keymap.set("v", "<leader>lc", "gc", { remap = true, desc = "Toggle comment" })
