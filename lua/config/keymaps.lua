-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Ponte suave: alternar buffers com Alt+1..9 e Alt+0 (último buffer)
for i = 1, 9 do
  map("n", "<A-" .. i .. ">", "<cmd>BufferLineGoToBuffer " .. i .. "<cr>", { desc = "Ir para buffer " .. i })
end
map("n", "<A-0>", "<cmd>BufferLineGoToBuffer -1<cr>", { desc = "Ir para último buffer" })

-- Ponte suave: Quick Open (Ctrl+P / Ctrl+E)
map("n", "<C-p>", function()
  LazyVim.pick("files")()
end, { desc = "Buscar arquivos (Quick Open)" })
map("n", "<C-e>", function()
  LazyVim.pick("files")()
end, { desc = "Buscar arquivos (Quick Open)" })

-- Ponte suave: Formatar documento (Shift+Alt+F)
map({ "n", "v" }, "<M-S-f>", function()
  LazyVim.format({ force = true })
end, { desc = "Formatar documento" })

-- Ponte suave: Organizar imports com Biome / fallback LSP (Shift+Alt+O)
map("n", "<M-S-o>", function()
  vim.lsp.buf.code_action({
    apply = true,
    context = {
      only = { "source.organizeImports.biome", "source.organizeImports" },
      diagnostics = {},
    },
  })
end, { desc = "Organizar imports (Biome/LSP)" })

-- Clipboard do sistema explícito (evita travamentos do win32yank.exe em cada d/x/c/y)
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Copiar para clipboard do sistema" })
map("n", "<leader>Y", '"+Y', { desc = "Copiar linha para clipboard do sistema" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Colar do clipboard do sistema" })
map({ "n", "v" }, "<leader>P", '"+P', { desc = "Colar antes do cursor (clipboard do sistema)" })
