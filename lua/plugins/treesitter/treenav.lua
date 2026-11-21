local map = function(mode, mapping, rhs, desc)
  vim.keymap.set(mode, mapping, rhs, { desc = desc, noremap = true, silent = true })
end

return {
  "aaronik/treewalker.nvim",
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  opts = {
    highlight = true,         -- Whether to briefly highlight the node after jumping to it
    highlight_duration = 150, -- How long should above highlight last (in ms)
  },
  config = function(_, opts)
    require('treewalker').setup(opts)
    map({ 'n', 'v' }, '<up>', '<cmd>Treewalker Up<cr>', 'Treewalker Up')
    map({ 'n', 'v' }, '<down>', '<cmd>Treewalker Down<cr>', 'Treewalker Down')
    map({ 'n', 'v' }, '<right>', '<cmd>Treewalker Right<cr>', 'Treewalker Right')
    map({ 'n', 'v' }, '<left>', '<cmd>Treewalker Left<cr>', 'Treewalker Left')
    map('n', '<leader>tj', '<cmd>Treewalker SwapDown<cr>', 'Swap Down')
    map('n', '<leader>tk', '<cmd>Treewalker SwapUp<cr>', 'Swap Up')
    map('n', '<leader>tn', "<cmd>Treewalker SwapRight<cr>", 'Swap Next')
    map('n', '<leader>tp', "<cmd>Treewalker SwapLeft<cr>", 'Swap Prev')
  end
}
