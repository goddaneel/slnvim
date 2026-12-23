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
require("01_option");
require("01_variable");
require("01_keymap");
require("02_highlight");
require("02_filetype");
require("03_toggle");
require("03_config");
require("03_hotkey");
require("03_space");
require("03_abbrev");
require("04_neovide");
