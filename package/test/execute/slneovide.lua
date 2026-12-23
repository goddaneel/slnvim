#!/usr/bin/luajit


--- path
-- prefix
local _gs_prefix = os.getenv("_ES_prefix");


--- variable
-- neovide
local _la_exec_neovide = {
    _gs_prefix .. "/usr/share/slnvim/frontend/neovide/bin/neovide",
    "--neovim-bin",
    _gs_prefix .. "/usr/share/slnvim/backend/neovim/bin/nvim",
}

-- neovim
local _la_exec_neovim = {
    "--",
    "--clean",
    "-u",
    _gs_prefix .. "/usr/share/slnvim/custom/config/test/00_test.lua",
};


--- join
-- argument
for _,_ls_v1 in ipairs({...}) do
    _la_exec_neovide[#_la_exec_neovide + 1] = _ls_v1;
end

-- neovim
for _,_ls_v1 in ipairs(_la_exec_neovim) do
    _la_exec_neovide[#_la_exec_neovide + 1] = _ls_v1;
end

-- execute
local _ls_exec_neovide = [["]] .. table.concat(_la_exec_neovide, [[" "]]) .. [["]];


--- execute
os.execute(_ls_exec_neovide);
