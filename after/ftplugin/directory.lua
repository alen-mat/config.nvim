vim.opt_local.number = false
vim.opt_local.relativenumber = false

vim.keymap.set('n', 'D', function()
  local name = vim.fn.expand('<cfile>')
  if name == '' then return end

  local dir = vim.api.nvim_buf_get_name(0)
  local target = vim.fs.joinpath(dir, name)

  local choice = vim.fn.confirm('Delete ' .. name .. '?', '&Yes\n&No', 2)
  if choice ~= 1 then return end

  local ok, err = vim.fs.rm(target, { recursive = true, force = true })
  if not ok then
    vim.notify('Failed to delete: ' .. tostring(err), vim.log.levels.ERROR)
    return
  end

-- Reload the dir.lua buffer
vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Plug>(nvim-dir-reload)', true, false, true), 'm', false)

end, { buffer = true, desc = 'Delete file or directory' })
vim.keymap.set('n', '%', function()
  vim.ui.input({ prompt = 'New file (end with / for dir): ' }, function(input)
    if not input or input == '' then
      return
    end

    -- dir.lua automatically sets the buffer-local CWD (:bcd) to the viewed directory
    local path = vim.fn.getcwd() .. '/' .. input

    if vim.endswith(input, '/') then
      vim.fn.mkdir(path, 'p')
      vim.cmd('edit .') -- Refresh directory listing
    else
      vim.fn.mkdir(vim.fn.fnamemodify(path, ':h'), 'p')
      vim.cmd.edit(vim.fn.fnameescape(path))
    end
  end)
end, { buffer = vim.api.nvim_get_current_buf(), desc = 'Create file or directory' })
-- vim: ts=2 sts=2 sw=2 et
