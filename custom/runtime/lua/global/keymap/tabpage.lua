----- vim.keymap
---- tab new
vim.keymap.set(
    'n',
    '<Tab><Tab>',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
    end
);


vim.keymap.set(
    'n',
    '<Tab>d',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
        vim.cmd.edit(vim.fn.getcwd());
    end
);


vim.keymap.set(
    'n',
    '<Tab>t',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
        vim.cmd.terminal();
    end
);
