----- vim.keymap
---- window resize width
vim.keymap.set(
    'n',
    {
        '<A-<>',
        '<A-S-h>',
    },
    '<C-w>' .. '<'
);


vim.keymap.set(
    'n',
    {
        '<A->>',
        '<A-S-l>',
    },
    '<C-w>' .. '>'
);


vim.keymap.set(
    'n',
    {
        '<A-|>',
        '<A-S-s>',
    },
    '<C-w>' .. '|'
);



---- window resize height
vim.keymap.set(
    'n',
    {
        '<A-+>',
        '<A-S-j>',
    },
    '<C-w>' .. '+'
);


vim.keymap.set(
    'n',
    {
        '<A-->',
        '<A-S-k>',
    },
    '<C-w>' .. '-'
);


vim.keymap.set(
    'n',
    {
        '<A-_>',
        '<A-S-v>',
    },
    '<C-w>' .. '_'
);



---- window resize reset
vim.keymap.set(
    'n',
    {
        '<A-=>',
        '<A-S-r>',
    },
    '<C-w>' .. '='
);
