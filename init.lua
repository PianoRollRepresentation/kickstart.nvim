--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = false

-- [[ Setting options ]]
-- See `:help vim.o`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.o.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
vim.o.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.o.signcolumn = 'yes'

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- Show which line your cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.o.confirm = true

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

vim.api.nvim_create_user_command('E', function()
  vim.cmd 'Explore'
end, {})
-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- <C-y> toggles between terminal (typing) mode and normal mode in terminal buffers.
-- Normal-mode mapping is buffer-local so <C-y> still scrolls in regular buffers.
vim.keymap.set('t', '<C-y>', '<C-\\><C-n>', { desc = 'Toggle terminal mode (leave)' })

-- gf in terminal buffers: find the path (optionally with :line[:col]) under the cursor,
-- even when the terminal app wrapped it over several lines, and open it in the left window.
local PATH_CHAR = '[^%s`\'"<>|()%[%]{}*,;]'
local MAX_WRAP_LINES = 5
local SEARCH_SKIP_DIRS = { ['.git'] = true, node_modules = true, bin = true, obj = true, dist = true, ['.angular'] = true }

local function path_exists(p)
  return p ~= '' and vim.uv.fs_stat(p) ~= nil
end

-- Split "file:12:5", "file:12-20" or "file#L12" into path, line, col
local function parse_location(text)
  -- Drop non-ASCII bytes at the edges (e.g. bullets, box lines)
  text = text:gsub('^[\128-\255]+', ''):gsub('[\128-\255]+$', '')
  text = text:gsub('^file:///', ''):gsub('[.:!?]+$', '')
  local path, lnum, col = text:match '^(.-):(%d+):(%d+)$'
  if not path then
    path, lnum = text:match '^(.-):(%d+)%-%d+$'
  end
  if not path then
    path, lnum = text:match '^(.-):(%d+)$'
  end
  if not path then
    path, lnum = text:match '^(.-)#L(%d+)'
  end
  path = (path or text):gsub('[.:]+$', '')
  return path, tonumber(lnum), tonumber(col)
end

local function resolve_path(path, roots)
  if path:match '^%a:[\\/]' or path:match '^[\\/]' then
    return path_exists(path) and path or nil
  end
  for _, root in ipairs(roots) do
    local full = vim.fs.joinpath(root, path)
    if path_exists(full) then
      return full
    end
  end
end

