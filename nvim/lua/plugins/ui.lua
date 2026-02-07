-- Fichier: ~/.config/nvim/lua/plugins/ui.lua

return {
  -- ... (Autres plugins UI)
  
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- Charge le premier
    config = function()
      vim.cmd.colorscheme "catppuccin"
      -- Assurez-vous que cela est activé dans votre init.lua ou ailleurs
      vim.opt.termguicolors = true 
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- Nécessaire pour les icônes dans la barre
    config = function()
      require("lualine").setup({
        options = {
          theme = "catppuccin", 
          -- Ajout de séparateurs modernes
          section_separators = { left = "", right = "" },
          component_separators = { left = "", right = "" },
          -- Rendre la barre d'état plus compacte
          globalstatus = true, 
        },
        sections = {
          -- Configuration des sections pour montrer le nom du fichier, le LSP, etc.
          lualine_a = {'mode'},
          lualine_b = {'branch', 'diff', 'diagnostics'}, -- Diagnostiques LSP
          lualine_c = {'filename'},
          lualine_x = {'encoding', 'filetype'},
          lualine_y = {'progress'},
          lualine_z = {'location'},
        }
      })
    end,
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-dap-ui" -- Noice peut améliorer l'affichage des messages DAP
    },
    config = function()
      require("noice").setup({
        cmdline = {
          view = "cmdline_popup", -- Affiche les commandes dans un popup
        },
        messages = {
          -- Les messages du LSP sont affichés clairement
          view = "mini",
        },
        popupmenu = {
          enabled = false, -- Laissez nvim-cmp gérer la complétion
        },
        presets = {
          bottom_search = true,  -- Afficher la recherche en bas
          command_palette = true, -- Utiliser la palette pour les commandes
        },
      })
    end,
  },
  -- Icônes pour les fichiers (NÉCESSITE une NERD FONT !)
  "nvim-tree/nvim-web-devicons",
  
  -- ...
}