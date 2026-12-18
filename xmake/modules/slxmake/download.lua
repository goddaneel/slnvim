----- function
---- main
function main(_lt_download)
    --- import
    import("utils.archive");
    import("slxmake");


    --- variable
    -- tablelist
    slxmake.tablelist(_lt_download, {"dest", "base", "url", "hash"});

    -- tool
    local _lt_tool = slxmake.tool({aria2c = "aria2c"});

    -- path
    local _lt_path = {
        dir = _lt_download.dest,
        file = path.join(_lt_download.dest, _lt_download.base),
        extract = {
            dir = path.join(
                _lt_download.dest,
                _lt_download.extract.dir
            ),
            real = path.join(
                _lt_download.dest,
                _lt_download.extract.dir,
                _lt_download.extract.real
            ),
        },
    };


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
        archive.extract(_lt_path.file, _lt_path.extract.dir);
    end

    --- return
    return _lt_path.file, _lt_path.extract;
end
