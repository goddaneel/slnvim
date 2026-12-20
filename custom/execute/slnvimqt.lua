#!/usr/bin/luajit


-- name
local _la_exec_nvimqt = {}


-- variable
_la_exec_nvimqt = {
        "/usr/bin/nvim-qt",
        "--nvim",
        "/usr/share/slnvim/backend/neovim/bin/nvim",
        table.concat({...}, " "),
        "--",
        "--clean",
        "-u",
        "/usr/share/slnvim/custom/config/config.lua",
}


-- execute
os.execute(table.concat(_la_exec_nvimqt, " "))
