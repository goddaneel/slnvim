---- vim.keymap
--- mode
vim.keymap.set(
    'n',
    ',d',
    ':digraphs<CR><ESC>'
);


--- edit clipboard
vim.keymap.set(
    {
        'n',
        'v',
    },
    ',yy',
    '\'+yy<ESC>'
);

vim.keymap.set(
    {
        'n',
        'v',
    },
    ',p',
    '\'+p<ESC>'
);

vim.keymap.set(
    {
        'n',
        'v',
    },
    ',P',
    '\'+P<ESC>'
);


--- normal clipboard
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


--- search
vim.keymap.set(
    'n',
    ',nh',
    ':nohlsearch<CR><ESC>'
);
