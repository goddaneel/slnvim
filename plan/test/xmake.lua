------ task
----- plan
---- test
task('task_plan_test')
    on_run(function ()
        --- import
        import('core.base.task');
        import('slxmake');


        --- variable
        -- init
        local _lt_init = slxmake.init.init();

        -- default
        local _lt_default = _lt_init.default;

        -- path
        local _lt_local = {
            prefix = path.join(_lt_init.env.work.prefix, 'test'),

            shell = os.getenv('SHELL'),

            remote = {
                neovim = path.join(
                    _lt_init.env.work.remote, 'neovim',
                    _lt_default.download['neovim'].base
                ),
                neovide = path.join(
                    _lt_init.env.work.remote, 'neovide',
                    _lt_default.download['neovide'].base
                ),
            },

            extract = {
                neovim = path.join(_lt_init.env.work.middle, 'neovim'),
                neovide = path.join(_lt_init.env.work.middle, 'neovide'),
            },
        };

        -- tool
        local _lt_tool = slxmake.check.tool({shell = _lt_local.shell});


        --- remote
        -- download
        task.run('task_unit_download', {});


        --- tree
        -- rmdir
        if os.exists(_lt_local.prefix) then
            os.rmdir(_lt_local.prefix);
        end

        -- tree
        slxmake.tree.tree(
            {
                {
                    {dest = _lt_local.prefix, mod = {'0755'}},
                    {dest = 'usr', mod = {'0755'}},
                    {dest = 'bin', mod = {'0755'}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'custom', 'execute', 'slnvim.lua'
                        ),
                        dest = 'slnvim', mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'bin'},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'custom', 'execute', 'slneovide.lua'
                        ),
                        dest = 'slneovide', mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'bin'},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            "plan", "test",
                            'execute',
                            'sltest.bash'
                        ),
                        dest = 'sltest', mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'},
                    {dest = 'share', mod = {'0755'}},
                    {dest = 'slnvim', mod = {'0755'}},
                    {dest = 'main', mod = {'0755'}},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'custom', 'runtime'
                        ),
                        mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'share'},
                    {dest = 'slnvim'}, {dest = 'main'},
                    {
                        src = path.join(
                            _lt_init.env.source_dir,
                            'custom', 'initial'
                        ),
                        mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'share'}, {dest = 'slnvim'},
                    {dest = 'depend', mod = '0755'},
                    {
                        src = _lt_local.extract.neovim,
                        mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix},
                    {dest = 'usr'}, {dest = 'share'}, {dest = 'slnvim'},
                    {dest = 'extra', mod = '0755'},
                    {dest = 'neovide', mod = '0755'},
                    {
                        src = _lt_local.extract.neovide,
                        dest = 'bin', mod = {'0755'},
                    },
                },

                {
                    {dest = _lt_local.prefix, mod = {'-R', 'go-w'}},
                },
            }
        );


        --- shell
        -- cd
        os.cd(_lt_local.prefix);

        -- path
        _lt_local.bin_path = {
            path.join(_lt_local.prefix, 'usr', 'bin'),
            path.join(
                _lt_local.prefix,
                'usr', 'share', 'slnvim', 'depend', 'neovim', 'bin'
            ),
            path.join(
                _lt_local.prefix,
                'usr', 'share', 'slnvim', 'extra', 'neovide', 'bin'
            ),
            os.getenv('PATH'),
        };

        -- execute
        os.execv(
            _lt_tool.shell.program,
            {
                '--norc',
            },
            {
                envs = {
                    PATH = table.concat(_lt_local.bin_path, ':'),
                    PS0 = nil, PS1 = nil,
                    _ES_prefix = _lt_local.prefix,
                }
            }
        );
    end)
task_end();
