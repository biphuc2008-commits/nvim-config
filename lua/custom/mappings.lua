local M = {}

M.general = {
  n = {
    -- F3: Compile & run C++ (Codeforces style)
    ["<F3>"] = {
      function()
        local file = vim.fn.expand("%:p")         -- full path
        local file_without_ext = vim.fn.expand("%:p:r") -- bỏ đuôi .cpp
        local compile_cmd = string.format("g++ -std=c++17 -Wall -O2 %s -o %s", file, file_without_ext)
        local compile_result = vim.fn.system(compile_cmd)

        if vim.v.shell_error == 0 then
          vim.cmd("!" .. file_without_ext)
        else
          print("Compile error:\n" .. compile_result)
        end
      end,
      "Compile & run C++ (Codeforces style)",
    },

    -- F%>4: Chỉ compile
    ["<F4>"] = {
      function()
        local file = vim.fn.expand("%:p")
        local file_without_ext = vim.fn.expand("%:p:r")
        local compile_cmd = string.format("g++ -std=c++17 -Wall -O2 %s -o %s", file, file_without_ext)
        vim.cmd("!" .. compile_cmd)
      end,
      "Compile C++ (Codeforces style)"
    },

    -- F5: Insert snippet template C++
    ["<F5>"] = {
      function()
        vim.cmd("r ~/.config/nvim/snippets/main.cpp")
      end,
      "Insert C++ snippet template",
    }
  }
}

M.dap = {
  plugin = true,
  n = {
    ["<leader>db"] = {
      function()
        vim.cmd("DapToggleBreakpoint")
      end,
      "Add breakpoint at line",
    },
    ["<leader>dr"] = {
      function()
        vim.cmd("DapContinue")
      end,
      "Start or continue the debugger",
    },
  },
}

return M

