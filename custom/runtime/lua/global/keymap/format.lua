----- vim.keymap
---- indent
vim.keymap.set(
    'n',
    {
        ',gg',
        ',gi',
    },
    'gg=G'
);



---- tab-space
vim.keymap.set(
    'n',
    {
        ',rt',
        ',ts',
    },
    function ()
        vim.cmd.retab();
    end
);



---- empty line
vim.keymap.set(
    'n',
    ',j',
    'o' .. '<Esc>'
);


vim.keymap.set(
    'n',
    ',k',
    'O' .. '<Esc>'
);



---- merge line
vim.keymap.set(
    'n',
    ',sj',
    table.concat(
        {
            [[<Cmd>s/\s\+$//ge]], [[<CR>]],
            [[j]],
            [[<Cmd>s/^\s\+//ge]], [[<CR>]],
            [[k]],
            [[g<S-J>]],
        }
    )
);


vim.keymap.set(
    'n',
    ',sk',
    table.concat(
        {
            [[<Cmd>s/^\s\+//ge]], [[<CR>]],
            [[k]],
            [[<Cmd>s/\s\+$//ge]], [[<CR>]],
            [[g<S-J>]],
        }
    )
);



---- spilt line
vim.keymap.set(
    'n',
    ',sh',
    'i' .. '<CR>' .. '<Esc>'
);


vim.keymap.set(
    'n',
    ',sl',
    'a' .. '<CR>' .. '<Esc>'
);
