------ function
----- public
function download(_lt_download)
    --- import
    import("net.http");
    import("slxmake");


    --- variable
    -- check
    slxmake.check.key(_lt_download, {"dest", "base", "url", "hash", "hash_type"});

    -- download
    if _lt_download.file == nil or _lt_download.file == "" then
        _lt_download.file = path.join(_lt_download.dest, _lt_download.base);
    end

    if _lt_download.args == nil then
        _lt_download.args = {
            "--no-verbose", "--show-progress", "--no-hsts",
            "-O", _lt_download.file, _lt_download.url,
        }
    end

    -- tool
    local _lt_tool = slxmake.check.tool({wget = "wget"});


    --- download
    -- tree
    slxmake.tree.tree({{{dest = _lt_download.dest, mod = {"0755"}}}});

    -- hash
    local _lb_download;

    if not os.isfile(_lt_download.file) then
        _lb_download = true;
    elseif _lt_download.hash == hash[_lt_download.hash_type](_lt_download.file) then
        _lb_download = false;
    else
        os.rm(_lt_download.file);
        _lb_download = true;
    end

    -- http
    if _lb_download then
        os.execv(_lt_tool.wget.program, _lt_download.args);
    end

    -- hash
    if not _lb_download then
        print("Download: <" .. _lt_download.base .. "> is available.");
    elseif not os.isfile(_lt_download.file) then
        os.raise("Download: <" .. _lt_download.base .. "> is download failed!");
    elseif _lt_download.hash == hash[_lt_download.hash_type](_lt_download.file) then
        print("Download: <" .. _lt_download.base .. "> is download success.");
    else
        os.rm(_lt_download.file);
        os.raise("Download: <" .. _lt_download.base .. "> is verify failed!");
    end


    --- return
    return _lt_download.file;
end
