------ function
----- public
function tree(_lt_list_tree)
    --- tree
    -- file
    for _,_lt_v1 in ipairs(_lt_list_tree) do
        local _ls_path = "";

        for _,_lt_v2 in ipairs(_lt_v1) do
            _ls_path = _file(_ls_path, _lt_v2.src, _lt_v2.dest, _lt_v2.mod);
        end
    end
end




----- private
function _file(_ls_path, _ls_src, _ls_dest, _lt_mod)
    --- import
    import("slxmake");


    --- variable
    -- tool
    local _lt_tool = slxmake.check.tool({chmod = "chmod"});


    --- file
    if _ls_src ~= nil and _ls_dest ~= nil and _ls_src == _ls_dest then
        -- chmod
        _ls_path = path.join(_ls_path, _ls_dest);

    elseif _ls_src ~= nil and _ls_dest ~= nil then
        -- cp (rename)
        _ls_path = path.join(_ls_path, _ls_dest);
        os.cp(_ls_src, _ls_path, {rootdir = path.directory(_ls_src)});

    elseif _ls_src ~= nil and _ls_dest == nil then
        -- cp (src)
        _ls_path = path.join(_ls_path, path.filename(_ls_src));
        os.cp(_ls_src, _ls_path, {rootdir = path.directory(_ls_src)});

    elseif _ls_src == nil and _ls_dest ~= nil then
        -- mkdir
        _ls_path = path.join(_ls_path, _ls_dest);
        os.mkdir(_ls_path);

    end


    --- chmod
    if _lt_mod ~= nil then
        os.execv(_lt_tool.chmod.program, table.join(_lt_mod, {_ls_path}));
    end


    --- return
    return _ls_path;
end
