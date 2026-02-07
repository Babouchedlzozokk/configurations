-- Fichier: ~/.config/nvim/lua/plugins/ros2.lua

return {
  {
    "erickkramer/nvim-ros2",
    
    -- Le plugin doit se charger après les LSP et Treesitter
    dependencies = {
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    
    -- Se charge dès que vous ouvrez un fichier ROS 2 (par exemple un .xml ou un .launch)
    ft = { "xml", "yaml", "python", "cpp" }, 
    
    config = function()
      require("nvim-ros2").setup({
        -- Vous pouvez ajouter ici des options spécifiques si vous en avez besoin,
        -- mais la configuration par défaut est souvent suffisante.
      })

      -- Optionnel : Ajouter des raccourcis spécifiques à ROS 2
      -- Exemple: Afficher les nœuds actifs (cela dépend des commandes internes du plugin)
      vim.keymap.set("n", "<leader>rr", "<cmd>Ros2Nodes<CR>", { desc = "ROS2: Show nodes" })

    end,
  },
}