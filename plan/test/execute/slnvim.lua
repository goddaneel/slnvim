#!/usr/bin/env -S nvim -l



---- name
local _gs_prefix;
local _gs_exec_neovim;
local _ga_exec_neovim;



---- variable
--- prefix
_gs_prefix = os.getenv("_ES_prefix") or "/";


--- neovim
_ga_exec_neovim = {
    _gs_prefix .. "/usr/share/slnvim/backend/neovim/bin/nvim",
    "--clean", "-u",
    _gs_prefix .. "/usr/share/slnvim/custom/config/test/00_test.lua",
};


--- argument
vim.list_extend(_ga_exec_neovim, {...});



---- execute
--- join
_gs_exec_neovim = [["]] .. table.concat(_ga_exec_neovim, [[" "]]) .. [["]];


--- exec
os.execute(_gs_exec_neovim);
