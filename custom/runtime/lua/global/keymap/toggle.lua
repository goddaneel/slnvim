---- vim.keymap
--- mode
vim.keymap.set(
    'n',
    '<LEADER>dg',
    table.concat(
        {
            ':set<SPACE>digraph!<CR><ESC>',
            ':set<SPACE>digraph?<CR><ESC>',
        }
    )
);


--- edit
vim.keymap.set(
    'n',
    '<LEADER>ai',
    table.concat(
        {
            ':set<SPACE>autoindent!<CR><ESC>',
            ':set<SPACE>autoindent?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>si',
    table.concat(
        {
            ':set<SPACE>smartindent!<CR><ESC>',
            ':set<SPACE>smartindent?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>p<LEADER>',
    table.concat(
        {
            ':set<SPACE>paste!<CR><ESC>',
            ':set<SPACE>paste?<CR><ESC>',
        }
    )
);


--- style
vim.keymap.set(
    'n',
    '<LEADER>nu',
    table.concat(
        {
            ':set<SPACE>number!<CR><ESC>',
            ':set<SPACE>number?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>rnu',
    table.concat(
        {
            ':set<SPACE>relativenumber!<CR><ESC>',
            ':set<SPACE>relativenumber?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>l<LEADER>',
    table.concat(
        {
            ':set<SPACE>list!<CR><ESC>',
            ':set<SPACE>list?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>cul',
    table.concat(
        {
            ':set<SPACE>cursorline!<CR><ESC>',
            ':set<SPACE>cursorline?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>w<LEADER>',
    table.concat(
        {
            ':set<SPACE>wrap!<CR><ESC>',
            ':set<SPACE>wrap?<CR><ESC>',
        }
    )
);


--- search
vim.keymap.set(
    'n',
    '<LEADER>hls',
    table.concat(
        {
            ':set<SPACE>hlsearch!<CR><ESC>',
            ':set<SPACE>hlsearch?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>is',
    table.concat(
        {
            ':set<SPACE>incsearch!<CR><ESC>',
            ':set<SPACE>incsearch?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<LEADER>ic',
    table.concat(
        {
            ':set<SPACE>ignorecase!<CR><ESC>',
            ':set<SPACE>ignorecase?<CR><ESC>',
        }
    )
);
