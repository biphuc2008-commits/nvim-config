-- ~/.config/nvim/lua/snippets/cpp.lua
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node

return {
  -- main function snippet
  s("main", {
    t("#include <bits/stdc++.h>"),
    t({"", "using namespace std;"}),
    t({"", "", "int main() {"}),
    t({"", "\t"}),
    i(0),
    t({"", "\treturn 0;"}),
    t({"", "}"}),
  }),
  
  -- freopen snippet
  s("fre", {
    t("\tfreopen(\""),
    f(function()
      return vim.fn.expand("%:t:r") .. ".inp"
    end, {}),
    t("\", \"r\", stdin);"),
    t({"", "\tfreopen(\""}),
    f(function()
      return vim.fn.expand("%:t:r") .. ".out"
    end, {}),
    t("\", \"w\", stdout);"),
  }),
  
  -- Thêm một số snippet hữu ích khác cho competitive programming
  s("fast", {
    t("\tios_base::sync_with_stdio(false);"),
    t({"", "\tcin.tie(NULL);"}),
  }),
  
  s("vec", {
    t("vector<"),
    i(1, "int"),
    t("> "),
    i(2, "v"),
    t("("),
    i(3, "n"),
    t(");"),
    i(0),
  }),
  
  s("pb", {
    t(".push_back("),
    i(1),
    t(");"),
    i(0),
  }),
  
  s("rep", {
    t("for(int "),
    i(1, "i"),
    t(" = 0; "),
    t("i"),
    t(" < "),
    i(2, "n"),
    t("; "),
    t("i"),
    t("++) {"),
    t({"", "\t"}),
    i(0),
    t({"", "}"}),
  }),
  
  s("ll", {
    t("long long "),
    i(1, "x"),
    t(" = "),
    i(2, "0"),
    t(";"),
    i(0),
  }),
  
  s("cin", {
    t("cin >> "),
    i(1),
    t(";"),
    i(0),
  }),
  
  s("cout", {
    t("cout << "),
    i(1),
    t(" << endl;"),
    i(0),
  })
}
