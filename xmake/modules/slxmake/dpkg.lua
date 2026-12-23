----- function
---- deb
function deb(_ls_input, _ls_output, _ls_hashtype)
    --- import
    import("slxmake");

    --- variable
    -- tool
    local _lt_tool = slxmake.check.tool({dpkgdeb = "dpkg-deb"});

    -- path
    _ls_output_filename = path.filename(_ls_output);
    _ls_output_hashfile = _ls_output .. "." .. _ls_hashtype;


    --- debain
    -- dpkg-deb
    os.execv(
        _lt_tool.dpkgdeb.program,
        {
            "--root-owner-group", "--build",
            _ls_input, _ls_output,
        }
    );

    -- hash
    io.writefile(
        _ls_output_hashfile,
        hash.sha256(_ls_output) .. "  " .. _ls_output_filename
    );

    --- return
    return _ls_output, _ls_output_hashfile;
end



---- control
function control(_ls_output, _lt_control)
    --- import
    import("slxmake");

    --- variable
    -- file
    local _ls_file = path.join(_ls_output, "control");

    -- key
    slxmake.check.key(
        _lt_control,
        {"Package", "Architecture", "Description", "Maintainer", "Version"}
    );

    -- control
    local _ls_control = "";


    --- control
    -- key
    for _ls_k1,_ls_v1 in pairs(_lt_control) do
        _ls_control = _ls_control .. _ls_k1 .. ": " .. _ls_v1 .. "\n";
    end

    -- tree
    slxmake.tree.tree({{{dest = _ls_output, mod = {"0755"}}}});

    -- write
    io.writefile(_ls_file, _ls_control);


    --- return
    return _ls_file;
end
