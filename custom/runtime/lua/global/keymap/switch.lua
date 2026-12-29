----- vim.keymap
---- tab go
vim.keymap.set(
    'n',
    {
        '<A-b>',
        '<A-,>',
    },
    function ()
        vim.cmd.tabprevious();
    end
);


vim.keymap.set(
    'n',
    {
        '<A-f>',
        '<A-.>',
    },
    function ()
        vim.cmd.tabnext();
    end
);



---- window go
vim.keymap.set(
    'n',
    {
        '<A-h>',
        '<A-Left>',
    },
    '<C-w>' .. '<C-h>'
);


vim.keymap.set(
    'n',
    {
        '<A-j>',
        '<A-Down>',
    },
    '<C-w>' .. '<C-j>'
);


vim.keymap.set(
    'n',
    {
        '<A-k>',
        '<A-Up>',
    },
    '<C-w>' .. '<C-k>'
);


vim.keymap.set(
    'n',
    {
        '<A-l>',
        '<A-Right>',
    },
    '<C-w>' .. '<C-l>'
);
