----- function
---- main
function main()
    --- import
    import("slxmake");

    --- variable
    -- tool
    local _lt_tool = slxmake.tool({dpkg = "dpkg", dpkgdeb = "dpkg-deb"});

    -- path
    local _lt_path = {
        prefix = path.join(_GT_.env.work.prefix, "debian"),
        export = path.join(_GT_.env.work.export, "debian"),
    };

    -- debian
    local _lt_debian = {};

    _lt_debian.arch = string.gsub(
        os.iorunv(_lt_tool.dpkg.program, {"--print-architecture"}), "\n", ""
    );

    _lt_debian.package = table.concat(
        {
            _GT_.default.name, "_", _GT_.default.version, "_",
            _lt_debian.arch, ".deb",
        }
    );


    --- tree
    slxmake.tree(
        {
            {
                {dest = _lt_path.prefix, mod = {"0755"}},
                {dest = "DEBIAN", mod = {"0755"}},
                {
                    src = path.join(
                        _lt_init.env.source_dir, "package",
                        "debian", "DEBIAN", "control.in"
                    ),
                    dest = "control", mod = {"0644"},
                },
            },
        }
    );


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
    slxmake.tree({{{dest = _lt_path.prefix, mod = {"-R", "go-w"}}}});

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
end
