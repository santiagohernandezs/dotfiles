local km = vim.keymap.set

km("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })
--
km("n", "<leader>sv", "<C-w>v", { desc = "Split Window Vertically" })
km("n", "<leader>sh", "<C-w>s", { desc = "Split Window Horizontally" })
km("n", "<leader>se", "<C-w>", { desc = "Make Splits Equal size" })
km("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

km("n", "<leader>ee", ":Oil<CR>")


-- Modo Normal
vim.keymap.set('n', '<A-j>', ':m .+1<CR>==', { desc = 'Mover línea abajo' })
vim.keymap.set('n', '<A-k>', ':m .-2<CR>==', { desc = 'Mover línea arriba' })

-- Modo Visual (Mueve bloques de texto seleccionados)
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Mover selección abajo' })
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Mover selección arriba' })

km(
  "n",
  "<leader>ih",
  ":lua vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())<CR>",
  { desc = "Toggle Inlay Hint" }
)
km(
  "n",
  "<leader>cl",
  ":lua vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())<CR>",
  { desc = "Toggle Codelens" }
)


km({ "n", "i" }, "<C-s>", ":w<cr>", { desc = "Save changes" })

km("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
km("n", "<C-j>", "<C-w>j", { desc = "Move to down split" })
km("n", "<C-k>", "<C-w>k", { desc = "Move to up split" })
km("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })

km("n", "<leader>ff", ":FzfLua files<cr>", { desc = "Toggle File Explorer" })
km("n", "<leader>fh", ":FzfLua history<cr>", { desc = "Toggle File History" })
km("n", "<leader>fg", ":FzfLua live_grep<cr>", { desc = "Toggle File Explorer With Grep" })
--
km("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })
km("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
km("n", "gr", ":FzfLua lsp_references<cr>", { desc = "Go to References" })
km("n", "gD", ":FzfLua lsp_declarations<cr>", { desc = "Go to Declarations" })
km("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation" })
km("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename Symbol" })
--
km("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous Diagnostic" })
km("n", "]d", vim.diagnostic.goto_next, { desc = "Next Diagnostic" })
km("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
km("n", "<leader>q", vim.diagnostic.setqflist, { desc = "Diagnostic Quickfix" })
--
km({ "n", "v", "i" }, "<Up>", "<Nop>", { desc = "Disable arrow keys" })
km({ "n", "v", "i" }, "<Down>", "<Nop>", { desc = "Disable arrow keys" })
km({ "n", "v", "i" }, "<Left>", "<Nop>", { desc = "Disable arrow keys" })
km({ "n", "v", "i" }, "<Right>", "<Nop>", { desc = "Disable arrow keys" })
--
