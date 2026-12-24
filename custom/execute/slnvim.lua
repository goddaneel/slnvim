#!/usr/share/slnvim/backend/neovim/bin/nvim -l


--- variable
-- neovim
local _ga_exec_neovim = {
    "/usr/share/slnvim/backend/neovim/bin/nvim",
    "--clean",
    "-u",
    "/usr/share/slnvim/custom/config/global/00_global.lua",
};


--- join
-- argument
for _,_ls_v1 in ipairs({...}) do
    _ga_exec_neovim[#_ga_exec_neovim + 1] = _ls_v1;
end

-- execute
local _ls_exec_neovim = [["]] .. table.concat(_ga_exec_neovim, [[" "]]) .. [["]];


--- execute
os.execute(_ls_exec_neovim);
