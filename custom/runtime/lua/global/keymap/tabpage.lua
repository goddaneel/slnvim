----- vim.keymap
---- tab new
vim.keymap.set(
    'n',
    '<Space><Space><Space>',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
    end
);


vim.keymap.set(
    'n',
    '<Space><Space>d',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Space><Space>t',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
        vim.cmd.terminal();
    end
);