-- All ways to read the path under the cursor, longest (most joined lines) first
local function path_candidates(lines, row, col)
  local line = lines[row]:gsub('%s+$', '')
  if not line:sub(col, col):match(PATH_CHAR) then
    return {}
  end
  local s, e = col, col
  while s > 1 and line:sub(s - 1, s - 1):match(PATH_CHAR) do
    s = s - 1
  end
  while e < #line and line:sub(e + 1, e + 1):match(PATH_CHAR) do
    e = e + 1
  end

  local before, after = {}, {}
  if s == (line:find '%S' or s) then
    for r = row - 1, math.max(1, row - MAX_WRAP_LINES), -1 do
      local prev = lines[r]:gsub('%s+$', '')
      local part = prev:match('(' .. PATH_CHAR .. '+)$')
      if not part then
        break
      end
      table.insert(before, 1, part)
      if part ~= vim.trim(prev) then
        break
      end
    end
  end
  if e == #line then
    for r = row + 1, math.min(#lines, row + MAX_WRAP_LINES) do
      local nxt = lines[r]:gsub('%s+$', '')
      local part = nxt:match('^%s*(' .. PATH_CHAR .. '+)')
      if not part then
        break
      end
      table.insert(after, part)
      if part ~= vim.trim(nxt) then
        break
      end
    end
  end

  local token = line:sub(s, e)
  local result = {}
  for b = #before, 0, -1 do
    for a = #after, 0, -1 do
      local text = table.concat(before, '', #before - b + 1) .. token .. table.concat(after, '', 1, a)
      table.insert(result, text)
    end
  end
  return result
end

-- Find files named `name` below `root`, skipping big generated folders
local function search_by_name(root, name)
  local found = {}
  for rel, kind in vim.fs.dir(root, {
    depth = 25,
    skip = function(dir)
      return not SEARCH_SKIP_DIRS[vim.fs.basename(dir)]
    end,
  }) do
    if kind == 'file' and vim.fs.basename(rel) == name then
      table.insert(found, vim.fs.joinpath(root, rel))
      if #found >= 50 then
        break
      end
    end
  end
  return found
end

local function terminal_goto_file()
  local term_win = vim.api.nvim_get_current_win()
  local term_buf = vim.api.nvim_get_current_buf()
  local cursor = vim.api.nvim_win_get_cursor(0)
  local lines = vim.api.nvim_buf_get_lines(term_buf, 0, -1, false)
  -- Turn non-ASCII chars (non-breaking spaces, bullets, borders) into plain spaces of the same byte length,
  -- so wrapped paths are detected and cursor columns stay the same
  for i, l in ipairs(lines) do
    lines[i] = l:gsub('[\192-\247][\128-\191]*', function(ch)
      return (' '):rep(#ch)
    end)
  end
  local roots = { vim.b[term_buf].term_cwd or vim.fn.getcwd(), vim.fn.getcwd() }

  local candidates = path_candidates(lines, cursor[1], cursor[2] + 1)
  local path, lnum, col
  for _, text in ipairs(candidates) do
    local p, l, c = parse_location(text)
    path = resolve_path(p, roots)
    if path then
      lnum, col = l, c
      break
    end
  end

  local function is_normal(win)
    return win ~= term_win and vim.api.nvim_win_get_config(win).relative == '' and vim.bo[vim.api.nvim_win_get_buf(win)].buftype ~= 'terminal'
  end

  local function open(file, l, c)
    local target = vim.fn.win_getid(vim.fn.winnr 'h')
    if not is_normal(target) then
      target = nil
      for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if is_normal(win) then
          target = win
          break
        end
      end
    end
    if not target then
      vim.cmd 'leftabove vsplit'
      target = vim.api.nvim_get_current_win()
    end
    vim.api.nvim_set_current_win(target)
    vim.cmd.edit(vim.fn.fnameescape(vim.fs.normalize(file)))
    if l then
      l = math.min(l, vim.api.nvim_buf_line_count(0))
      vim.api.nvim_win_set_cursor(0, { l, math.max((c or 1) - 1, 0) })
      vim.cmd 'normal! zz'
    end
  end

  if path then
    open(path, lnum, col)
    return
  end

  -- Bare file name like "angular.json:12", or a path relative to a subfolder like "Sub\File.cs:12":
  -- search the project for files whose path ends with it
  local name, matches = '', {}
  local found_by_basename = {}
  for _, text in ipairs(candidates) do
    local p, l, c = parse_location(text)
    if p ~= '' then
      local suffix = vim.fs.normalize(p):lower():gsub('^%./', '')
      local basename = vim.fs.basename(vim.fs.normalize(p))
      found_by_basename[basename] = found_by_basename[basename] or search_by_name(roots[1], basename)
      matches = vim.tbl_filter(function(file)
        local f = vim.fs.normalize(file):lower()
        return f == suffix or f:sub(-#suffix - 1) == '/' .. suffix
      end, found_by_basename[basename])
      name, lnum, col = p, l, c
      if #matches > 0 then
        break
      end
    end
  end
  if name == '' then
    vim.notify('No file found under cursor. Text seen: ' .. vim.inspect(candidates), vim.log.levels.WARN)
    return
  end
  if #matches == 0 then
    vim.notify('No file found: ' .. name, vim.log.levels.WARN)
  elseif #matches == 1 then
    open(matches[1], lnum, col)
  else
    vim.ui.select(matches, {
      prompt = 'Several files named ' .. name,
      format_item = function(item)
        return vim.fs.relpath and vim.fs.relpath(roots[1], item) or item
      end,
    }, function(choice)
      if choice then
        open(choice, lnum, col)
      end
    end)
  end
end

vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('terminal-toggle-ctrl-y', { clear = true }),
  callback = function(args)
    vim.b[args.buf].term_cwd = vim.fn.getcwd()
    vim.keymap.set('n', '<C-y>', 'i', { buffer = args.buf, desc = 'Toggle terminal mode (enter)' })
    vim.keymap.set('n', 'gf', terminal_goto_file, { buffer = args.buf, desc = 'Go to file:line in the left window' })
  end,
})

-- Returns a function that toggles a single, persistent terminal running `cmd` in a vertical split.
-- opts.pass_esc: send <Esc> straight to the program instead of the global <Esc><Esc> "exit terminal mode" map.
-- opts.env / opts.on_exit: passed to jobstart. The returned function takes optional extra args for `cmd`.
local function make_terminal_toggle(cmd, opts)
  opts = opts or {}
  local term_buf = nil
  return function(extra_args)
    local buf_ok = term_buf and vim.api.nvim_buf_is_valid(term_buf)
    -- Start fresh if the process has exited
    if buf_ok then
      local chan = vim.bo[term_buf].channel
      if chan == 0 or vim.fn.jobwait({ chan }, 0)[1] ~= -1 then
        vim.api.nvim_buf_delete(term_buf, { force = true })
        buf_ok = false
      end
    end

    if buf_ok then
      local win = vim.fn.bufwinid(term_buf)
      if win ~= -1 then
        if #vim.api.nvim_tabpage_list_wins(0) == 1 then
          vim.cmd 'enew'
        else
          vim.api.nvim_win_hide(win)
        end
        return
      end
      vim.cmd 'vsplit'
      vim.api.nvim_win_set_buf(0, term_buf)
    else
      vim.cmd 'vsplit | enew'
      vim.fn.jobstart(extra_args and (cmd .. ' ' .. extra_args) or cmd, {
        term = true,
        env = type(opts.env) == 'function' and opts.env() or opts.env,
        on_exit = opts.on_exit,
      })
      term_buf = vim.api.nvim_get_current_buf()
      vim.bo[term_buf].bufhidden = 'hide'
      if opts.pass_esc then
        vim.keymap.set('t', '<Esc>', '<Esc>', { buffer = term_buf, nowait = true, desc = 'Send <Esc> to ' .. cmd })
      end
      -- Remember which keys scroll this program, so the mouse wheel can send them (see terminal_wheel).
      if opts.wheel then
        vim.b[term_buf].wheel_keys = opts.wheel
      end
    end
    vim.cmd 'startinsert'
  end
end

-- Mouse wheel over a terminal that has 'wheel_keys' (pi): nvim's terminal on Windows does not pass
-- the wheel to the program, so send the program's "scroll one line" key instead (3 lines per turn).
-- Over any other window the wheel works as normal.
local function terminal_wheel(dir)
  local key = dir == 'up' and '<ScrollWheelUp>' or '<ScrollWheelDown>'
  return function()
    local win = vim.fn.getmousepos().winid
    local buf = win ~= 0 and vim.api.nvim_win_get_buf(win) or nil
    local keys = buf and vim.b[buf].wheel_keys
    if not keys then
      return key
    end
    vim.schedule(function()
      vim.api.nvim_chan_send(vim.bo[buf].channel, keys[dir]:rep(3))
    end)
    return ''
  end
end
for _, mode in ipairs { 'n', 't' } do
  vim.keymap.set(mode, '<ScrollWheelUp>', terminal_wheel 'up', { expr = true, desc = 'Scroll (sends keys to pi)' })
  vim.keymap.set(mode, '<ScrollWheelDown>', terminal_wheel 'down', { expr = true, desc = 'Scroll (sends keys to pi)' })
end

-- Show full colors in terminal buffers, and tell pi that full colors work here.
-- Without this, pi inside nvim falls back to fewer colors and your messages are hard to tell apart.
vim.o.termguicolors = true
vim.env.PI_TRUE_COLOR = '1'

-- '--use-theme dark': nvim's terminal does not report its colors, so pi's default 'system' theme
-- would draw message and code boxes with no background. The 'dark' theme brings its own colors.
require 'custom.notes'
local herdr = require 'custom.herdr'
local toggle_pi = make_terminal_toggle('pi --use-theme dark', {
  pass_esc = true,
  -- Shift+Up / Shift+Down: bound to "scroll one line" in C:\Users\toko\.pi\agent\keybindings.json
  wheel = { up = '\27[1;2A', down = '\27[1;2B' },
  env = herdr.pi_env,
  on_exit = function()
    herdr.report_plain()
    -- herdr's process detection clears the pane's resume command shortly after it sees pi exit
    vim.defer_fn(herdr.report_plain, 4000)
  end,
})
vim.keymap.set('n', '<leader>vv', function()
  toggle_pi()
end, { desc = 'Toggle pi in a split' })

-- Used by herdr's resume command (see lua\custom\herdr.lua) to reopen the pi session after a restart.
vim.api.nvim_create_user_command('HerdrPiResume', function(args)
  local session = args.args
  vim.schedule(function()
    toggle_pi(vim.fn.filereadable(session) == 1 and ('--session ' .. vim.fn.shellescape(session)) or nil)
  end)
end, { nargs = 1 })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- remap netrw keybindings
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'netrw',
  callback = function()
    vim.keymap.set('n', 'l', '<CR>', { remap = true, buffer = true })
    vim.keymap.set('n', 'h', '-', { remap = true, buffer = true })
    -- netrw uses <C-l> for refresh; keep it for window navigation instead (refresh is on <leader>r)
    vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { buffer = true, desc = 'Move focus to the right window' })
    vim.keymap.set('n', '<leader>r', '<Plug>NetrwRefresh', { buffer = true, desc = 'Netrw [R]efresh' })
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'c' },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- Resolve root-absolute markdown links (e.g. `/src/Foo/bar.md`) against the
-- current working directory so `gf` opens them in repos that use GitHub-style
-- repo-root paths. Marksman itself does not resolve these, and Vim's built-in
-- `gf` treats leading `/` as filesystem-absolute, so we override it locally.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function(ev)
    vim.bo[ev.buf].suffixesadd = '.md'
    vim.keymap.set('n', 'gf', function()
      local fname = vim.fn.expand '<cfile>'
      local anchor = ''
      local hash = fname:find '#'
      if hash then
        anchor = fname:sub(hash)
        fname = fname:sub(1, hash - 1)
      end
      if fname:sub(1, 1) == '/' then
        fname = vim.fn.getcwd() .. fname
      end
      if vim.fn.filereadable(fname) == 0 and not fname:match '%.%w+$' then
        fname = fname .. '.md'
      end
      vim.cmd('edit ' .. vim.fn.fnameescape(fname) .. (anchor ~= '' and ' | normal! /' .. anchor:sub(2) .. '\r' or ''))
    end, { buffer = ev.buf, desc = 'gf with repo-root-absolute link support' })
  end,
})

