----- global
set_project("slnvim");

set_policy("network.mode", "private");




----- task
---- main
task("task_main")
        on_run(function ()
                --- init
                --- main
                local _GT_ = {
                        fun = {},
                        env = {},
                        default = {},
                };


                --- function
                -- option
                _GT_.fun.option = function (_la_list_option)
                        -- import
                        import("core.base.option");

                        -- variable
                        local _lt_return_option = {};

                        -- list
                        for _,_ls_v1 in ipairs(_la_list_option) do
                                local _ls_loop = option.get(_ls_v1);

                                if _ls_loop == nil or _ls_loop == "" then
                                        os.raise(_ls_v1 .. " is not available");
                                end

                                _lt_return_option[_ls_v1] = _ls_loop;
                        end

                        -- return
                        return _lt_return_option;
                end

                -- tool
                _GT_.fun.tool = function (_lt_list_tool)
                        -- import
                        import("lib.detect.find_tool");

                        -- variable
                        local _lt_return_tool = {};

                        -- list
                        for _ls_k1,_ls_v1 in pairs(_lt_list_tool) do
                                local _lt_loop = find_tool(
                                        _ls_k1, {program = _ls_v1, version = true}
                                );

                                if _lt_loop == nil then
                                        os.raise(_ls_k1 .. " not found!");
                                end

                                _lt_return_tool[_ls_k1] = _lt_loop;
                        end

                        -- return
                        return _lt_return_tool;
                end


                --- import
                import("core.base.task");
                import("core.base.json");


                --- environment
                -- variable
                _GT_.env = {
                        sourcedir = path.absolute(
                                os.projectdir()
                        ),
                        workdir = path.absolute(
                                os.getenv("XMAKE_CONFIGDIR") or os.workingdir()
                        ),
                };

                _GT_.env.work = {
                        build = path.join(_GT_.env.workdir, "build");
                        install = path.join(_GT_.env.workdir, "install");
                        remote = path.join(_GT_.env.workdir, "remote");
                        prefix = path.join(_GT_.env.workdir, "prefix");
                        export = path.join(_GT_.env.workdir, "export");
                };

                -- tree
                for _ls_k1,_ls_v1 in pairs(_GT_.env.work) do
                        task.run(
                                "task_tree", {}, _GT_,
                                {{dest = _ls_v1, mod = {"0755"}}}
                        );
                end


                --- default
                _GT_.default = json.loadfile(
                        path.join(_GT_.env.sourcedir, "Default.json")
                );


                --- variable
                -- option
                local _lt_option = _GT_.fun.option({"package"});


                --- package
                if _lt_option.package == "debian" then
                        task.run("task_package_debian", {}, _GT_);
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



---- file
--- mkdir
task("task_tree")
        on_run(function (_GT_, _lt_list_tree)
                --- variable
                -- tool
                local _lt_tool = _GT_.fun.tool({chmod = "chmod"})


                --- function
                -- tree
                local function _lf_tree(_ls_path, _ls_src, _ls_dest, _lt_mod)
                        if _ls_src ~= nil and _ls_dest ~= nil then
                                _ls_path = path.join(_ls_path, _ls_dest);

                                os.cp(
                                        _ls_src, _ls_path,
                                        {rootdir = path.directory(_ls_src)}
                                );
                        elseif _ls_src ~= nil and _ls_dest == nil then
                                _ls_path = path.join(
                                        _ls_path, path.filename(_ls_src)
                                );

                                os.cp(
                                        _ls_src, _ls_path,
                                        {rootdir = path.directory(_ls_src)}
                                );
                        elseif _ls_src == nil and _ls_dest ~= nil then
                                _ls_path = path.join(_ls_path, _ls_dest);

                                os.mkdir(_ls_path);
                        end

                        if _lt_mod ~= nil then
                                os.execv(
                                        _lt_tool.chmod.program,
                                        table.join(_lt_mod, {_ls_path})
                                );
                        end

                        return _ls_path;
                end


                --- tree
                -- mkdir
                for _,_lt_v1 in ipairs(_lt_list_tree) do
                        local _ls_path = "";

                        for _,_lt_v2 in ipairs(_lt_v1) do
                                _ls_path = _lf_tree(
                                        _ls_path,
                                        _lt_v2.src, _lt_v2.dest, _lt_v2.mod
                                );
                        end
                end
        end)
task_end()



---- remote
--- remote
task("task_remote")
        on_run(function (_GT_, _ls_target, _lb_extract)
                --- import
                import("core.base.task");


                --- download
                task.run(
                        "task_download", {}, _GT_,
                        {
                                name = _ls_target,
                                url = _GT_.default.download[_ls_target].url,
                                hash = _GT_.default.download[_ls_target].hash,
                                base = _GT_.default.download[_ls_target].base,
                                extract = _lb_extract,
                        }
                );
        end)
task_end()


--- download
task("task_download")
        on_run(function (_GT_, _lt_download)
                --- import
                import("utils.archive");


                --- variable
                -- tool
                local _lt_tool = _GT_.fun.tool({aria2c = "aria2c"});

                -- path
                local _lt_path = {};

                _lt_path.dir = path.join(_GT_.env.work.remote,_lt_download.name);
                _lt_path.file = path.join(_lt_path.dir, _lt_download.base);
                _lt_path.extract = _lt_path.file .. "_extract";


                --- download
                -- mkdir
                os.mkdir(_lt_path.dir);

                -- exec
                os.execv(
                        _lt_tool.aria2c.program,
                        {
                                "--auto-file-renaming=false",
                                "--check-integrity=true",
                                "--checksum=" .. "sha-256=" .. _lt_download.hash,
                                _lt_download.url,
                                "--dir=" .. _lt_path.dir,
                                "--out=" .. _lt_download.base,
                        }
                );


                --- archive
                -- extract
                if _lt_download.extract then
                        archive.extract(_lt_path.file, _lt_path.extract);
                end
        end)
task_end()



---- package
task("task_package_debian")
        on_run(function (_GT_)
                --- import
                import("core.base.task");

                --- variable
                -- tool
                local _lt_tool = _GT_.fun.tool(
                        {
                                dpkg = "dpkg",
                                dpkgdeb = "dpkg-deb",
                        }
                );

                -- path
                local _lt_path = {
                        prefix = path.join(_GT_.env.work.prefix, "debian"),
                        export = path.join(_GT_.env.work.export, "debian"),
                };

                -- debian
                local _lt_debian = {};

                _lt_debian.arch = string.gsub(
                        os.iorunv(_lt_tool.dpkg.program, {"--print-architecture"}),
                        "\n", ""
                );

                _lt_debian.package = table.concat(
                        {
                                _GT_.default.name, "_", _GT_.default.version, "_",
                                _lt_debian.arch, ".deb",
                        }
                );


                --- remote
                -- path
                _lt_path.neovim = path.join(
                        _GT_.env.work.remote, "neovim-release",
                        _GT_.default.download["neovim-release"].base .. "_extract",
                        "nvim-linux-x86_64"
                );

                -- download
                task.run("task_remote", {}, _GT_, "neovim-release", true);


                --- tree
                local _lt_tree = {
                        {
                                {dest = _lt_path.export, mod = {"0755"}},
                        },
                        {
                                {dest = _lt_path.prefix, mod = {"0755"}},
                                {dest = "DEBIAN", mod = {"0755"}},
                                {
                                        src = path.join(
                                                _GT_.env.sourcedir, "package",
                                                "debian", "DEBIAN", "control.in"
                                        ),
                                        dest = "control", mod = {"0644"},
                                },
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
                                                _GT_.env.sourcedir,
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
                                                _GT_.env.sourcedir,
                                                "custom", "execute", "slnvimqt.lua"
                                        ),
                                        dest = "slnvimqt", mod = {"0755"},
                                },
                        },
                        {
                                {dest = _lt_path.prefix, mod = nil},
                                {dest = "usr", mod = nil},
                                {dest = "lib", mod = {"0755"}},
                                {dest = "slnvim", mod = {"0755"}},
                                {dest = "custom", mod = {"0755"}},
                                {
                                        src = path.join(
                                                _GT_.env.sourcedir,
                                                "custom", "config"
                                        ),
                                        mod = {"0755"},
                                },
                        },
                        {
                                {dest = _lt_path.prefix, mod = nil},
                                {dest = "usr", mod = nil},
                                {dest = "lib", mod = nil},
                                {dest = "slnvim", mod = nil},
                                {dest = "backend", mod = {"0755"}},
                                {
                                        src = _lt_path.neovim,
                                        dest = "neovim", mod = {"0755"},
                                },
                        },
                };

                task.run("task_tree", {}, _GT_, _lt_tree);


                --- debain
                -- path
                _lt_path.package = path.join(_lt_path.export, _lt_debian.package);
                _lt_path.shasum = table.concat({_lt_path.package, ".sha256"});
                _lt_path.control = path.join(_lt_path.prefix, "DEBIAN", "control");

                -- control
                io.replace(_lt_path.control, "@package@", _GT_.default.name);
                io.replace(_lt_path.control, "@title@", _GT_.default.title);
                io.replace(_lt_path.control, "@author@", _GT_.default.author);
                io.replace(_lt_path.control, "@arch@", _lt_debian.arch);
                io.replace(_lt_path.control, "@version@", _GT_.default.version);

                -- chmod
                task.run(
                        "task_tree", {}, _GT_,
                        {{{dest = _lt_path.prefix, mod = {"-R", "go-w"}}}}
                );

                -- dpkg-deb
                os.execv(
                        _lt_tool.dpkgdeb.program,
                        {
                                "--root-owner-group", "--build",
                                _lt_path.prefix, _lt_path.package,
                        }
                );

                -- hash
                io.writefile(
                        _lt_path.shasum,
                        hash.sha256(_lt_path.package) .. "  " .. _lt_debian.package
                );
        end)
task_end()
