-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local function save_if_modified(buf)
  if
    vim.api.nvim_buf_is_valid(buf)
    and vim.bo[buf].modified
    and vim.bo[buf].buftype == ""
    and vim.bo[buf].modifiable
    and not vim.bo[buf].readonly
    and vim.api.nvim_buf_get_name(buf) ~= ""
  then
    vim.api.nvim_buf_call(buf, function()
      vim.cmd("noautocmd silent! update")
    end)
  end
end

-- Auto-save não-bloqueante ao perder foco ou trocar de buffer (ignora janelas flutuantes)
local autosave_group = vim.api.nvim_create_augroup("user_autosave", { clear = true })
vim.api.nvim_create_autocmd("FocusLost", {
  group = autosave_group,
  callback = function(event)
    save_if_modified(event.buf)
  end,
})

vim.api.nvim_create_autocmd("BufLeave", {
  group = autosave_group,
  callback = function(event)
    local buf = event.buf
    vim.schedule(function()
      -- Não salva ao abrir popups/floats (picker, which-key, hover LSP, etc.)
      if vim.api.nvim_win_get_config(0).relative ~= "" then
        return
      end
      save_if_modified(buf)
    end)
  end,
})
