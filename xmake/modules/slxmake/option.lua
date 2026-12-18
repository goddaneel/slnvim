------ function
----- main
function main(_la_option)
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
