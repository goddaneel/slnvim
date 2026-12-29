----- vim.keymap
---- window current
vim.keymap.set(
    'n',
    '<Space>cd',
    function ()
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space>ct',
    function ()
        vim.cmd.terminal();
    end
);



---- window horizontal 
vim.keymap.set(
    'n',
    '<Space>sd',
    function ()
        vim.cmd.split();
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space>st',
    function ()
        vim.cmd.split();
        vim.cmd.terminal();
    end
);



---- window vertical
vim.keymap.set(
    'n',
    '<Space>vd',
    function ()
        vim.cmd.vsplit();
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space>vt',
    function ()
        vim.cmd.vsplit();
        vim.cmd.terminal();
    end
);
