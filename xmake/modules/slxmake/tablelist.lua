------ function
----- main
function main(_lt_table, _la_list)
    --- variable
    _lt_table = _lt_table or {};


    --- list
    for _,_ls_v1 in ipairs(_la_list) do
        local _ls_loop = _lt_table[_ls_v1];

        if _ls_loop == nil or _ls_loop == "" then
            os.raise(_ls_v1 .. " is not available");
        end
    end
end
