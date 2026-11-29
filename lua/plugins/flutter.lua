return {
  -- Suporte completo a Flutter/Dart carregado apenas em arquivos .dart
  {
    "akinsho/flutter-tools.nvim",
    ft = "dart",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {},
    keys = {
      { "<leader>Fr", "<cmd>FlutterRun<cr>", ft = "dart", desc = "Flutter Run" },
      { "<leader>FR", "<cmd>FlutterRestart<cr>", ft = "dart", desc = "Flutter Hot Restart" },
      { "<leader>Fq", "<cmd>FlutterQuit<cr>", ft = "dart", desc = "Flutter Quit" },
      { "<leader>Fd", "<cmd>FlutterDevices<cr>", ft = "dart", desc = "Flutter Devices" },
      { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", ft = "dart", desc = "Flutter Outline" },
    },
  },
}
