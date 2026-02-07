-- Fichier: ~/.config/nvim/lua/plugins/lint.lua

return {
  "mfussenegger/nvim-lint",
  lazy = true,
  event = "BufWritePost", -- Lance après la sauvegarde
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
        -- Ces linters doivent être installés (via `mason` ou manuellement)
        c = { "cpplint" }, -- Exemple pour C/C++
        cpp = { "cpplint" },
        rust = { "clippy" }, -- Linter de référence pour Rust
    }

    -- Configuration de l'auto-linting à la sauvegarde
    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
      callback = function()
        require("lint").try_lint()
      end,
    })
  end,
}