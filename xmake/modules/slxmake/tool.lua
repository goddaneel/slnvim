----- function
---- main
function main(_lt_list_tool)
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
            os.raise(_ls_k1 .. " not found!");
        end

        _lt_return[_ls_k1] = _lt_loop;
    end


    --- return
    return _lt_return;
end
