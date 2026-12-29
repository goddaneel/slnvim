----- vim.o
---- style listchars
vim.o.listchars = table.concat(
    {
        [[tab:◢■◣]],
        [[trail:▲]],
        [[eol:▼]],
        [[extends:▶]],
        [[precedes:◀]],
    },
    [[,]]
);



---- status winbar
vim.o.winbar = table.concat(
    {
        '%([%f]%)',
        '%<',
        '%([%c,%l]%)',
        '%=',
        '%m',
        '%([%{&ft},%{&syn}]%)',
        '%([%{&fenc}]%)',
        '%=',
        '%([%{&ff}]%)',
        '%<',
        '%([%{&ts},%{&sts},%{&sw},%{&et}]%)',
    }
);



---- status statusline
vim.o.statusline = table.concat(
    {
        '[%n]',
        '%<',
        '%([%p,%L]%)',
        '%=',
        '%r',
        '%w',
        '%h',
        '%=',
        '%<',
        '%([%{&enc}]%)',
        '[%{mode()}]',
    }
);
