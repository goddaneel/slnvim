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
    {
        'n',
        'v',
    },
    ',,ll',
    '<Cmd>s/$/;/g' .. '<CR>' .. '<Esc>'
);


vim.keymap.set(
    'n',
    ',,j',
    'o' .. '#<TAB>#' .. '<Esc>'
);


vim.keymap.set(
    'n',
    ',,k',
    'O' .. '#<TAB>#' .. '<Esc>'
);
