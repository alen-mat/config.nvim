---@type {group:string, opts:vim.api.keyset.highlight}
local highlights= require('pallet.highlights')

for group, opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, opts)
end
