----- name
---- table
local _ga_path = {};



----- variable
---- _ga_path
--- initdir
_ga_path.initdir = vim.fs.dirname(
    debug.getinfo(1, 'S').source:gsub('^@', '')
);

--- rootdir
_ga_path.rootdir = vim.uv.fs_realpath(
    vim.fs.joinpath(_ga_path.initdir, '..', '..', '..', '..', '..')
);

--- slnvim
_ga_path.slnvim = vim.fs.joinpath(
    _ga_path.rootdir, 'usr', 'share', 'slnvim'
);

--- runtime
_ga_path.runtime = vim.fs.joinpath(
    _ga_path.slnvim, 'main', 'runtime'
);


---- vim.o.runtimepat
vim.o.runtimepath = table.concat(
    {
        _ga_path.runtime, vim.o.runtimepath
    },
    [[,]]
);



----- require
---- global
require('global');




----- vim.o
---- edit clipboard
vim.o.clipboard = nil;
