---- vim.keymap
--- mode
vim.keymap.set(
    "n",
    table.concat(
        {
            '<LEADER>m',
            '<LEADER>a',
        }
    ),
    table.concat(
        {
            ':set<SPACE>mouse=a<CR><ESC>',
            ':set<SPACE>mouse?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    "n",
    table.concat(
        {
            '<LEADER>m',
            '<LEADER>n',
        }
    ),
    table.concat(
        {
            ':set<SPACE>mouse=<SPACE><CR><ESC>',
            ':set<SPACE>mouse?<CR><ESC>',
        }
    )
);


--- edit clipboard
vim.keymap.set(
    "n",
    table.concat(
        {
            '<LEADER>cb',
            '<LEADER>p',
        }
    ),
    table.concat(
        {
            ':set<SPACE>clipboard=unnamedplus<CR><ESC>',
            ':set<SPACE>clipboard?<CR><ESC>',
        }
    )
);

vim.keymap.set(
    "n",
    table.concat(
        {
            '<LEADER>cb',
            '<LEADER>u',
        }
    ),
    table.concat(
        {
            ':set<SPACE>clipboard=<SPACE><CR><ESC>',
            ':set<SPACE>clipboard?<CR><ESC>',
        }
    )
);
