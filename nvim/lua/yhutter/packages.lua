vim.pack.add({
    { src = "https://github.com/ellisonleao/gruvbox.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.0") },
})

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', builtin.live_grep, {})

require('blink.cmp').setup({
    keymap = { preset = "super-tab" },
    completion = {
        menu = {
            draw = {
                columns = {
                    { "label", "label_description", gap = 1 },
                },
                padding = { 0, 1 }, -- padding only on right side
            }
        }
    }
})

require("gruvbox").setup()
vim.cmd.colorscheme("gruvbox")

