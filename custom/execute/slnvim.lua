#!/usr/share/slnvim/depend/neovim/bin/nvim -l




----- name
---- table
local _ga_path = {};
local _gt_exec = {};




----- variable
---- _ga_path
--- rootdir
_ga_path.rootdir = vim.uv.fs_realpath(
    vim.fs.joinpath(vim.fs.dirname(arg[0]), '..', '..')
);


--- slnvim
_ga_path.slnvim = vim.fs.joinpath(
    _ga_path.rootdir, 'usr', 'share', 'slnvim'
);



---- _gt_exec
--- neovim
_gt_exec.neovim = {
    vim.fs.joinpath(_ga_path.slnvim, 'depend', 'neovim', 'bin', 'nvim'),
    '--clean', '-u',
    vim.fs.joinpath(_ga_path.slnvim, 'main', 'initial', 'slnvim.lua'),
};


--- argument
vim.list_extend(_gt_exec.neovim, arg);


--- execute
_gt_exec.execute = [["]] .. table.concat(_gt_exec.neovim, [[" "]]) .. [["]];




----- execute
---- execute
os.execute(_gt_exec.execute);
