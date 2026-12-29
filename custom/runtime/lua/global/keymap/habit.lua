----- vim.keymap
---- terminal
vim.keymap.set(
    't',
    {
        '<Esc>',
        '<A-n>',
    },
    '<C-\\>' .. '<C-n>'
);



---- normal clipboard
vim.keymap.set(
    {
        'c',
        'i',
        't',
    },
    '<C-S-v>',
    function ()
        vim.api.nvim_paste(vim.fn.getreg('+'), true, -1);
    end
);



---- dir.lua
vim.keymap.set(
    'n',
    '-',
    '<Plug>(nvim-dir-up)'
);
