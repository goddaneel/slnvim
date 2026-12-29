----- vim.keymap
---- mode
vim.keymap.set(
    'n',
    '<Leader>dg',
    function ()
        vim.o.digraph = not vim.o.digraph;
        vim.print('digraph=' .. vim.o.digraph);
    end
);



---- style
vim.keymap.set(
    'n',
    '<Leader>l<Leader>',
    function ()
        vim.o.list = not vim.o.list;
        vim.print('list=' .. vim.o.list);
    end
);


vim.keymap.set(
    'n',
    '<Leader>w<Leader>',
    function ()
        vim.o.wrap = not vim.o.wrap;
        vim.print('wrap=' .. vim.o.wrap);
    end
);
