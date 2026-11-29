return {
  -- Desativa animações e smooth scroll para máxima responsividade
  {
    "folke/snacks.nvim",
    opts = {
      animate = { enabled = false },
      scroll = { enabled = false },
    },
  },

  -- Git Blame inline na linha atual (equivalente ao git.blame.editorDecoration)
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true,
      current_line_blame_opts = {
        delay = 300,
      },
    },
  },
}