-- Filter out marksman's "Link to non-existent document" warnings, since we use
-- repo-root-absolute links that marksman cannot resolve.
do
  local function filter_marksman(diags)
    return vim.tbl_filter(function(d)
      local m = (d.message or ''):lower()
      return not m:find 'non%-existent'
    end, diags or {})
  end

  local orig_publish = vim.lsp.handlers['textDocument/publishDiagnostics']
  vim.lsp.handlers['textDocument/publishDiagnostics'] = function(err, result, ctx, config)
    local client = vim.lsp.get_client_by_id(ctx.client_id)
    if client and client.name == 'marksman' and result and result.diagnostics then
      result.diagnostics = filter_marksman(result.diagnostics)
    end
    return orig_publish(err, result, ctx, config)
  end

  local orig_pull = vim.lsp.handlers['textDocument/diagnostic']
  if orig_pull then
    vim.lsp.handlers['textDocument/diagnostic'] = function(err, result, ctx, config)
      local client = vim.lsp.get_client_by_id(ctx.client_id)
      if client and client.name == 'marksman' and result and result.items then
        result.items = filter_marksman(result.items)
      end
      return orig_pull(err, result, ctx, config)
    end
  end
end

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- clang picks the newest "Visual Studio" install to find the C headers, which here is SSMS 22 (no C tools),
-- so tree-sitter parser builds fail with "'stdlib.h' file not found". Point clang at the real VS C tools instead.
if vim.fn.has 'win32' == 1 and not vim.env.VCToolsInstallDir then
  local files = vim.fn.glob('C:/Program Files/Microsoft Visual Studio/*/*/VC/Auxiliary/Build/Microsoft.VCToolsVersion.default.txt', false, true)
  table.sort(files)
  local file = files[#files]
  if file then
    local version = vim.trim(vim.fn.readfile(file)[1] or '')
    vim.env.VCToolsInstallDir = vim.fs.normalize(vim.fs.dirname(file) .. '/../../Tools/MSVC/' .. version) .. '/'
  end
end

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  'NMAC427/guess-indent.nvim', -- Detect tabstop and shiftwidth automatically
  'gpanders/editorconfig.nvim',

  -- NOTE: Plugins can also be added by using a table,
  -- with the first argument being the link and the following
  -- keys can be used to configure plugin behavior/loading/etc.
  --
  -- Use `opts = {}` to automatically pass options to a plugin's `setup()` function, forcing the plugin to be loaded.
  --

  -- Alternatively, use `config = function() ... end` for full control over the configuration.
  -- If you prefer to call `setup` explicitly, use:
  --    {
  --        'lewis6991/gitsigns.nvim',
  --        config = function()
  --            require('gitsigns').setup({
  --                -- Your gitsigns configuration here
  --            })
  --        end,
  --    }
  --
  -- Here is a more advanced example where we pass configuration
  -- options to `gitsigns.nvim`.
  --
  -- See `:help gitsigns` to understand what the configuration keys do
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },

  -- NOTE: Plugins can also be configured to run Lua code when they are loaded.
  --
  -- This is often very useful to both group configuration, as well as handle
  -- lazy loading plugins that don't need to be loaded immediately at startup.
  --
  -- For example, in the following configuration, we use:
  --  event = 'VimEnter'
  --
  -- which loads which-key before all the UI elements are loaded. Events can be
  -- normal autocommands events (`:help autocmd-events`).
  --
  -- Then, because we use the `opts` key (recommended), the configuration runs
  -- after the plugin has been loaded as `require(MODULE).setup(opts)`.

  { -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    opts = {
      -- delay between pressing a key and opening which-key (milliseconds)
      -- this setting is independent of vim.o.timeoutlen
      delay = 0,
      icons = {
        -- set icon mappings to true if you have a Nerd Font
        mappings = vim.g.have_nerd_font,
        -- If you are using a Nerd Font: set icons.keys to an empty table which will use the
        -- default which-key.nvim defined Nerd Font icons, otherwise define a string table
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-…> ',
          M = '<M-…> ',
          D = '<D-…> ',
          S = '<S-…> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          ScrollWheelDown = '<ScrollWheelDown> ',
          ScrollWheelUp = '<ScrollWheelUp> ',
          NL = '<NL> ',
          BS = '<BS> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
          F1 = '<F1>',
          F2 = '<F2>',
          F3 = '<F3>',
          F4 = '<F4>',
          F5 = '<F5>',
          F6 = '<F6>',
          F7 = '<F7>',
          F8 = '<F8>',
          F9 = '<F9>',
          F10 = '<F10>',
          F11 = '<F11>',
          F12 = '<F12>',
        },
      },

      -- Document existing key chains
      spec = {
        { '<leader>s', group = '[S]earch' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
      },
    },
  },

  -- NOTE: Plugins can specify dependencies.
  --
  -- The dependencies are proper plugin specifications as well - anything
  -- you do for a plugin at the top level, you can do for a dependency.
  --
  -- Use the `dependencies` key to specify the dependencies of a particular plugin

  { -- Fuzzy Finder (files, lsp, etc)
    'nvim-telescope/telescope.nvim',
    event = 'VimEnter',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { -- If encountering errors, see telescope-fzf-native README for installation instructions
        'nvim-telescope/telescope-fzf-native.nvim',

        -- `build` is used to run some command when the plugin is installed/updated.
        -- This is only run then, not every time Neovim starts up.
        build = 'make',

        -- `cond` is a condition used to determine whether this plugin should be
        -- installed and loaded.
        cond = function()
          return vim.fn.executable 'make' == 1
        end,
      },
      { 'nvim-telescope/telescope-ui-select.nvim' },

      -- Useful for getting pretty icons, but requires a Nerd Font.
      { 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
    },
    config = function()
      -- Telescope is a fuzzy finder that comes with a lot of different things that
      -- it can fuzzy find! It's more than just a "file finder", it can search
      -- many different aspects of Neovim, your workspace, LSP, and more!
      --
      -- The easiest way to use Telescope, is to start by doing something like:
      --  :Telescope help_tags
      --
      -- After running this command, a window will open up and you're able to
      -- type in the prompt window. You'll see a list of `help_tags` options and
      -- a corresponding preview of the help.
      --
      -- Two important keymaps to use while in Telescope are:
      --  - Insert mode: <c-/>
      --  - Normal mode: ?
      --
      -- This opens a window that shows you all of the keymaps for the current
      -- Telescope picker. This is really useful to discover what Telescope can
      -- do as well as how to actually do it!

      -- [[ Configure Telescope ]]
      -- See `:help telescope` and `:help telescope.setup()`
      -- Show file paths so the file name is always visible on the right. If the path is too
      -- wide, whole folders are dropped from the left and replaced by '...'. Folder and file
      -- names are never cut in the middle (only a single huge file name may still be cut).
      -- `space` is how much room the path gets: a number <= 1 is a share of the result list
      -- width (searches that show text after the path get less), a bigger number is a fixed width.
      local function path_display_keep_filename(space)
        return function(opts, path)
          local cwd = opts.cwd and require('telescope.utils').path_expand(opts.cwd) or vim.uv.cwd()
          path = require('plenary.path'):new(path):make_relative(cwd)

          local max_width = space
          if space <= 1 then
            if opts.__results_width == nil then
              local ok, status = pcall(require('telescope.state').get_status, vim.api.nvim_get_current_buf())
              if not ok or not status or not status.layout or not status.layout.results then
                return path
              end
              opts.__results_width = vim.api.nvim_win_get_width(status.layout.results.winid) - status.picker.selection_caret:len() - 2
            end
            local icon_width = (not opts.disable_devicons and pcall(require, 'nvim-web-devicons')) and 2 or 0
            max_width = math.floor(opts.__results_width * space) - (opts.__prefix or icon_width)
          end

          if vim.fn.strdisplaywidth(path) <= max_width then
            return path
          end

          local sep = path:match '[/\\]' or '/'
          local parts = vim.split(path, '[/\\]', { trimempty = true })
          local shown = parts[#parts]
          for i = #parts - 1, 1, -1 do
            local candidate = parts[i] .. sep .. shown
            if vim.fn.strdisplaywidth('...' .. sep .. candidate) > max_width then
              break
            end
            shown = candidate
          end
          return '...' .. sep .. shown
        end
      end

      local only_path = path_display_keep_filename(1)
      local workspace_symbols = { fname_width = 40, path_display = path_display_keep_filename(40) }

      require('telescope').setup {
        -- You can put your default mappings / updates / etc. in here
        --  All the info you're looking for is in `:help telescope.setup()`
        --
        defaults = {
          -- Grep, LSP (grr, gri, grd, grt, ...), quickfix and others show text after the path, so the path gets half the width.
          path_display = path_display_keep_filename(0.5),
          --   mappings = {
          --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
          --   },
        },
        pickers = {
          -- These only show the path, so it may use the full width.
          find_files = { path_display = only_path },
          git_files = { path_display = only_path },
          oldfiles = { path_display = only_path },
          buffers = { path_display = only_path },
          -- The path is the last column here, after the diagnostic text (half the width).
          diagnostics = { path_display = path_display_keep_filename(0.4) },
          lsp_workspace_symbols = workspace_symbols,
          lsp_dynamic_workspace_symbols = workspace_symbols,
        },
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown(),
          },
        },
      }

      -- Enable Telescope extensions if they are installed
      pcall(require('telescope').load_extension, 'fzf')
      pcall(require('telescope').load_extension, 'ui-select')

      -- See `:help telescope.builtin`
      local builtin = require 'telescope.builtin'
      vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
      vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
      vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
      vim.keymap.set('n', '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
      vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
      vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
      vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
      vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

      -- Slightly advanced example of overriding default behavior and theme
      vim.keymap.set('n', '<leader>/', function()
        -- You can pass additional configuration to Telescope to change the theme, layout, etc.
        builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
          winblend = 10,
          previewer = false,
        })
      end, { desc = '[/] Fuzzily search in current buffer' })

      -- It's also possible to pass additional configuration options.
      --  See `:help telescope.builtin.live_grep()` for information about particular keys
      vim.keymap.set('n', '<leader>s/', function()
        builtin.live_grep {
          grep_open_files = true,
          prompt_title = 'Live Grep in Open Files',
        }
      end, { desc = '[S]earch [/] in Open Files' })

      -- Shortcut for searching your Neovim configuration files
      vim.keymap.set('n', '<leader>sn', function()
        builtin.find_files { cwd = vim.fn.stdpath 'config' }
      end, { desc = '[S]earch [N]eovim files' })
    end,
  },

  -- LSP Plugins
  {
    -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
    -- used for completion, annotations and signatures of Neovim apis
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },
  {
    -- Main LSP Configuration
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      -- Mason must be loaded before its dependents so we need to set it up here.
      -- NOTE: `opts = {}` is the same as calling `require('mason').setup({})`
      { 'mason-org/mason.nvim', opts = {} },
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',

      -- Useful status updates for LSP.
      { 'j-hui/fidget.nvim', opts = {} },

      -- Allows extra capabilities provided by blink.cmp
      'saghen/blink.cmp',
    },
    config = function()
      -- Brief aside: **What is LSP?**
      --
      -- LSP is an initialism you've probably heard, but might not understand what it is.
      --
      -- LSP stands for Language Server Protocol. It's a protocol that helps editors
      -- and language tooling communicate in a standardized fashion.
      --
      -- In general, you have a "server" which is some tool built to understand a particular
      -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
      -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
      -- processes that communicate with some "client" - in this case, Neovim!
      --
      -- LSP provides Neovim with features like:
      --  - Go to definition
      --  - Find references
      --  - Autocompletion
      --  - Symbol Search
      --  - and more!
      --
      -- Thus, Language Servers are external tools that must be installed separately from
      -- Neovim. This is where `mason` and related plugins come into play.
      --
      -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
      -- and elegantly composed help section, `:help lsp-vs-treesitter`

      -- Some files have two language servers that answer the same question (in Angular .ts files
      -- both `ts_ls` and `angularls`), so references/definitions came back twice. Drop results
      -- that point to a spot an earlier server already returned. Both servers are still asked,
      -- because angularls also finds uses inside HTML templates.
      local location_methods = {
        ['textDocument/references'] = true,
        ['textDocument/definition'] = true,
        ['textDocument/declaration'] = true,
        ['textDocument/typeDefinition'] = true,
        ['textDocument/implementation'] = true,
      }
      local buf_request_all = vim.lsp.buf_request_all
      ---@diagnostic disable-next-line: duplicate-set-field
      vim.lsp.buf_request_all = function(bufnr, method, params, handler)
        if not location_methods[method] then
          return buf_request_all(bufnr, method, params, handler)
        end
        return buf_request_all(bufnr, method, params, function(results, ...)
          local seen = {}
          for _, response in pairs(results) do
            if response.result and not response.err then
              local locations = vim.islist(response.result) and response.result or { response.result }
              local kept = {}
              for _, location in ipairs(locations) do
                local uri = location.uri or location.targetUri
                local range = location.range or location.targetSelectionRange
                local key = uri and range and (vim.fs.normalize(vim.uri_to_fname(uri)):lower() .. ':' .. range.start.line .. ':' .. range.start.character)
                if not key or not seen[key] then
                  if key then
                    seen[key] = true
                  end
                  table.insert(kept, location)
                end
              end
              response.result = kept
            end
          end
          return handler(results, ...)
        end)
      end

      -- LSP references don't say whether a place reads or writes, so guess it from the text:
      -- a write is the name followed by '=', '+=', '??=', '++', ... (not '==' or '=>'),
      -- '++x' / '--x', or a declaration with a value ('let x: T = 1').
      -- Indirect changes like 'list.push(x)' or 'patchState(...)' are not found.
      local write_after_name = {
        '^%s*=[^=>]',
        '^!%s+=[^=]',
        '^%s*[%+%-%*/%%&|%^]=',
        '^%s*%*%*=',
        '^%s*<<=',
        '^%s*>>>?=',
        '^%s*&&=',
        '^%s*||=',
        '^%s*%?%?=',
        '^%s*%+%+',
        '^%s*%-%-',
      }
      local function is_write(line, col)
        local name = line:sub(col):match '^[%w_$#]+'
        if not name then
          return false
        end
        local before, after = line:sub(1, col - 1), line:sub(col + #name) .. ' '
        for _, pattern in ipairs(write_after_name) do
          if after:match(pattern) then
            return true
          end
        end
        if before:match '%+%+%s*$' or before:match '%-%-%s*$' then
          return true
        end
        local declaration = before:match '%f[%w]let%s+$'
          or before:match '%f[%w]const%s+$'
          or before:match '%f[%w]var%s+$'
          or before:match '%f[%w]readonly%s+$'
          or before:match '%f[%w]private%s+$'
          or before:match '%f[%w]protected%s+$'
          or before:match '%f[%w]public%s+$'
          or before:match '%f[%w]static%s+$'
          or before:match '^%s*$'
        return declaration ~= nil and after:match '^[!?]?%s*:[^;]-[^=!<>]=[^=>]' ~= nil
      end

      local function lsp_write_references()
        local bufnr = vim.api.nvim_get_current_buf()
        vim.lsp.buf_request_all(bufnr, 'textDocument/references', function(client)
          local params = vim.lsp.util.make_position_params(0, client.offset_encoding)
          params.context = { includeDeclaration = true }
          return params
        end, function(results)
          local items, encoding = {}, 'utf-16'
          for client_id, response in pairs(results) do
            local client = vim.lsp.get_client_by_id(client_id)
            if response.result and client then
              encoding = client.offset_encoding
              for _, item in ipairs(vim.lsp.util.locations_to_items(response.result, encoding)) do
                if is_write(item.text or '', item.col) then
                  table.insert(items, item)
                end
              end
            end
          end

          if #items == 0 then
            vim.notify('No write references found', vim.log.levels.WARN)
          else
            local conf = require('telescope.config').values
            require('telescope.pickers')
              .new({}, {
                prompt_title = 'LSP Write References',
                finder = require('telescope.finders').new_table {
                  results = items,
                  entry_maker = require('telescope.make_entry').gen_from_quickfix {},
                },
                previewer = conf.qflist_previewer {},
                sorter = conf.generic_sorter {},
                push_cursor_on_edit = true,
              })
              :find()
          end
        end)
      end

      --  This function gets run when an LSP attaches to a particular buffer.
      --    That is to say, every time a new file is opened that is associated with
      --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
      --    function will be executed to configure the current buffer
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
        callback = function(event)
          -- NOTE: Remember that Lua is a real programming language, and as such it is possible
          -- to define small helper and utility functions so you don't have to repeat yourself.
          --
          -- In this case, we create a function that lets us more easily define mappings specific
          -- for LSP related items. It sets the mode, buffer and description for us each time.
          local map = function(keys, func, desc, mode)
            mode = mode or 'n'
            vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end

          -- Rename the variable under your cursor.
          --  Most Language Servers support renaming across files, etc.
          map('grn', vim.lsp.buf.rename, '[R]e[n]ame')

          -- Execute a code action, usually your cursor needs to be on top of an error
          -- or a suggestion from your LSP for this to activate.
          map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

          -- Find references for the word under your cursor.
          map('grr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')

          -- Find only the places that write (assign/change) the word under your cursor.
          map('grw', lsp_write_references, '[G]oto [W]rite references')

          -- Jump to the implementation of the word under your cursor.
          --  Useful when your language has ways of declaring types without an actual implementation.
          map('gri', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')

          -- Jump to the definition of the word under your cursor.
          --  This is where a variable was first declared, or where a function is defined, etc.
          --  To jump back, press <C-t>.
          map('grd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')

          -- WARN: This is not Goto Definition, this is Goto Declaration.
          --  For example, in C this would take you to the header.
          map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

          -- Fuzzy find all the symbols in your current document.
          --  Symbols are things like variables, functions, types, etc.
          map('gO', require('telescope.builtin').lsp_document_symbols, 'Open Document Symbols')

          -- Fuzzy find all the symbols in your current workspace.
          --  Similar to document symbols, except searches over your entire project.
          map('gW', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Open Workspace Symbols')

          -- Jump to the type of the word under your cursor.
          --  Useful when you're not sure what type a variable is and you want to see
          --  the definition of its *type*, not where it was *defined*.
          map('grt', require('telescope.builtin').lsp_type_definitions, '[G]oto [T]ype Definition')

          -- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
          ---@param client vim.lsp.Client
          ---@param method vim.lsp.protocol.Method
          ---@param bufnr? integer some lsp support methods only in specific files
          ---@return boolean
          local function client_supports_method(client, method, bufnr)
            if vim.fn.has 'nvim-0.11' == 1 then
              return client:supports_method(method, bufnr)
            else
              return client.supports_method(method, { bufnr = bufnr })
            end
          end

          -- The following two autocommands are used to highlight references of the
          -- word under your cursor when your cursor rests there for a little while.
          --    See `:help CursorHold` for information about when this is executed
          --
          -- When you move your cursor, the highlights will be cleared (the second autocommand).
          local client = vim.lsp.get_client_by_id(event.data.client_id)
          if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
            local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
            vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.document_highlight,
            })

            vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
              buffer = event.buf,
              group = highlight_augroup,
              callback = vim.lsp.buf.clear_references,
            })

            vim.api.nvim_create_autocmd('LspDetach', {
              group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
              callback = function(event2)
                vim.lsp.buf.clear_references()
                vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
              end,
            })
          end

          -- The following code creates a keymap to toggle inlay hints in your
          -- code, if the language server you are using supports them
          --
          -- This may be unwanted, since they displace some of your code
          if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
            map('<leader>th', function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
            end, '[T]oggle Inlay [H]ints')
          end
        end,
      })

      -- Diagnostic Config
      -- See :help vim.diagnostic.Opts
      vim.diagnostic.config {
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = vim.diagnostic.severity.ERROR },
        signs = vim.g.have_nerd_font and {
          text = {
            [vim.diagnostic.severity.ERROR] = '󰅚 ',
            [vim.diagnostic.severity.WARN] = '󰀪 ',
            [vim.diagnostic.severity.INFO] = '󰋽 ',
            [vim.diagnostic.severity.HINT] = '󰌶 ',
          },
        } or {},
        virtual_text = {
          source = 'if_many',
          spacing = 2,
          format = function(diagnostic)
            local diagnostic_message = {
              [vim.diagnostic.severity.ERROR] = diagnostic.message,
              [vim.diagnostic.severity.WARN] = diagnostic.message,
              [vim.diagnostic.severity.INFO] = diagnostic.message,
              [vim.diagnostic.severity.HINT] = diagnostic.message,
            }
            return diagnostic_message[diagnostic.severity]
          end,
        },
      }

      -- LSP servers and clients are able to communicate to each other what features they support.
      --  By default, Neovim doesn't support everything that is in the LSP specification.
      --  When you add blink.cmp, luasnip, etc. Neovim now has *more* capabilities.
      --  So, we create new capabilities with blink.cmp, and then broadcast that to the servers.
      local capabilities = require('blink.cmp').get_lsp_capabilities()

      -- Enable the following language servers
      --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
      --
      --  Add any additional override configuration in the following tables. Available keys are:
      --  - cmd (table): Override the default command used to start the server
      --  - filetypes (table): Override the default list of associated filetypes for the server
      --  - capabilities (table): Override fields in capabilities. Can be used to disable certain LSP features.
      --  - settings (table): Override the default settings passed when initializing the server.
      --        For example, to see the options for `lua_ls`, you could go to: https://luals.github.io/wiki/settings/
      local servers = {
        -- clangd = {},
        -- gopls = {},
        -- pyright = {},
        -- rust_analyzer = {},
        -- ... etc. See `:help lspconfig-all` for a list of all the pre-configured LSPs
        --
        -- Some languages (like typescript) have entire language plugins that can be useful:
        --    https://github.com/pmizio/typescript-tools.nvim
        --
        -- But for many setups, the LSP (`ts_ls`) will work just fine
        -- ts_ls = {},
        --

        lua_ls = {
          -- cmd = { ... },
          -- filetypes = { ... },
          -- capabilities = {},
          settings = {
            Lua = {
              completion = {
                callSnippet = 'Replace',
              },
              -- You can toggle below to ignore Lua_LS's noisy `missing-fields` warnings
              -- diagnostics = { disable = { 'missing-fields' } },
            },
          },
        },

        gopls = {},
        ts_ls = {},
        clangd = {},
        marksman = {},

        html = {},
        cssls = {},
        emmet_language_server = {},
        angularls = {},
        bicep = {},
        -- C# is handled by seblj/roslyn.nvim (Microsoft Roslyn LSP), see lua/custom/plugins/roslyn.lua.
      }

      -- Ensure the servers and tools above are installed
      --
      -- To check the current status of installed tools and/or manually install
      -- other tools, you can run
      --    :Mason
      --
      -- You can press `g?` for help in this menu.
      --
      -- `mason` had to be setup earlier: to configure its options see the
      -- `dependencies` table for `nvim-lspconfig` above.
      --
      -- You can add other tools here that you want Mason to install
      -- for you, so that they are available from within Neovim.
      local ensure_installed = vim.tbl_keys(servers or {})
      vim.list_extend(ensure_installed, {
        'netcoredbg', -- Used to debug .NET code
        'stylua', -- Used to format Lua code
        'eslint_d', -- Used to auto-fix eslint issues (e.g. consistent-type-imports) on save
      })
      require('mason-tool-installer').setup { ensure_installed = ensure_installed }

      require('mason-lspconfig').setup {
        ensure_installed = {}, -- explicitly set to an empty table (Kickstart populates installs via mason-tool-installer)
        automatic_installation = false,
        automatic_enable = {
          exclude = { 'roslyn_ls' }, -- handled by seblyng/roslyn.nvim
        },
        handlers = {
          function(server_name)
            if server_name == 'roslyn' or server_name == 'roslyn_ls' then
              -- C# is handled by seblyng/roslyn.nvim; skip lspconfig's roslyn_ls so we don't run a duplicate server.
              return
            end
            local server = servers[server_name] or {}
            -- This handles overriding only values explicitly passed
            -- by the server configuration above. Useful when disabling
            -- certain features of an LSP (for example, turning off formatting for ts_ls)
            server.capabilities = vim.tbl_deep_extend('force', {}, capabilities, server.capabilities or {})
            require('lspconfig')[server_name].setup(server)
          end,
        },
      }
    end,
  },

  { -- Autoformat
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(bufnr)
        -- Disable "format_on_save lsp_fallback" for languages that don't
        -- have a well standardized coding style. You can add additional
        -- languages here or re-enable it for the disabled ones.
        local disable_filetypes = { c = true, cpp = true, cs = true }
        if disable_filetypes[vim.bo[bufnr].filetype] then
          return nil
        else
          return {
            timeout_ms = 10000,
            lsp_format = 'fallback',
          }
        end
      end,
      formatters_by_ft = {
        lua = { 'stylua' },
        -- Conform can also run multiple formatters sequentially
        -- python = { "isort", "black" },
        --
        -- You can use 'stop_after_first' to run the first available formatter from the list
        javascript = { 'prettier' },
        javascriptreact = { 'prettier' },
        typescript = { 'prettier' },
        typescriptreact = { 'prettier' },
      },
    },
    init = function()
      -- eslint_d does type-aware linting in this repo (parserOptions.projectService),
      -- which can take seconds. Run its --fix asynchronously after the save completes
      -- instead of blocking format_on_save, so saving/typing never waits on it.
      vim.api.nvim_create_autocmd('BufWritePost', {
        pattern = { '*.js', '*.jsx', '*.ts', '*.tsx' },
        callback = function(args)
          require('conform').format {
            bufnr = args.buf,
            async = true,
            formatters = { 'eslint_d' },
            lsp_format = 'never',
          }
        end,
      })
    end,
  },

  { -- Autocompletion
    'saghen/blink.cmp',
    event = 'VimEnter',
    version = '1.*',
    dependencies = {
      -- Snippet Engine
      {
        'L3MON4D3/LuaSnip',
        version = '2.*',
        build = (function()
          -- Build Step is needed for regex support in snippets.
          -- This step is not supported in many windows environments.
          -- Remove the below condition to re-enable on windows.
          if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
            return
          end
          return 'make install_jsregexp'
        end)(),
        dependencies = {
          -- `friendly-snippets` contains a variety of premade snippets.
          --    See the README about individual language/framework/plugin snippets:
          --    https://github.com/rafamadriz/friendly-snippets
          -- {
          --   'rafamadriz/friendly-snippets',
          --   config = function()
          --     require('luasnip.loaders.from_vscode').lazy_load()
          --   end,
          -- },
        },
        opts = {},
      },
      'folke/lazydev.nvim',
    },
    --- @module 'blink.cmp'
    --- @type blink.cmp.Config
    opts = {
      keymap = {
        -- 'default' (recommended) for mappings similar to built-in completions
        --   <c-y> to accept ([y]es) the completion.
        --    This will auto-import if your LSP supports it.
        --    This will expand snippets if the LSP sent a snippet.
        -- 'super-tab' for tab to accept
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- For an understanding of why the 'default' preset is recommended,
        -- you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        --
        -- All presets have the following mappings:
        -- <tab>/<s-tab>: move to right/left of your snippet expansion
        -- <c-space>: Open menu or open docs if already open
        -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
        -- <c-e>: Hide menu
        -- <c-k>: Toggle signature help
        --
        -- See :h blink-cmp-config-keymap for defining your own keymap
        preset = 'super-tab',

        -- navigation
        ['<C-j>'] = { 'select_next', 'fallback' },
        ['<C-k>'] = { 'select_prev', 'fallback' },

        -- confirm with <C-l>
        ['<C-l>'] = { 'accept', 'fallback' },

        ['<C-h>'] = { 'show', 'show_documentation', 'hide_documentation' },

        -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
        --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
      },

      appearance = {
        -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
        -- Adjusts spacing to ensure icons are aligned
        nerd_font_variant = 'mono',
      },

      completion = {
        -- By default, you may press `<c-space>` to show the documentation.
        -- Optionally, set `auto_show = true` to show the documentation after a delay.
        documentation = { auto_show = false, auto_show_delay_ms = 500 },
      },

      sources = {
        default = { 'lsp', 'path', 'snippets', 'lazydev' },
        providers = {
          lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
        },
      },

      snippets = { preset = 'luasnip' },

      -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
      -- which automatically downloads a prebuilt binary when enabled.
      --
      -- By default, we use the Lua implementation instead, but you may enable
      -- the rust implementation via `'prefer_rust_with_warning'`
      --
      -- See :h blink-cmp-config-fuzzy for more information
      fuzzy = { implementation = 'prefer_rust_with_warning' },

      -- Shows a signature help window while you type arguments for a function
      signature = { enabled = true },
    },
  },

  { -- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command in the config to whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    'folke/tokyonight.nvim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    config = function()
      ---@diagnostic disable-next-line: missing-fields
      require('tokyonight').setup {
        styles = {
          comments = { italic = false }, -- Disable italics in comments
        },
      }

      -- Load the colorscheme here.
      -- Like many other themes, this one has different styles, and you could load
      -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
      vim.cmd.colorscheme 'tokyonight-night'
    end,
  },

  -- Highlight todo, notes, etc in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },

  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    config = function()
      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
      --  - ci'  - [C]hange [I]nside [']quote
      require('mini.ai').setup { n_lines = 500 }

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      --
      -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
      -- - sd'   - [S]urround [D]elete [']quotes
      -- - sr)'  - [S]urround [R]eplace [)] [']
      require('mini.surround').setup()

      -- Simple and easy statusline.
      --  You could remove this setup call if you don't like it,
      --  and try some other statusline plugin
      local statusline = require 'mini.statusline'
      -- set use_icons to true if you have a Nerd Font
      -- Custom layout so the file name is always fully visible:
      -- path relative to the project, long branch names shortened, and when space runs out
      -- the git/LSP info is cut first (the '%<' marks where cutting starts).
      statusline.setup {
        use_icons = vim.g.have_nerd_font,
        content = {
          active = function()
            local mode, mode_hl = statusline.section_mode { trunc_width = 120 }
            local git = statusline.section_git { trunc_width = 40 }
            local diff = statusline.section_diff { trunc_width = 75 }
            local diagnostics = statusline.section_diagnostics { trunc_width = 75 }
            local lsp = statusline.section_lsp { trunc_width = 75 }
            local fileinfo = statusline.section_fileinfo { trunc_width = 120 }
            local location = statusline.section_location { trunc_width = 75 }
            local search = statusline.section_searchcount { trunc_width = 75 }

            if vim.fn.strchars(git) > 35 then
              git = vim.fn.strcharpart(git, 0, 34) .. '…'
            end

            local filename = '%t'
            if vim.bo.buftype ~= 'terminal' then
              local path = vim.fn.expand '%:~:.'
              filename = (path == '' and '[No Name]' or path:gsub('%%', '%%%%')) .. '%m%r'
            end

            return statusline.combine_groups {
              { hl = mode_hl, strings = { mode } },
              '%<',
              { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics, lsp } },
              { hl = 'MiniStatuslineFilename', strings = { filename } },
              '%=',
              { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
              { hl = mode_hl, strings = { search, location } },
            }
          end,
        },
      }

      -- You can configure sections in the statusline by overriding their
      -- default behavior. For example, here we set the section for
      -- cursor location to LINE:COLUMN
      ---@diagnostic disable-next-line: duplicate-set-field
      statusline.section_location = function()
        return '%2l:%-2v'
      end

      -- ... and there is more!
      --  Check out: https://github.com/echasnovski/mini.nvim
    end,
  },
  { -- Pretty rendering of markdown buffers (headings, bullets, code blocks, etc.)
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    ft = { 'markdown' },
    opts = {
      heading = {
        icons = {},
      },
      bullet = {
        icons = { '*', '+', '-' },
      },
      checkbox = {
        unchecked = { icon = '[ ]' },
        checked = { icon = '[x]' },
      },
    },
  },
  { -- Highlight, edit, and navigate code
    'nvim-treesitter/nvim-treesitter',
    -- The old 'master' branch is archived and breaks on Neovim 0.12+.
    -- The 'main' branch only installs parsers/queries; highlighting and
    -- indentation are enabled below via a FileType autocmd.
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
    dependencies = {
      -- Auto-close/rename HTML tags
      { 'windwp/nvim-ts-autotag', opts = {} },
    },
    config = function()
      local ts = require 'nvim-treesitter'

      -- No MSVC installed; zig-cc.cmd (in ~/.local/bin) wraps zig cc for tree-sitter builds
      if vim.fn.has 'win32' == 1 and not vim.env.CC and vim.fn.executable 'zig-cc.cmd' == 1 then
        vim.env.CC = 'zig-cc.cmd'
      end

      ts.install {
        'bash',
        'c',
        'c_sharp',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'query',
        'vim',
        'go',
        'javascript',
        'bicep',
      }

      local ignore_install = { vimdoc = true }
      -- Languages that rely on vim's regex highlighting for indent rules
      local regex_highlight = { ruby = true }

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-setup', { clear = true }),
        callback = function(args)
          local buf, ft = args.buf, args.match
          local lang = vim.treesitter.language.get_lang(ft) or ft

          -- Autoinstall languages that are not installed
          if not ignore_install[lang]
            and vim.tbl_contains(ts.get_available(), lang)
            and not vim.tbl_contains(ts.get_installed(), lang)
          then
            ts.install(lang)
          end

          -- Highlighting (silently skipped if no parser is available yet)
          if not pcall(vim.treesitter.start, buf, lang) then
            return
          end

          if regex_highlight[lang] then
            vim.bo[buf].syntax = 'on'
          else
            -- Treesitter-based indentation
            vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
    -- There are additional nvim-treesitter modules that you can use to interact
    -- with nvim-treesitter. You should go explore a few and see what interests you:
    --
    --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
  },

  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  -- require 'kickstart.plugins.debug',
  -- require 'kickstart.plugins.indent_line',
  -- require 'kickstart.plugins.lint',
  -- require 'kickstart.plugins.autopairs',
  -- require 'kickstart.plugins.neo-tree',
  require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps
  -- require 'custom.plugins.cmp',
  require 'custom.plugins.autopairs',

  -- NOTE: The import below can automatically add your own plugins, configuration, etc from `lua/custom/plugins/*.lua`
  --    This is the easiest way to modularize your config.
  --
  --  Uncomment the following line and add your plugins to `lua/custom/plugins/*.lua` to get going.
  { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search
}, {
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

-- Mouse hover popups for diagnostics and breakpoint state (see lua/custom/mouse_hover.lua).
require('custom.mouse_hover').setup()

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
--
--
