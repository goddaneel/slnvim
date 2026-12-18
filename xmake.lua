------ global
set_project("slnvim");

set_policy("network.mode", "private");

add_moduledirs(path.join(os.projectdir(), "xmake", "modules"));





------ task
----- main
task("task_main")
    on_run(function ()
        --- import
        import("core.base.task");
        import("slxmake");


        --- variable
        -- init
        local _lt_init = slxmake.init({work_tree = true});

        -- option
        local _lt_option = slxmake.option({"package"});


        --- package
        if _lt_option.package == "debian" then
            task.run("task_package_debian", {}, _lt_init);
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




----- package
---- debian
task("task_package_debian")
    on_run(function (_lt_init)
        --- import
        import("slxmake");


        --- variable
        -- init
        local _lt_init = slxmake.init();

        -- path
        local _lt_path = {
            prefix = path.join(_lt_init.env.work.prefix, "debian"),
            export = path.join(_lt_init.env.work.export, "debian"),
        };

        -- remote
        local _lt_remote = {
            neovim = {
                default = _lt_init.default.download["neovim-release"],
                dest = path.join(_lt_init.env.work.remote, "neovim-release"),
            },
        };


        --- download
        _lt_remote.neovim.file, _lt_remote.neovim.extract = slxmake.download(
            table.join(_lt_remote.neovim.default, {dest = _lt_remote.neovim.dest})
        );


        --- tree
        slxmake.tree(
            {
                {
                    {dest = _lt_path.export, mod = {"0755"}},
                },
                {
                    {dest = _lt_path.prefix, mod = nil},
                    {dest = "usr", mod = {"0755"}},
                },
                {
                    {dest = _lt_path.prefix, mod = nil},
                    {dest = "usr", mod = nil},
                    {dest = "bin", mod = {"0755"}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "custom", "execute", "slnvim.lua"
                        ),
                        dest = "slnvim", mod = {"0755"},
                    },
                },
                {
                    {dest = _lt_path.prefix, mod = nil},
                    {dest = "usr", mod = nil},
                    {dest = "bin", mod = nil},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "custom", "execute", "slnvimqt.lua"
                        ),
                        dest = "slnvimqt", mod = {"0755"},
                    },
                },
                {
                    {dest = _lt_path.prefix, mod = nil},
                    {dest = "usr", mod = nil},
                    {dest = "share", mod = {"0755"}},
                    {dest = "slnvim", mod = {"0755"}},
                    {dest = "custom", mod = {"0755"}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "custom", "config"
                        ),
                        mod = {"0755"},
                    },
                },
                {
                    {dest = _lt_path.prefix, mod = nil},
                    {dest = "usr", mod = nil},
                    {dest = "share", mod = nil},
                    {dest = "slnvim", mod = nil},
                    {dest = "backend", mod = {"0755"}},
                    {
                        src = _lt_remote.neovim.extract.real,
                        dest = "neovim", mod = {"0755"},
                    },
                },
            }
        );
    end)
task_end()
