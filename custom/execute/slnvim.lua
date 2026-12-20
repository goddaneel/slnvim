#!/usr/bin/luajit


-- name
local _la_exec_neovim = {}


-- variable
_la_exec_neovim = {
        "/usr/share/slnvim/backend/neovim/bin/nvim",
        "--clean",
        "-u",
        "/usr/share/slnvim/custom/config/config.lua",
        table.concat({...}, " "),
}


-- execute
os.execute(table.concat(_la_exec_neovim, " "))
