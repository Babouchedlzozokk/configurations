-- Fichier: ~/.config/nvim/lua/plugins/treesitter.lua (Version Complète)

return {
  "nvim-treesitter/nvim-treesitter",
  -- Le tag garantit que vous utilisez une version stable
  tag = "v0.9.2", 
  
  -- L'événement 'Lazy' est souvent suffisant pour ce type de plugin
  event = "VeryLazy", 
  
  -- La commande de construction est ESSENTIELLE car Treesitter compile des parsers C
  
  config = function()
    -- Le require DOIT être à l'intérieur de la fonction config
    require("nvim-treesitter.configs").setup({
      -- Langages à installer (AJOUTER Rust et C/C++)
      ensure_installed = { "lua", "javascript", "typescript", "html", "css", "json", "c", "cpp", "rust" },
      sync_install = false, 
      auto_install = true, -- Tente d'installer les parsers manquants

      highlight = {
        enable = true, 
        disable = { "help" },
      },
      matchup = {
          enable = true, -- Surligne les correspondances de crochets, if/else, etc.
      },
    })
  end,
}