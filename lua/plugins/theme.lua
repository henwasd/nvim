local transparent_groups = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "FloatTitle",
  "SignColumn",
  "FoldColumn",
  "LineNr",
  "CursorLineNr",
  "EndOfBuffer",
  "WinSeparator",
  "VertSplit",
  "TabLineFill",
  "BufferLineFill",
  "BufferLineBackground",
  "TroubleNormal",
  "TroubleNormalNC",
  "SnacksNormal",
  "SnacksNormalNC",
  "SnacksPickerNormal",
  "SnacksPickerBorder",
  "SnacksDashboardNormal",
  "WhichKeyNormal",
  "LazyNormal",
  "MasonNormal",
}

local function apply_transparency()
  for _, group in ipairs(transparent_groups) do
    local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
    if ok then
      hl.bg = "NONE"
      hl.ctermbg = "NONE"
      pcall(vim.api.nvim_set_hl, 0, group, hl)
    end
  end
end

return {
  -- Tema inicial retrobox com fundo transparente (tokyonight disponível via <Space>uC)
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "retrobox",
    },
    init = function()
      local group = vim.api.nvim_create_augroup("user_transparent_bg", { clear = true })
      vim.api.nvim_create_autocmd("ColorScheme", {
        group = group,
        pattern = "*",
        callback = function()
          apply_transparency()
          vim.schedule(apply_transparency)
        end,
      })
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "VeryLazy",
        callback = apply_transparency,
      })
    end,
  },

  -- Transparência nativa para os temas extras do LazyVim (<Space>uC)
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  {
    "catppuccin/nvim",
    opts = {
      transparent_background = true,
    },
  },
}
