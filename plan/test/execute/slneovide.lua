#!/usr/bin/env -S nvim -l



---- name
local _gs_prefix;
local _gs_exec_neovide;
local _ga_exec_neovide;
local _ga_exec_neovim;



---- variable
--- prefix
_gs_prefix = os.getenv("_ES_prefix") or "/";


--- neovide
_ga_exec_neovide = {
    _gs_prefix .. "/usr/share/slnvim/frontend/neovide/bin/neovide",
    "--neovim-bin",
    _gs_prefix .. "/usr/share/slnvim/backend/neovim/bin/nvim",
}


--- neovim
_ga_exec_neovim = {
    "--",
    "--clean", "-u",
    _gs_prefix .. "/usr/share/slnvim/custom/config/test/00_test.lua",
};


--- argument
vim.list_extend(_ga_exec_neovide, {...});
vim.list_extend(_ga_exec_neovide, _ga_exec_neovim);



---- execute
--- join
_gs_exec_neovide = [["]] .. table.concat(_ga_exec_neovide, [[" "]]) .. [["]];


--- execute
os.execute(_gs_exec_neovide);
