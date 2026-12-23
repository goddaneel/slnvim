------ global
set_project("slnvim");

set_policy("network.mode", "private");

add_moduledirs(path.join(os.projectdir(), "xmake", "modules"));





------ includes
----- plan
includes("plan/debian");
includes("plan/test");





------ task
----- main
task("task_main")
    on_run(function ()
        --- import
        import("core.base.task");
        import("slxmake");


        --- variable
        -- init
        local _lt_init = slxmake.init.init({work_tree = true});

        -- option
        local _lt_option = slxmake.check.option({"plan"});


        --- plan
        if _lt_option.plan == "debian" then
            task.run("task_plan_debian", {});
        elseif _lt_option.plan == "test" then
            task.run("task_plan_test", {});
        end
    end)


    set_menu {
        -- info
        usage = "xmake task_main",
        description = "Main Task.",

        -- option
        options = {
            {"p", "plan", "kv", "debian", "Plan Type."},
        }
    }
task_end();




----- unit
---- download
task("task_unit_download")
    on_run(function ()
        --- import
        import("slxmake");


        --- variable
        -- init
        local _lt_init = slxmake.init.init();

        -- default
        local _lt_default = _lt_init.default;

        -- path
        local _lt_local = {remote = {}, extract = {}};


        --- remote
        -- download
        _lt_local.remote = {
                neovim = slxmake.remote.download(
                    table.join(
                        _lt_default.download["neovim"],
                        {dest = path.join(_lt_init.env.work.remote, "neovim")}
                    )
                ),
                neovide = slxmake.remote.download(
                    table.join(
                        _lt_default.download["neovide"],
                        {dest = path.join(_lt_init.env.work.remote, "neovide")}
                    )
                )
        };

        -- extract
        _lt_local.extract = {
                neovim = slxmake.archive.extract(
                    {
                        input = _lt_local.remote.neovim,
                        output = path.join(_lt_init.env.work.middle, "neovim"),
                        type = "tar.gz", tar_strip = "1",
                    }
                ),
                neovide = slxmake.archive.extract(
                    {
                        input = _lt_local.remote.neovide,
                        output = path.join(_lt_init.env.work.middle, "neovide"),
                        type = "tar.gz",
                    }
                ),
        };
    end)
task_end();
