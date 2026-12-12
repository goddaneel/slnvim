---- project
set_project("slnvim");




---- variable
local _gs_sourcedir = os.projectdir();
local _gs_workdir = os.getenv("XMAKE_CONFIGDIR");
local _gs_workdir_remote = path.join(_gs_workdir, "remote");
local _gs_workdir_build = path.join(_gs_workdir, "build");
local _gs_workdir_install = path.join(_gs_workdir, "install");
local _gs_workdir_export = path.join(_gs_workdir, "export");




---- task
--- main
task("task_main")
        on_run(function()
                --- import
                import("core.base.option");
                import("core.base.task");
                import("core.base.json");


                --- default
                local _lt_default = json.loadfile("Default.json");


                --- package
                local _ls_package = option.get("package");

                if _ls_package == "debian" then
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
        on_run(function(_lt_default, _ls_target)
                --- import
                import("core.base.task");

                --- download
                task.run(
                        "task_download",
                        {
                                name = _ls_target,
                                url = _lt_default.download[_ls_target].url,
                                hash = _lt_default.download[_ls_target].hash,
                                file = _lt_default.download[_ls_target].file,
                        }
                );
        end)
task_end()


-- download
task("task_download")
        on_run(function()
                --- import
                import("core.base.option");
                import("net.http");


                --- option
                local _lt_option = {
                        name = option.get("name"),
                        url = option.get("url"),
                        hash = option.get("hash"),
                        file = option.get("file"),
                };

                for _ls_key,_ls_value in pairs(_lt_option) do
                        assert(_ls_value ~= "", _ls_key .. " is not available.");
                end


                --- path
                local _ls_dirpath = path.join(_gs_workdir_remote, _lt_option.name);
                local _ls_filepath = path.join(_ls_dirpath, _lt_option.file);

                os.mkdir(_ls_dirpath);


                --- exist
                local _ls_return = "download";

                if not os.isfile(_ls_filepath) then
                        _ls_return = "download";
                elseif hash.sha256(_ls_filepath) == _lt_option.hash then
                        _ls_return = "exist";
                elseif os.isfile(_ls_filepath) then
                        os.rm(_ls_filepath);
                end


                --- download
                local _li_loop = 0;
                local _li_retry = 3;
                local _li_timeout = 10;

                print("Downloading: " .. _lt_option.name);

                while _ls_return == "download" and _li_loop < _li_retry do
                        _li_loop = _li_loop + 1;

                        print("(attempt " .. _li_loop .. "/" .. _li_retry .. ")");

                        http.download(_lt_option.url, _ls_filepath);

                        if not os.isfile(_ls_filepath) then
                                _ls_return = "download";
                        elseif hash.sha256(_ls_filepath) == _lt_option.hash then
                                _ls_return = "success";
                        else
                                os.rm(_ls_filepath);
                                _ls_return = "invalid";
                        end
                end


                --- return
                if _ls_return == "exist" then
                        print(_lt_option.name .. " is already avaiable.");
                elseif _ls_return == "success" then
                        print(_lt_option.name .. " is download success.");
                elseif _ls_return == "invalid" then
                        print(_lt_option.name .. " is validation failed.");
                else
                        raise(_lt_option.name .. " is download failed!");
                end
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
                        {nil, "file", "kv", "", "Download File."}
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
                --task.run("task_remote", {}, _lt_default, "neovim-debug");
        end)
task_end()
