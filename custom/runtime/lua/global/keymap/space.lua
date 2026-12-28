---- vim.keymap
--- terminal
vim.keymap.set(
    't',
    {
        '<ESC>',
        '<A-n>',
    },
    '<C-\\><C-n>'
);


--- tab go
vim.keymap.set(
    'n',
    {
        '<A-f>',
        '<A-,>',
    },
    '<Cmd>tabprevious<CR><ESC>'
);

vim.keymap.set(
    'n',
    {
        '<A-b>',
        '<A-.>',
    },
    '<Cmd>tabnext<CR><ESC>'
);


--- tab new
vim.keymap.set(
    'n',
    '<SPACE><SPACE><SPACE>',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
    end
);

vim.keymap.set(
    'n',
    '<SPACE><SPACE>d',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
        vim.cmd.edit(vim.fn.getcwd());
    end
);

vim.keymap.set(
    'n',
    '<SPACE><SPACE>t',
    function()
        vim.cmd.tcd(vim.fn.getcwd());
        vim.cmd.tabnew();
        vim.cmd.terminal();
    end
);


--- window go
vim.keymap.set(
    'n',
    {
        '<A-h>',
        '<A-Left>',
    },
    '<C-w><C-h>'
);

vim.keymap.set(
    'n',
    {
        '<A-j>',
        '<A-Down>',
    },
    '<C-w><C-j>'
);

vim.keymap.set(
    'n',
    {
        '<A-k>',
        '<A-Up>',
    },
    '<C-w><C-k>'
);

vim.keymap.set(
    'n',
    {
        '<A-l>',
        '<A-Right>',
    },
    '<C-w><C-l>'
);


--- window new
vim.keymap.set(
    'n',
    '<SPACE>s<SPACE>',
    '<Cmd>split<CR><ESC>'
);

vim.keymap.set(
    'n',
    '<SPACE>v<SPACE>',
    '<Cmd>vsplit<CR><ESC>'
);

vim.keymap.set(
    'n',
    '<SPACE>sd',
    function ()
        vim.cmd.split();
        vim.cmd.edit(vim.fn.getcwd());
    end
);

vim.keymap.set(
    'n',
    '<SPACE>vd',
    function ()
        vim.cmd.vsplit();
        vim.cmd.edit(vim.fn.getcwd());
    end
);

vim.keymap.set(
    'n',
    '<SPACE>st',
    function ()
        vim.cmd.split();
        vim.cmd.terminal();
    end
);

vim.keymap.set(
    'n',
    '<SPACE>vt',
    function ()
        vim.cmd.vsplit();
        vim.cmd.terminal();
    end
);
