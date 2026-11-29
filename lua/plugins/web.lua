return {
  -- Ferramentas Web e Biome garantidas via Mason
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "biome",
        "html-lsp",
        "css-lsp",
        "emmet-language-server",
      })
    end,
  },

  -- Highlight de cores HEX, RGB, HSL e classes Tailwind (substitui color-highlight)
  {
    "brenoprata10/nvim-highlight-colors",
    event = "BufReadPost",
    opts = {
      enable_tailwind = true,
    },
  },

  -- Versões e updates inline no package.json (substitui package-json-upgrade)
  {
    "vuki656/package-info.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
    event = "BufRead package.json",
    opts = {},
  },
}
