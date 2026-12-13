---- project
set_project("slnvim");




---- function
--- option
local function _gf_option(_lm_option, _la_list_option)
        --- variable
        local _lt_return_option = {};

        --- list
        for _,_ls_value in ipairs(_la_list_option) do
                local _ls_loop_option = _lm_option.get(_ls_value);

                if _ls_loop_option == nil or _ls_loop_option == "" then
                        os.raise(_ls_value .. " is not available");
                end

                _lt_return_option[_ls_value] = _ls_loop_option;
        end

        --- return
        return _lt_return_option;
end



--- tool
local function _gf_tool(_lm_tool, _lt_list_tool)
        --- variable
        local _lt_return_tool = {};

        --- list
        for _ls_key,_ls_value in pairs(_lt_list_tool) do
                local _lt_loop_tool = _lm_tool(
                        _ls_key,
                        {
                                program = _ls_value,
                                version = true,
                        }
                );

                if _lt_loop_tool == nil then
                        os.raise(_ls_key .. " not found!");
                end

                _lt_return_tool[_ls_key] = _lt_loop_tool;
        end

        --- return
        return _lt_return_tool;
end




---- variable
--- projectdir
local _gs_sourcedir = os.projectdir();


--- workdir
local _gs_workdir = os.getenv("XMAKE_CONFIGDIR") or os.workingdir();

local _gt_workdir = {
        remote = path.join(_gs_workdir, "remote");
        build = path.join(_gs_workdir, "build");
        install = path.join(_gs_workdir, "install");
        export = path.join(_gs_workdir, "export");
};




---- task
--- main
task("task_main")
        on_run(function ()
                --- import
                import("core.base.task");
                import("core.base.json");


                --- table
                -- option
                local _lt_option = _gf_option(
                        import("core.base.option", {anonymous = true}),
                        {"package"}
                );

                -- path
                local _lt_path = {
                        default = path.join(_gs_sourcedir, "Default.json"),
                };

                -- default
                local _lt_default = json.loadfile(_lt_path.default);


                --- package
                if _lt_option.package == "debian" then
                        task.run("task_package_debian", {}, _lt_default);
                end
        end)


        set_menu {
                -- info
                usage = "xmake task_main",
                description = "Main Task.",

                -- option
                options = {
                        {nil, "package", "kv", "debian", "Package Type."},
                }
        }
task_end()



--- remote
-- remote
task("task_remote")
        on_run(function (_lt_default, _ls_target)
                --- import
                import("core.base.task");

                --- download
                task.run(
                        "task_download",
                        {
                                name = _ls_target,
                                url = _lt_default.download[_ls_target].url,
                                hash = _lt_default.download[_ls_target].hash,
                                base = _lt_default.download[_ls_target].base,
                        }
                );
        end)
task_end()


-- download
task("task_download")
        on_run(function ()
                --- table
                -- option
                local _lt_option = _gf_option(
                        import("core.base.option", {anonymous = true}),
                        {"name", "url", "hash", "base"}
                );

                -- tool
                local _lt_tool = _gf_tool(
                        import("lib.detect.find_tool", {anonymous = true}),
                        {aria2c = "aria2c"}
                );

                -- path
                local _lt_path = {
                        dir = path.join(
                                _gt_workdir.remote,
                                _lt_option.name
                        ),
                        file = path.join(
                                _gt_workdir.remote,
                                _lt_option.name,
                                _lt_option.base
                        ),
                }


                --- download
                -- mkdir
                os.mkdir(_lt_path.dir);

                -- exec
                os.execv(
                        _lt_tool.aria2c.program,
                        {
                                "--auto-file-renaming=false",
                                "--check-integrity=true",
                                "--checksum=" .. "sha-256=" .. _lt_option.hash,
                                _lt_option.url,
                                "--dir=" .. _lt_path.dir,
                                "--out=" .. _lt_option.base,
                        }
                );
        end)

        set_menu {
                -- info
                usage = "xmake task_download",
                description = "Download Task.",

                -- option
                options = {
                        {nil, "name", "kv", "", "Download Name."},
                        {nil, "url", "kv", "", "Download Url."},
                        {nil, "hash", "kv", "", "Download Hash."},
                        {nil, "base", "kv", "", "Download Filename."}
                }
        }
task_end()



--- package
-- debian
task("task_package_debian")
        on_run(function (_lt_default)
                --- import
                import("core.base.task");


                --- remote
                task.run("task_remote", {}, _lt_default, "neovim-release");
                -- task.run("task_remote", {}, _lt_default, "neovim-debug");
        end)
task_end()
