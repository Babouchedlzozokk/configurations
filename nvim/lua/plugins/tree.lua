-- Fichier: ~/.config/nvim/lua/plugins/tree.lua

return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- Nécessaire pour les icônes de fichiers
  config = function()
    require("nvim-tree").setup({
      sort_by = "case_sensitive",
      view = {
        width = 60,
      },
      renderer = {
        group_empty = true,
      },
      filters = {
        dotfiles = false, -- Afficher les fichiers cachés (commençant par .)
      },
    })
    -- Raccourci pour ouvrir/fermer le Tree
    vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { desc = "Toggle NvimTree" })
  end,
}