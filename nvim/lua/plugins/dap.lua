-- Fichier: ~/.config/nvim/lua/plugins/dap.lua (CORRIGÉ)

return {
  -- Client DAP principal
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",         -- Interface graphique (UI)
    "jay-babu/mason-nvim-dap.nvim",  -- Pont Mason
    "nvim-neotest/nvim-nio",         -- Dépendance de nvim-dap-ui (corrigé précédemment)
  },
  
  -- Configuration principale du client nvim-dap
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    -- 1. Configuration de l'interface graphique (DAP-UI)
    dapui.setup({
      icons = { expanded = "▾", collapsed = "▸", current_frame = "▸" },
      layouts = {
        {
          elements = {
            { id = "scopes", size = 0.35 }, -- Variables
            { id = "breakpoints", size = 0.25 },
            { id = "stacks", size = 0.2 },
            { id = "watches", size = 0.2 },
          },
          size = 40,
          position = "right",
        },
        {
          elements = {
            { id = "repl", size = 0.4 },
            { id = "console", size = 0.6 },
          },
          size = 10,
          position = "bottom",
        },
      },
    })

    -- 2. Événements pour ouvrir/fermer l'UI
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

    -- 3. Configuration des types de fichiers (configurations de lancement)
    -- Défini ici car il ne dépend pas directement des chemins d'installation
    local cpp_config = {
      name = "Launch C++ / Rust (codelldb)",
      type = "codelldb",
      request = "launch",
      program = function()
        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
      end,
      cwd = '${workspaceFolder}',
      stopOnEntry = false,
    }
    dap.configurations.c = { cpp_config }
    dap.configurations.cpp = { cpp_config }
    dap.configurations.rust = { cpp_config }

    -- 4. Raccourcis Clavier
    vim.keymap.set({ "n", "v" }, "<leader>B", function() dap.set_breakpoint() end, { desc = "DAP: Toggle Breakpoint" })
    vim.keymap.set("n", "<leader>dc", function() dap.continue() end, { desc = "DAP: Continue/Start" })
    vim.keymap.set("n", "<leader>dn", function() dap.step_over() end, { desc = "DAP: Step Over" })
    vim.keymap.set("n", "<leader>di", function() dap.step_into() end, { desc = "DAP: Step Into" })
    vim.keymap.set("n", "<leader>do", function() dap.step_out() end, { desc = "DAP: Step Out" })
    vim.keymap.set("n", "<leader>dt", function() dap.terminate() end, { desc = "DAP: Terminate" })
  end,
}