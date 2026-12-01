-- Lets herdr reopen this nvim (and the <leader>vv pi session inside it) after a herdr restart.
local M = {}

local SOURCE = 'user:nvim'
local bin = vim.env.HERDR_BIN_PATH
local pane = vim.env.HERDR_PANE_ID
M.enabled = vim.env.HERDR_ENV == '1' and bin ~= nil and pane ~= nil

local last_seq = 0
local function next_seq()
  local sec, usec = vim.uv.gettimeofday()
  last_seq = math.max(last_seq + 1, sec * 1000000 + usec)
  return string.format('%d', last_seq)
end

local function herdr(args, wait)
  local job = vim.system(vim.list_extend({ bin, 'pane' }, args), { text = true })
  if wait then
    job:wait(1000)
  end
end

-- Without pi the resume command is plain `nvim`; the pi extension
-- C:\Users\toko\.pi\agent\extensions\nvim-herdr.ts reports `nvim -c "HerdrPiResume <session>"` while pi runs.
local leaving = false

function M.report_plain()
  if M.enabled and not leaving then
    herdr { 'report-agent', pane, '--source', SOURCE, '--agent', 'nvim', '--state', 'idle', '--seq', next_seq(), '--', 'nvim' }
  end
end

-- Env for the pi terminal: lets the pi extension report for this pane.
function M.pi_env()
  if not M.enabled then
    return nil
  end
  return { NVIM_HERDR_PANE_ID = pane, NVIM_HERDR_BIN = bin }
end

if M.enabled then
  -- Programs started inside nvim must not report to herdr themselves: the built-in herdr pi
  -- integration would claim the pane and resume plain pi instead of nvim.
  vim.env.HERDR_ENV = nil
  vim.env.HERDR_PANE_ID = nil

  local group = vim.api.nvim_create_augroup('herdr-resume', { clear = true })
  vim.api.nvim_create_autocmd('VimEnter', { group = group, callback = M.report_plain })
  vim.api.nvim_create_autocmd('VimLeavePre', {
    group = group,
    callback = function()
      leaving = true
      herdr({ 'release-agent', pane, '--source', SOURCE, '--agent', 'nvim', '--seq', next_seq() }, true)
    end,
  })
end

return M
