---- vim.keymap
--- tab
vim.keymap.set(
    'n',
    '<SPACE><SPACE>t',
    ':tcd<SPACE>%:p:h<CR><ESC>'
);

vim.keymap.set(
    'n',
    '<SPACE>td',
    table.concat(
        {
            ':tcd<SPACE>%:p:h', '<SPACE>|<SPACE>',
            'tabnew', '<SPACE>|<SPACE>',
            'edit<SPACE>.', '<CR><ESC>',
        }
    )
);

vim.keymap.set(
    'n',
    '<SPACE>tt',
    table.concat(
        {
            ':tcd<SPACE>%:p:h', '<SPACE>|<SPACE>',
            'tabnew', '<SPACE>|<SPACE>',
            'terminal', '<CR><ESC>',
        }
    )
);
