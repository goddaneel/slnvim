---- vim.keymap
--- tab
vim.keymap.set(
    "n",
    [[<SPACE>td]],
    [[:tabnew | edit .<CR><ESC>]]
);

vim.keymap.set(
    "n",
    [[<SPACE>tt]],
    [[:tabnew | terminal<CR><ESC>]]
);
