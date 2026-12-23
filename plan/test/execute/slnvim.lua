#!/usr/bin/luajit


--- path
-- prefix
local _gs_prefix = os.getenv("_ES_prefix");


--- variable
-- neovim
local _la_exec_neovim = {
    _gs_prefix .. "/usr/share/slnvim/backend/neovim/bin/nvim",
    "--clean",
    "-u",
    _gs_prefix .. "/usr/share/slnvim/custom/config/test/00_test.lua",
};


--- join
-- argument
for _,_ls_v1 in ipairs({...}) do
    _la_exec_neovim[#_la_exec_neovim + 1] = _ls_v1;
end

-- execute
local _ls_exec_neovim = [["]] .. table.concat(_la_exec_neovim, [[" "]]) .. [["]];


--- execute
os.execute(_ls_exec_neovim);
