#!/usr/bin/luajit


--- variable
-- nimqt
local _la_exec_nvimqt = {
    "/usr/bin/nvim-qt",
    "--nvim",
    "/usr/share/slnvim/backend/neovim/bin/nvim",
};

-- neovim
local _la_exec_neovim = {
    "--",
    "--clean",
    "-u",
    "/usr/share/slnvim/custom/config/config.lua",
};


--- join
-- argument
for _,_ls_v1 in ipairs({...}) do
    _la_exec_nvimqt[#_la_exec_nvimqt + 1] = _ls_v1;
end

-- neovim
for _,_ls_v1 in ipairs(_la_exec_neovim) do
    _la_exec_nvimqt[#_la_exec_nvimqt + 1] = _ls_v1;
end

-- execute
local _ls_exec_nvimqt = [["]] .. table.concat(_la_exec_nvimqt, [[" "]]) .. [["]];


--- execute
os.execute(_ls_exec_nvimqt);
