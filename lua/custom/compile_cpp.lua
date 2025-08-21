vim.api.nvim_create_user_command("CompileAndRun", function()
  local file = vim.fn.expand("%:p")  -- lấy đường dẫn đầy đủ, tránh lỗi khi folder có dấu cách
  if not file:match("%.cpp$") then
    vim.notify("Not a C++ file", vim.log.levels.WARN)
    return
  end

  -- escape tên file có dấu cách bằng cách bọc trong dấu nháy kép
  local exe = file:gsub("%.cpp$", "")
  local compile_cmd = string.format('g++ -std=c++17 -Wall -Wextra -pedantic -O2 -o "%s" "%s"', exe, file)
  local result = os.execute(compile_cmd)

  if result == 0 then
    local run_cmd = string.format(
      'x-terminal-emulator -e bash -c "./%s; read -p \'Press enter to exit...\'"', exe
    )
    vim.fn.jobstart(run_cmd, { detach = true })
  else
    vim.notify("❌ Compilation failed", vim.log.levels.ERROR)
  end
end, {})

-- Map phím
vim.keymap.set("n", "<F5>", ":CompileAndRun<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<F9>", ":w<CR>:!clear<CR>:CompileAndRun<CR>", { noremap = true, silent = true })

