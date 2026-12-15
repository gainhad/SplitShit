vim.opt.makeprg = 'mise run build'
vim.opt.errorformat = table.concat({
  '%E❌ %f:%l:%c: %m',
  '%W⚠️ %f:%l:%c: %m',
  '%E%f:%l:%c: error: %m',
  '%W%f:%l:%c: warning: %m',
  '%-G%.%#',
}, ',')

-- xcbeautify can emit ANSI color codes; keep them out of quickfix text.
local function strip_ansi(s)
  return (s:gsub('\27%[[%d;]*m', ''))
end

vim.api.nvim_create_autocmd('QuickFixCmdPost', {
  group = vim.api.nvim_create_augroup('project-make-quickfix', { clear = true }),
  pattern = 'make',
  callback = function()
    local items = vim.fn.getqflist()
    for _, item in ipairs(items) do
      item.text = strip_ansi(item.text or '')
    end
    vim.fn.setqflist({}, 'r', { items = items })
  end,
})
