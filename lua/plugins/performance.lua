return {
  -- Desativa animações, smooth scroll, statuscolumn Lua e hooks pesados de CursorMoved
  {
    "folke/snacks.nvim",
    opts = {
      animate = { enabled = false },
      scroll = { enabled = false },
      statuscolumn = { enabled = false },
      words = { enabled = false },
      scope = { enabled = false },
      indent = {
        animate = { enabled = false },
        scope = { enabled = false },
      },
      terminal = {
        shell = vim.fn.has("win32") == 1 and vim.fn.exepath("pwsh") ~= "" and "pwsh" or nil,
      },
    },
  },

  -- Git Blame inline na linha atual com delay e debounce maiores
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        delay = 1000,
      },
      update_debounce = 200,
    },
  },

  -- Reduz frequência de refresh da statusline durante movimentação rápida do cursor
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.refresh = vim.tbl_deep_extend("force", opts.options.refresh or {}, {
        refresh_time = 100,
      })
    end,
  },
}
