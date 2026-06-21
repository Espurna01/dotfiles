local map = vim.keymap.set

map("n", "<leader>bD", "<cmd>:bd<cr>", { desc = "Delete buffer and window" })
map({ "n", "v" }, "<space>", "<Nop>", { silent = true, desc = "Remove space jumping characters" })
map({ "n", "v", "x", }, "j", function() 
  if vim.fn.line(".") == vim.fn.line("$") then
    return "o<Esc>"
  end
  if vim.v.count == 0 then
    return "gj"
  end
  return "j"
end, { desc = "go through wrap and add new lines when pressing j", expr = true, silent = true})
