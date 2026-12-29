----- vim.keymap
---- mode
vim.keymap.set(
    'n',
    ',dg',
    function ()
        vim.cmd.digraphs();
    end
);



---- edit clipboard
vim.keymap.set(
    {
        'n',
        'v',
    },
    ',yy',
    [["+yy]]
);


vim.keymap.set(
    {
        'n',
        'v',
    },
    ',p',
    function ()
        vim.api.nvim_paste(vim.fn.getreg('+'), true, -1);
    end
);


vim.keymap.set(
    {
        'n',
        'v',
    },
    ',P',
    [["+P]]
);



---- search
vim.keymap.set(
    'n',
    ',nh',
    function ()
        vim.cmd.nohlsearch();
    end
);
