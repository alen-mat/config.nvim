vim.cmd('highlight clear')
if vim.g.syntax_on then
  vim.cmd('syntax reset')
end
vim.g.colors_name = 'pallet'
require('pallet')
-- vim: ts=2 sts=2 sw=2 et
