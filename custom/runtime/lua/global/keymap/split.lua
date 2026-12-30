----- vim.keymap
---- window current
vim.keymap.set(
    'n',
    '<Space>d<Space>',
    function ()
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space>t<Space>',
    function ()
        vim.cmd.terminal();
    end
);



---- window vertical
vim.keymap.set(
    'n',
    '<Space><Space>d',
    function ()
        vim.cmd.vsplit();
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space><Space>t',
    function ()
        vim.cmd.vsplit();
        vim.cmd.terminal();
    end
);



---- window horizontal 
vim.keymap.set(
    'n',
    '<Space>dd',
    function ()
        vim.cmd.split();
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space>tt',
    function ()
        vim.cmd.split();
        vim.cmd.terminal();
    end
);
