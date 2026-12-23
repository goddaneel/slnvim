---- path
--- prefix
local _gs_prefix = os.getenv("_ES_prefix");


--- package.path
local _ga_package_path = {
    _gs_prefix .. "/usr/share/slnvim/custom/config/global/?.lua",
    _gs_prefix .. "/usr/share/slnvim/custom/config/client/?.lua",
    _gs_prefix .. "/usr/share/slnvim/custom/config/ftplugin/?.lua",
    package.path,
};

package.path = table.concat(_ga_package_path, ";");


--- vim.o.runtimepat
local _ga_vim_runtimepath = {
    _gs_prefix .. "/usr/share/slnvim/custom/config",
    vim.o.runtimepath,
};

vim.o.runtimepath = table.concat(_ga_vim_runtimepath, ",");



---- require
--- global
require("00_global")


--- client
require("00_neovide")
