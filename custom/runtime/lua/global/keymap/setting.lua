----- vim.keymap
---- mode
vim.keymap.set(
    "n",
    '<Bslash>m',
    function ()
        if vim.o.mouse == '' then
            vim.o.mouse = 'a';
        elseif vim.o.mouse == 'a' then
            vim.o.mouse = '';
        end

        vim.print('mouse=' .. vim.o.mouse);
    end
);



---- edit clipboard
vim.keymap.set(
    "n",
    '<Bslash>cb',
    function ()
        if vim.o.clipboard == '' then
            vim.o.clipboard = 'unnamedplus';
        elseif vim.o.clipboard == 'unnamedplus' then
            vim.o.clipboard = '';
        end

        vim.print('clipboard=' .. vim.o.clipboard);
    end
);
