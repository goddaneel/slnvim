------ function
----- public
---- init
function init(_lt_option)
    --- variable
    -- init
    local _lt_init = {};

    -- env
    _lt_init.env = {
        source_dir = path.absolute(os.projectdir()),
        work_dir = path.absolute(os.getenv("XMAKE_CONFIGDIR") or os.workingdir()),
    };

    -- option
    _lt_option = _lt_option or {};


    --- option
    -- work
    if _lt_option.work == nil or _lt_option.work then
        _lt_init.env.work = _work(_lt_init);
    end

    -- work_tree
    if _lt_option.work_tree then
        _work_tree(_lt_init);
    end

    -- default
    if _lt_option.default == nil or _lt_option.default then
        _lt_init.default_json, _lt_init.default = _default(_lt_init);
    end


    --- return
    return _lt_init;
end




----- private
---- work
function _work(_lt_init)
    --- variable
    local _lt_work = {};


    --- list
    local _la_work = {
        "build", "install",
        "middle", "remote", "prefix", "export",
    };


    --- path
    for _,_ls_v1 in ipairs(_la_work) do
        _lt_work[_ls_v1] = path.join(_lt_init.env.work_dir, _ls_v1);
    end


    --- return
    return _lt_work;
end



---- work_tree
function _work_tree(_lt_init)
    --- import
    import("slxmake");


    --- file
    for _ls_k1,_ls_v1 in pairs(_lt_init.env.work) do
        slxmake.tree.tree({{{dest = _ls_v1, mod = {"0755"}}}});
    end
end



---- default
function _default(_lt_init)
    --- import
    import("core.base.json");


    --- variable
    local _lt_default_json = path.join(_lt_init.env.source_dir, "Default.json");
    local _lt_default = json.loadfile(_lt_default_json);


    --- return
    return _lt_default_json, _lt_default;
end
