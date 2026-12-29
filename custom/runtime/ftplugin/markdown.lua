----- vim.keymap
---- format
vim.keymap.set(
    {
        'n',
        'v',
    },
    ',,ll',
    '<Cmd>s/$/<SPACE><SPACE>/g' .. '<CR>' .. '<Esc>'
);
