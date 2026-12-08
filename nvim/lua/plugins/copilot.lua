return {
  "zbirenbaum/copilot.lua",
  opts = {
    copilot_node_command = vim.fn.exepath("node") ~= "" and vim.fn.exepath("node") or "node",
  },
}
