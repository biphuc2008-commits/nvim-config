vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end
vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },
  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)

--------------------------------------------------------------------
--  F3: Compile & Run C++ trong Floating Terminal
--------------------------------------------------------------------
vim.keymap.set('n', '<F3>', function()
  vim.cmd('w') -- Lưu file

  local file = vim.fn.expand("%:p")
  local file_without_ext = vim.fn.expand("%:p:r")

  local compile_cmd = string.format(
    'g++ -std=c++17 -DLOCAL -Wall -Wextra -pedantic -O2 -o "%s" "%s"',
    file_without_ext, file
  )
  local result = vim.fn.system(compile_cmd)

  if vim.v.shell_error == 0 then
    local buf = vim.api.nvim_create_buf(false, true)
    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.6)
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    vim.api.nvim_open_win(buf, true, {
      relative = 'editor',
      width = width,
      height = height,
      row = row,
      col = col,
      border = 'rounded',
      title = ' Output ',
      title_pos = 'center'
    })

    vim.fn.termopen(string.format('"%s"', file_without_ext))
    vim.cmd("startinsert")
  else
    print("❌ Compile failed:\n" .. result)
  end
end, { desc = "Compile and run C++ in floating terminal" })

--------------------------------------------------------------------
--  F4: Chỉ Compile C++
--------------------------------------------------------------------
vim.keymap.set('n', '<F4>', function()
  vim.cmd('w')

  local file = vim.fn.expand("%:p")
  local file_without_ext = vim.fn.expand("%:p:r")

  local compile_cmd = string.format(
    'g++ -std=c++17 -DLOCAL -Wall -Wextra -pedantic -O2 -o "%s" "%s"',
    file_without_ext, file
  )
  vim.fn.system(compile_cmd)
  print("✔ Compiled:", file)
end, { desc = "Compile C++ only" })

--------------------------------------------------------------------
--  F5: Chèn snippet template C++ + freopen
--------------------------------------------------------------------
vim.keymap.set('n', '<F5>', function()
  local snippet = vim.fn.expand("~/.config/nvim/main.cpp")
  if vim.fn.filereadable(snippet) == 1 then
    vim.cmd("0r " .. vim.fn.fnameescape(snippet))
  else
    print("⚠ Snippet file not found:", snippet)
    return
  end

  local name = vim.fn.expand("%:t:r")
  local line1 = string.format('    //freopen("%s.inp","r",stdin);', name)
  local line2 = string.format('    //freopen("%s.out","w",stdout);', name)

  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local in_main = false
  for i, text in ipairs(lines) do
    if text:match("^%s*int%s+main") then
      in_main = true
    elseif in_main and text:match("^%s*fast_io;") then
      vim.api.nvim_buf_set_lines(0, i, i, false, { line1, line2 })
      print("✔ Inserted snippet + freopen inside main()")
      return
    end
  end

  print("⚠ Không tìm thấy 'fast_io;' trong main()")
end, { desc = "Insert C++ snippet template + freopen" })

--------------------------------------------------------------------
--  <leader>sm: Chèn snippet template C++
--------------------------------------------------------------------
vim.keymap.set('n', '<leader>sm', function()
  local snippet = "~/.config/nvim/snippets/main.cpp"
  if vim.fn.filereadable(vim.fn.expand(snippet)) == 1 then
    vim.cmd("0r " .. snippet)
  else
    print("⚠ Snippet file not found:", snippet)
  end
end, { desc = "Insert C++ snippet template" })

--------------------------------------------------------------------
--  F9: Compile & Run C++ trong terminal ngoài
--------------------------------------------------------------------
vim.keymap.set('n', '<F9>', function()
  vim.cmd('w')

  local file = vim.fn.expand("%:p")
  local file_without_ext = vim.fn.expand("%:p:r")

  local compile_cmd = string.format(
    'g++ -std=c++17 -DLOCAL -Wall -Wextra -pedantic -O2 -o "%s" "%s"',
    file_without_ext, file
  )
  local result = vim.fn.system(compile_cmd)

  if vim.v.shell_error == 0 then
    local cmd = string.format(
      [[x-terminal-emulator -e bash -c '"%s"; read -p "Press enter to exit..."']],
      file_without_ext
    )
    os.execute(cmd)
  else
    print("❌ Compile failed:\n" .. result)
  end
end, { desc = "Compile and run C++ in external terminal" })

--------------------------------------------------------------------
--  <leader>l: Toggle diagnostics inline
--------------------------------------------------------------------
vim.keymap.set('n', '<leader>l', function()
  local config = vim.diagnostic.config()
  vim.diagnostic.config({
    virtual_text = not config.virtual_text,
    underline = not config.underline,
    signs = not config.signs,
  })
  print("Diagnostics toggled")
end, { desc = "Toggle diagnostics" })

--------------------------------------------------------------------
--  K: Hover docs (LSP hover giống VSCode)
--------------------------------------------------------------------
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover docs" })

