---- vim.keymap
--- indent
vim.keymap.set(
    'n',
    ',gi',
    'gg=G<ESC>'
);

vim.keymap.set(
    'n',
    ',gg',
    'gg=G<ESC>'
);


--- tab space
vim.keymap.set(
    'n',
    ',ts',
    ':retab<CR><ESC>'
);

vim.keymap.set(
    'n',
    ',rt',
    ':retab<CR><ESC>'
);


--- empty line
vim.keymap.set(
    'n',
    ',j',
    'o<ESC>'
);

vim.keymap.set(
    'n',
    ',k',
    'O<ESC>'
);


--- merge line
vim.keymap.set(
    'n',
    ',sj',
    table.concat(
        {
            [[:s/\s\+$//ge<CR><ESC>]],
            [[j<ESC>]],
            [[:s/^\s\+//ge<CR><ESC>]],
            [[k<ESC>]],
            [[g<S-J><ESC>]],
        }
    )
);

vim.keymap.set(
    'n',
    ',sk',
    table.concat(
        {
            [[:s/^\s\+//ge<CR><ESC>]],
            [[k<ESC>]],
            [[:s/\s\+$//ge<CR><ESC>]],
            [[g<S-J><ESC>]],
        }
    )
);


--- spilt line
vim.keymap.set(
    'n',
    ',sh',
    'i<CR><ESC>'
);

vim.keymap.set(
    'n',
    ',sl',
    'a<CR><ESC>'
);
