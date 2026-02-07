-- Fichier: ~/.config/nvim/init.lua

vim.g.mapleader = ";"  -- Définit la barre d'espace comme touche <leader>
vim.g.maplocalleader = ";" -- Définit aussi le local leader pour plus de cohérence
-- Définition du chemin d'installation de Lazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Installe Lazy.nvim si non présent
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- ou 'main' pour la dernière version
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Charge Lazy.nvim
require("lazy").setup("plugins", {
  -- Vos options globales ici (facultatif)
})

-- Définition des options globales (Exemples)
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.tabstop = 8
vim.opt.shiftwidth = 8
vim.opt.termguicolors = true

local map = vim.keymap.set

-- === Redéfinition du Mouvement de Base (Mode Normal) ===
-- H, J, K, L sont les actions originales (Gauche, Bas, Haut, Droite)

-- 1. Gauche (h) devient J
map("n", "j", "h", { noremap = true, silent = true, desc = "Move Left" })

-- 2. Bas (j) devient K
map("n", "k", "j", { noremap = true, silent = true, desc = "Move Down" })

-- 3. Haut (k) devient L
map("n", "l", "k", { noremap = true, silent = true, desc = "Move Up" })

-- 4. Droite (l) devient M
-- ATTENTION : Ceci écrase la fonction de marquage 'm'
map("n", "m", "l", { noremap = true, silent = true, desc = "Move Right" })

-- === Redéfinition en Mode Visuel (V, v, <C-v>) ===
-- Il est crucial de le faire aussi pour le mode visuel pour que la sélection fonctionne.
map("v", "j", "h", { noremap = true, silent = true })
map("v", "k", "j", { noremap = true, silent = true })
map("v", "l", "k", { noremap = true, silent = true })
map("v", "m", "l", { noremap = true, silent = true })
