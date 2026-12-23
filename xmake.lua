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
        local _lt_init = slxmake.init.init({work_tree = true});

        -- option
        local _lt_option = slxmake.check.option({"package"});


        --- package
        if _lt_option.package == "debian" then
            task.run("task_package_debian", {});
        elseif _lt_option.package == "test" then
            task.run("task_package_test", {});
        end
    end)


    set_menu {
        -- info
        usage = "xmake task_main",
        description = "Main Task.",

        -- option
        options = {
            {"p", "package", "kv", "debian", "Package Type."},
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




----- package
---- debian
task("task_package_debian")
    on_run(function ()
        --- import
        import("core.base.task");
        import("slxmake");


        --- variable
        -- init
        local _lt_init = slxmake.init.init();

        -- default
        local _lt_default = _lt_init.default;

        -- path
        local _lt_local = {
            prefix = path.join(_lt_init.env.work.prefix, "debian"),
            export = path.join(_lt_init.env.work.export, "debian"),
            debian = {},

            remote = {
                neovim = path.join(
                    _lt_init.env.work.remote, "neovim",
                    _lt_default.download["neovim"].base
                ),
                neovide = path.join(
                    _lt_init.env.work.remote, "neovide",
                    _lt_default.download["neovide"].base
                ),
            },

            extract = {
                neovim = path.join(_lt_init.env.work.middle, "neovim"),
                neovide = path.join(_lt_init.env.work.middle, "neovide"),
            },
        };


        --- remote
        -- download
        task.run("task_unit_download", {});


        --- debian
        -- deb
        _lt_local.debian.package = path.join(
            _lt_local.export, table.concat(
                {
                    _lt_default.name, "_",
                    _lt_default.version, "_",
                    _lt_default.package.debian.arch, ".deb"
                }
            )
        )

        -- control
        _lt_local.debian.control = slxmake.dpkg.control(
            path.join(_lt_init.env.work.middle, "debian"),
            {
                Package = _lt_default.name,
                Architecture = _lt_default.package.debian.arch,
                Description = _lt_default.title,
                Maintainer = _lt_default.author,
                Depends = _lt_default.package.debian.depends,
                Version = _lt_default.version
            }
        );


        --- tree
        -- rmdir
        if os.exists(_lt_local.prefix) then
            os.rmdir(_lt_local.prefix);
        end

        if os.exists(_lt_local.export) then
            os.rmdir(_lt_local.export);
        end

        -- tree
        slxmake.tree.tree(
            {
                {
                    {dest = _lt_local.export, mod = {"0755"}},
                },

                {
                    {dest = _lt_local.prefix, mod = {"0755"}},
                    {dest = "DEBIAN", mod = {"0755"}},
                    {
                        src = _lt_local.debian.control,
                        dest = "control", mod = {"0644"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr", mod = {"0755"}},
                    {dest = "bin", mod = {"0755"}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "custom", "execute", "nvimsu.bash"
                        ),
                        dest = "nvimsu", mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "bin"},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "custom", "execute", "slnvim.lua"
                        ),
                        dest = "slnvim", mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "bin"},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "custom", "execute", "slneovide.lua"
                        ),
                        dest = "slneovide", mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"},
                    {dest = "share", mod = {"0755"}},
                    {dest = "slnvim", mod = {"0755"}},
                    {dest = "custom", mod = {"0755"}},
                    {
                        src = path.join(_lt_init.env.source_dir, "custom", "config"),
                        mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "share"}, {dest = "slnvim"},
                    {dest = "backend", mod = "0755"},
                    {
                        src = _lt_local.extract.neovim,
                        mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "share"}, {dest = "slnvim"},
                    {dest = "frontend", mod = "0755"},
                    {dest = "neovide", mod = "0755"},
                    {
                        src = _lt_local.extract.neovide,
                        dest = "bin", mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix, mod = {"-R", "go-w"}},
                },
            }
        );



        --- debian
        --deb
        slxmake.dpkg.deb(
            _lt_local.prefix,
            _lt_local.debian.package,
            _lt_default.package.debian.hash_type
        );
    end)
task_end();



---- test
task("task_package_test")
    on_run(function ()
        --- import
        import("core.base.task");
        import("slxmake");


        --- variable
        -- init
        local _lt_init = slxmake.init.init();

        -- default
        local _lt_default = _lt_init.default;

        -- path
        local _lt_local = {
            prefix = path.join(_lt_init.env.work.prefix, "test"),

            shell = os.getenv("SHELL"),

            remote = {
                neovim = path.join(
                    _lt_init.env.work.remote, "neovim",
                    _lt_default.download["neovim"].base
                ),
                neovide = path.join(
                    _lt_init.env.work.remote, "neovide",
                    _lt_default.download["neovide"].base
                ),
            },

            extract = {
                neovim = path.join(_lt_init.env.work.middle, "neovim"),
                neovide = path.join(_lt_init.env.work.middle, "neovide"),
            },
        };

        -- tool
        local _lt_tool = slxmake.check.tool({shell = _lt_local.shell});


        --- remote
        -- download
        task.run("task_unit_download", {});


        --- tree
        -- rmdir
        if os.exists(_lt_local.prefix) then
            os.rmdir(_lt_local.prefix);
        end

        -- tree
        slxmake.tree.tree(
            {
                {
                    {dest = _lt_local.prefix, mod = {"0755"}},
                    {dest = "usr", mod = {"0755"}},
                    {dest = "bin", mod = {"0755"}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "package", "test", "execute", "slnvim.lua"
                        ),
                        dest = "slnvim", mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "bin"},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "package", "test", "execute", "slneovide.lua"
                        ),
                        dest = "slneovide", mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"},
                    {dest = "share", mod = {"0755"}},
                    {dest = "slnvim", mod = {"0755"}},
                    {dest = "custom", mod = {"0755"}},
                    {
                        src = path.join(_lt_init.env.source_dir, "custom", "config"),
                        mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "share"},
                    {dest = "slnvim"}, {dest = "custom"}, {dest = "config"},
                    {
                        src = path.join(
                            _lt_init.env.source_dir, "package", "test", "config"
                        ),
                        dest = "test",
                        mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "share"}, {dest = "slnvim"},
                    {dest = "backend", mod = "0755"},
                    {
                        src = _lt_local.extract.neovim,
                        mod = {"0755"},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = "usr"}, {dest = "share"}, {dest = "slnvim"},
                    {dest = "frontend", mod = "0755"},
                    {dest = "neovide", mod = "0755"},
                    {
                        src = _lt_local.extract.neovide,
                        dest = "bin", mod = {"0755"},
                    },
                },
            }
        );


        --- shell
        -- cd
        os.cd(_lt_local.prefix);

        -- path
        _lt_local.bin_path = path.join(_lt_local.prefix, "usr", "bin");

        -- execute
        os.execv(
            _lt_tool.shell.program, {},
            {
                envs = {
                    PATH = _lt_local.bin_path .. ":" .. os.getenv("PATH"),
                    _ES_prefix = _lt_local.prefix,
                }
            }
        );
    end)
task_end();
