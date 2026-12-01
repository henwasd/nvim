return {
  -- Desativa virtual_text padrão para evitar duplicação com tiny-inline-diagnostic
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        virtual_text = false,
      },
    },
  },

  -- Diagnósticos inline limpos (substitui Error Lens)
  {
    "rachartier/tiny-inline-diagnostic.nvim",
    event = "LspAttach",
    priority = 1000,
    opts = {
      transparent_bg = true,
      options = {
        throttle = 100,
      },
    },
  },
}
