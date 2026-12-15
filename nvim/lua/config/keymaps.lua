vim.keymap.set("n", "<leader>ww", ":w<CR>", { desc = "Write file" })

vim.keymap.set("n", "<leader>wq", ":wq<CR>", { desc = "Write file and quit" })

vim.keymap.set("n", "<leader>qq", ":q!<CR>", { desc = "Quit without saving" })

vim.keymap.set("n", "<leader>so", ":source %<CR>", { desc = "Source file" })

-- vim.keymap.set("n", "<leader>fe", ":Ex<CR>", { desc = "File explorer" })

vim.keymap.set("n", "<leader>h", ":nohlsearch<CR>", { desc = "No highlight search" })

vim.keymap.set("n", "<leader>nt", ":tabnew<CR>", { desc = "New tab" })

vim.keymap.set("n", "<leader>co", ":Telescope colorscheme<CR>", { desc = "Change colorscheme" })

vim.keymap.set("n", "<leader>pb", ":bd<CR>", { desc = "Previous buffer" })
