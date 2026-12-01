-- Quick notes: <leader>cc opens a box. Tab switches simple/big, Enter saves.
-- simple: appended as a bullet to General.md. big: saved to its own file (asks for a name).
local M = {}

M.dir = 'C:\\Workspaces\\Notes'

local modes = {
  simple = { color = '#7aa2f7', next = 'big' },
  big = { color = '#e0af68', next = 'simple' },
}

for name, m in pairs(modes) do
  vim.api.nvim_set_hl(0, 'NoteBorder_' .. name, { fg = m.color })
  vim.api.nvim_set_hl(0, 'NoteFooter_' .. name, { fg = '#1a1b26', bg = m.color, bold = true })
end

local function write(path, lines, append)
  vim.fn.mkdir(M.dir, 'p')
  vim.fn.writefile(lines, path, append and 'a' or '')
end

local function save_simple(lines)
  local text = vim.trim(table.concat(lines, ' '):gsub('%s+', ' '))
  write(M.dir .. '\\General.md', { '- ' .. text }, true)
  vim.notify('Note added to General.md')
end

local function save_big(lines)
  vim.ui.input({ prompt = 'Note file name: ' }, function(name)
    name = name and vim.trim(name) or ''
    if name == '' then
      vim.notify('Note not saved (no file name)', vim.log.levels.WARN)
      return
    end
    if not name:match '%.%w+$' then
      name = name .. '.md'
    end
    local path = M.dir .. '\\' .. name
    if vim.fn.filereadable(path) == 1 then
      vim.notify(name .. ' already exists, pick another name', vim.log.levels.WARN)
      return save_big(lines)
    end
    write(path, lines)
    vim.notify('Note saved to ' .. path)
  end)
end

function M.open()
  local mode = 'simple'
  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].filetype = 'markdown'

  local width = math.min(80, math.floor(vim.o.columns * 0.6))
  local height = math.min(12, math.floor(vim.o.lines * 0.4))
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2) - 1,
    col = math.floor((vim.o.columns - width) / 2),
    style = 'minimal',
    border = 'rounded',
    title = ' Note ',
    title_pos = 'center',
  })
  vim.wo[win].wrap = true
  vim.wo[win].linebreak = true

  local function render()
    vim.api.nvim_win_set_config(win, {
      footer = { { ' ' .. mode .. ' ', 'NoteFooter_' .. mode } },
      footer_pos = 'center',
    })
    vim.wo[win].winhighlight = 'FloatBorder:NoteBorder_' .. mode .. ',FloatTitle:NoteBorder_' .. mode
  end
  render()

  local function close()
    vim.cmd 'stopinsert'
    if vim.api.nvim_win_is_valid(win) then
      vim.api.nvim_win_close(win, true)
    end
  end

  local function confirm()
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    close()
    if vim.trim(table.concat(lines, '\n')) == '' then
      return
    end
    -- Defer so the float is gone before vim.ui.input draws.
    vim.schedule(function()
      if mode == 'simple' then
        save_simple(lines)
      else
        save_big(lines)
      end
    end)
  end

  local function toggle()
    mode = modes[mode].next
    render()
  end

  local map = function(modes_, lhs, fn)
    vim.keymap.set(modes_, lhs, fn, { buffer = buf, nowait = true })
  end
  map({ 'n', 'i' }, '<Tab>', toggle)
  map({ 'n', 'i' }, '<CR>', confirm)
  map('i', '<S-CR>', '<CR>')
  map('i', '<C-j>', '<CR>')
  map('n', '<Esc>', close)
  map('n', 'q', close)

  vim.api.nvim_create_autocmd('WinLeave', { buffer = buf, once = true, callback = close })
  vim.cmd 'startinsert'
end

vim.keymap.set('n', '<leader>cc', M.open, { desc = 'Write a note' })

return M
