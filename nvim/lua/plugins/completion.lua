-- Fichier: ~/.config/nvim/lua/plugins/completion.lua

return {
  {
    "hrsh7th/nvim-cmp", -- Le moteur de complétion
    dependencies = {
      "hrsh7th/cmp-nvim-lsp", -- Source pour le LSP
      "L3MON4D3/LuaSnip",     -- Moteur de snippets
      "saadparwaiz1/cmp_luasnip", -- Source pour les snippets
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirmer avec Entrée
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          -- Ajouter d'autres sources si nécessaire (buffer, path, etc.)
        }),
      })
    end,
  },
  -- Configuration des Snippets
  {
    "L3MON4D3/LuaSnip",
    config = function()
      require("luasnip").config.setup({})
    end,
  },
}