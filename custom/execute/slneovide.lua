#!/usr/share/slnvim/backend/neovim/bin/nvim -l



---- name
--- table
local _ga_path = {};
local _gt_exec = {};



---- variable
--- _ga_path
-- initdir
_ga_path.initdir = vim.fs.dirname(
    debug.getinfo(1, 'S').source:gsub('^@', '')
);

-- rootdir
_ga_path.rootdir = vim.uv.fs_realpath(
    vim.fs.joinpath(_ga_path.initdir, '..', '..')
);

-- slnvim
_ga_path.slnvim = vim.fs.joinpath(
    _ga_path.rootdir, 'usr', 'share', 'slnvim'
);


--- _gt_exec
-- neovide
_gt_exec.neovide = {
    vim.fs.joinpath(_ga_path.slnvim, 'frontend', 'neovide', 'bin', 'neovide'),
    '--neovim-bin',
    vim.fs.joinpath(_ga_path.slnvim, 'backend', 'neovim', 'bin', 'nvim'),
};

-- neovim
_gt_exec.neovim = {
    '--', '--clean', '-u',
    vim.fs.joinpath(_ga_path.slnvim, 'custom', 'initial', 'slneovide.lua'),
};

-- argument
vim.list_extend(_gt_exec.neovide, arg);
vim.list_extend(_gt_exec.neovide, _gt_exec.neovim);

-- execute
_gt_exec.execute = [["]] .. table.concat(_gt_exec.neovide, [[" "]]) .. [["]];



---- execute
--- execute
os.execute(_gt_exec.execute);
