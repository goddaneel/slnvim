------ function
----- public
---- option
function option(_la_option)
    --- import
    import("core.base.option");


    --- variable
    local _lt_option = {};


    --- list
    for _,_ls_v1 in ipairs(_la_option) do
        local _ls_loop = option.get(_ls_v1);

        if _ls_loop == nil or _ls_loop == "" then
            os.raise(_ls_v1 .. " is not available");
        end

        _lt_option[_ls_v1] = _ls_loop;
    end


    --- return
    return _lt_option;
end



---- tool
function tool(_lt_list_tool)
    --- import
    import("lib.detect.find_tool");


    --- variable
    local _lt_return = {};


    --- list
    for _ls_k1,_ls_v1 in pairs(_lt_list_tool) do
        local _lt_loop = find_tool(
            _ls_k1, {program = _ls_v1, version = true}
        );

        if _lt_loop == nil then
            os.raise("Option: <" .. _ls_k1 .. "> not found!");
        end

        _lt_return[_ls_k1] = _lt_loop;
    end


    --- return
    return _lt_return;
end



---- table
function key(_lt_table, _la_list)
    --- variable
    _lt_table = _lt_table or {};


    --- list
    for _,_ls_v1 in ipairs(_la_list) do
        local _ls_loop = _lt_table[_ls_v1];

        if _ls_loop == nil or _ls_loop == "" then
            os.raise("Key: <" .. _ls_v1 .. "> is not available");
        end
    end
end
