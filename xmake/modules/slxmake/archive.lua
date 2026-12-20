------ function
----- public
function extract(_lt_extract)
    --- import
    import("slxmake");

    --- variable
    -- key
    slxmake.check.key(_lt_extract, {"input", "output", "type"});

    -- tool
    _lt_tool = slxmake.check.tool({tar = "tar"});


    --- extract
    if _lt_extract.type == "tar.gz" then
        _extract_targz(_lt_extract);
    end


    --- return
    return _lt_extract.output;
end




----- private
function _extract_targz(_lt_extract)
    --- import
    import("slxmake");

    --- variable
    -- key
    if _lt_extract.tar_args == nil and _lt_extract.tar_strip ~= nil then
        _lt_extract.tar_args = {
            "-x", "--strip-components=" .. _lt_extract.tar_strip,
            "-f", _lt_extract.input,
            "-C", _lt_extract.output,
        };
    elseif _lt_extract.tar_args == nil then
        _lt_extract.tar_args = {
            "-x",
            "-f", _lt_extract.input,
            "-C", _lt_extract.output,
        };
    end

    -- tool
    _lt_tool = slxmake.check.tool({tar = "tar"});


    --- extract
    -- rmdir
    if os.exists(_lt_extract.output) then
        os.rmdir(_lt_extract.output);
    end

    -- tree
    slxmake.tree.tree({{{dest = _lt_extract.output, mod = {"0755"}}}});

    -- exec
    os.execv(_lt_tool.tar.program, _lt_extract.tar_args);
end
