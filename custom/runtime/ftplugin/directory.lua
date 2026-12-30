----- vim.keymap
---- dir open
vim.keymap.set(
    'n',
    {
        '<CR>',
        'e',
    },
    '<Plug>(nvim-dir-open)',
    { buf = 0 }
);


vim.keymap.set(
    'n',
    't',
    table.concat(
        {
            '<Cmd>tab<Space>split', '<CR>',
            '<Plug>(nvim-dir-open)',
        }
    ),
    { buf = 0 }
);



---- dir spilt
vim.keymap.set(
    'n',
    'a',
    '<Plug>(nvim-dir-vsplit)',
    { buf = 0 }
);


vim.keymap.set(
    'n',
    'o',
    '<Plug>(nvim-dir-split)',
    { buf = 0 }
);


vim.keymap.set(
    'n',
    'v',
    '<Plug>(nvim-dir-vsplit)' .. '<C-w>w',
    { buf = 0 }
);


vim.keymap.set(
    'n',
    's',
    '<Plug>(nvim-dir-split)' .. '<C-w>w',
    { buf = 0 }
);



---- dir up
vim.keymap.set(
    'n',
    {
        '-',
        'u',
    },
    '<Plug>(nvim-dir-up)',
    { buf = 0 }
);



---- dir reload
vim.keymap.set(
    'n',
    {
        'R',
        'r',
    },
    '<Plug>(nvim-dir-reload)',
    { buf = 0 }
);
