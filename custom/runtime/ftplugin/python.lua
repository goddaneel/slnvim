----- vim.keymap
---- format
vim.keymap.set(
    {
        'n',
        'v',
    },
    ',,hh',
    '<Cmd>s/^/#/g' .. '<CR>' .. '<Esc>'
);


vim.keymap.set(
    'n',
    ',,j',
    'o' .. '#<TAB><TAB>#' .. '<Esc>'
);


vim.keymap.set(
    'n',
    ',,k',
    'O' .. '#<TAB><TAB>#' .. '<Esc>'
);


vim.keymap.set(
    {
        'n',
        'v',
    },
    ',,l,',
    '<Cmd>s/$/,/g' .. '<CR>' .. '<Esc>'
);
