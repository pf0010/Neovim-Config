-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

-- keep the cursor centered when jumping
map("n", "n", "nzzzv", { desc = "Next Search Result (centered)" })
map("n", "N", "Nzzzv", { desc = "Prev Search Result (centered)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half Page Down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half Page Up (centered)" })

map("n", "J", "mzJ`z", { desc = "Join Lines (keep cursor)" })
map("x", "<leader>p", '"_dP', { desc = "Paste Without Yanking" })

map("n", "<leader>pa", function()
    local path = vim.fn.expand("%:p")
    vim.fn.setreg("+", path)
    vim.notify(path, vim.log.levels.INFO, { title = "Copied file path" })
end, { desc = "Copy Full File Path" })
