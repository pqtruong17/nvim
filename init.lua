vim.g.mapleader = " "
vim.opt.expandtab=true
vim.opt.tabstop=2
vim.opt.softtabstop=2
vim.opt.shiftwidth=2
vim.opt.relativenumber=true
vim.g.lazyvim_check_order = false

-- stdpath("config"): /home/[userID]/.config 
local config_path = vim.fn.stdpath("config")

-- evaluate each files .lua in the lua folder
for _, file in ipairs(vim.fn.readdir(config_path .. "/lua", [[v:val =~ '\.lua$']])) do
  require(file:gsub("%.lua",""))
end

require("config.lazy")
