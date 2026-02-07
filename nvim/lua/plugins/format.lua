-- Fichier: ~/.config/nvim/lua/plugins/format.lua

return {
  "stevearc/conform.nvim",
  lazy = false, -- Doit être chargé rapidement
  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ async = true, lsp_fallback = true })
      end,
      mode = "",
      desc = "Format buffer",
    },
  },
  config = function()
    local conform = require("conform")

    conform.setup({
      formatters_by_ft = {
        -- Utilise clang-format pour C/C++
        c = { "clangformat" },
        cpp = { "clangformat" },
        -- Utilise rustfmt pour Rust
        rust = { "rustfmt" },
        -- Assurez-vous d'avoir installé ces outils (ex: `mason` les installe)
        lua = { "stylua" },
        python = { "black" },
      },
      -- Formatage automatique à la sauvegarde
      format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
      },
    })
  end,
}