local map = function(mode, key, cmd, desc)
    vim.keymap.set(mode, key, cmd, { desc = desc })
end


-- General operation commands

--  mode, keybind,      command,        description

map('n', '<leader>w',  '<cmd>w<CR>',   'Save Current')
map('n', '<leader>a',  '<cmd>wa<CR>',  'Save All')
map('n', '<leader>x',  '<cmd>wqa<CR>', 'Save All & Quit')
map('n', '<leader>qq', '<cmd>q!<CR>',  'Quit Without Saving')
map('n', '<leader>qa', '<cmd>qa!<CR>', 'Quit all buffers Without Saving')
map('n', '<C-:>',      ':!',           'Run external shell command')
map('i', '<D-h>',      '<Left>',       'Move left in insert mode')
map('i', '<D-j>',      '<Down>',       'Move down in insert mode')
map('i', '<D-k>',      '<Up>',         'Move up in insert mode')
map('i', '<D-l>',      '<Right>',      'Move right in insert mode')
map('n', '<Tab>',      'za',           'Toggle fold')

map('n', '<leader>cn', '<cmd>cnext<CR>', 'Jump to next quickfix')
map('n', '<leader>cp', '<cmd>cprev<CR>', 'Jump to previous quickfix')
map('n', '<leader>co', '<cmd>copen<CR>', 'Open quickfix menu')
map('n', '<leader>cx', '<cmd>cclose<CR>', 'Close quickfix menu')
map('n', 'g[', '<C-t>', 'Pop tag stack')

vim.api.nvim_create_user_command("W",    "w",    {})
vim.api.nvim_create_user_command("Q",    "q",    {})
vim.api.nvim_create_user_command("Wq",   "wq",   {})
vim.api.nvim_create_user_command("WQ",   "wq",   {})
vim.api.nvim_create_user_command("Wqa",  "wqa",  {})

-- Easy terminal mode escape bind
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { silent = true })

-- Escape function switch
-- if search is highlighted, escape will unhighlight
-- if no search, escape enters insert mode
vim.keymap.set("n", "<Esc>", function()
  if vim.v.hlsearch == 1 then
    vim.cmd("nohlsearch")
  else
    vim.cmd("startinsert")
  end
end, {silent = true})
