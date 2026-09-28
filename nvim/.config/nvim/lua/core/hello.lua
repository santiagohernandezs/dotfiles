local M = {}

-- 1. Una función simple en Lua
function M.say_hello()
  -- Usamos vim.notify para mostrar un mensaje flotante elegante en Neovim
  vim.notify("👋 ¡Hola Mundo desde tu propio código Lua!", vim.log.levels.INFO, {
    title = "Mi Primer Plugin",
  })
end

-- 2. Creamos un comando personalizado de Neovim (:HelloWorld)
vim.api.nvim_create_user_command("HelloWorld", function()
  M.say_hello()
end, {})

-- 3. Creamos un atajo de teclado (<leader>hw)
vim.keymap.set("n", "<leader>hw", ":HelloWorld<CR>", {
  desc = "Ejecutar Hello World",
  silent = true,
})

return M
