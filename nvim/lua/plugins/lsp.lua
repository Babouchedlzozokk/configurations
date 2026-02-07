-- Fichier: ~/.config/nvim/lua/plugins/lsp.lua (CORRIGÉ)

return {
  -- 1. Configuration de Mason (Gestionnaire d'outils)
  { "williamboman/mason.nvim", config = true },

  -- 2. Configuration de nvim-lspconfig (Le client Nvim)
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason-lspconfig.nvim", -- Assure que le pont est chargé
      "hrsh7th/cmp-nvim-lsp",              -- Assure que les capacités sont disponibles
    },
    
    config = function()
      -- Définition des fonctions de base (on_attach et capabilities)
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      
      local on_attach = function(client, bufnr)
        local map = vim.keymap.set
        local opts = { buffer = bufnr }
        
        -- Raccourcis LSP (inchangés)
        map("n", "gd", vim.lsp.buf.definition, opts)
        map("n", "K", vim.lsp.buf.hover, opts)
        map("n", "<leader>rn", vim.lsp.buf.rename, opts)
        map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        map("n", "<leader>D", vim.lsp.buf.type_definition, opts)

        if client.name == "rust_analyzer" then
            map("n", "<leader>ra", function()
                vim.cmd.RustLsp('status')
            end, opts)
        end
      end
      
      -- 3. Configuration des serveurs (via le pont mason-lspconfig)
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "clangd", "rust_analyzer", "pylsp" },

        -- C'EST ICI que nous définissons les gestionnaires (handlers)
        handlers = {
          function(server_name)
            require("lspconfig")[server_name].setup({
              capabilities = capabilities,
              on_attach = on_attach,
              settings = {
                rust_analyzer = { procMacro = { enable = true } } -- Exemple spécifique
              }
            })
          end,
        },
      })
    end,
  },
}