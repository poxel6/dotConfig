local utils = require "mp.utils"

local art_script = (os.getenv("HOME") or "") .. "/.local/share/bin/music-art"

local cover_filenames = { "cover.png", "cover.jpg", "cover.jpeg", "cover.webp",
                          "folder.jpg", "folder.png", "folder.jpeg", "folder.webp",
                          "front.jpg", "front.png", "front.jpeg", "front.webp",
                          "AlbumArtwork.png", "AlbumArtwork.jpg", "AlbumArtwork.jpeg",
                          "AlbumArtwork.webp" }

function notify(summary, body, options)
    local args = { "notify-send" }
    for _, option in ipairs(options or {}) do
        table.insert(args, option)
    end
    table.insert(args, summary)
    table.insert(args, body)
    return mp.command_native({ "run", unpack(args) })
end

function notify_media(title, artist, album, thumbnail)
    local body = artist or ""
    if album and album ~= "" then
        body = body ~= "" and (body .. " · " .. album) or album
    end

    local options = {
        "--app-name=Music",
        "--urgency=low",
        "--expire-time=5000",
    }

    if thumbnail and thumbnail ~= "" then
        table.insert(options, "--icon=" .. thumbnail)
    else
        table.insert(options, "--icon=audio-x-generic-symbolic")
    end

    return notify(title, body, options)
end

function file_exists(path)
    local info, _ = utils.file_info(path)
    return info ~= nil
end

function is_url(path)
    return path:match("^%a[%w+.-]*://") ~= nil
end

function find_cover(dir)
    -- make dir an absolute path
    if dir[1] ~= "/" then
        dir = utils.join_path(utils.getcwd(), dir)
    end

    for _, file in ipairs(cover_filenames) do
        local path = utils.join_path(dir, file)
        if file_exists(path) then
            return path
        end
    end

    return nil
end

-- Extract an embedded cover (or the first video frame) into the art cache.
function extract_cover(path)
    local result = mp.command_native({
        name = "subprocess",
        args = { art_script, "file", path },
        capture_stdout = true,
        capture_stderr = true,
        playback_only = false,
    })

    if result and result.status == 0 and result.stdout then
        local cover = result.stdout:match("^([^\r\n]+)")
        if cover and cover ~= "" then
            return cover
        end
    end

    return nil
end

function first_upper(str)
    return (string.gsub(string.gsub(str, "^%l", string.upper), "_%l", string.upper))
end

function notify_current_media()
    local path = mp.get_property_native("path") or ""
    local title = mp.get_property_native("media-title") or path
    local artist, album = "", ""

    local metadata = mp.get_property_native("metadata")
    if metadata then
        function tag(name)
            return metadata[string.upper(name)] or metadata[first_upper(name)] or metadata[name]
        end

        title = tag("title") or title
        artist = tag("artist") or tag("album_artist") or tag("artist_credit") or ""
        album = tag("album") or ""
    end

    local thumbnail = nil
    if path ~= "" and not is_url(path) then
        local dir, _ = utils.split_path(path)
        if dir then
            thumbnail = find_cover(dir)
        end
        if not thumbnail then
            thumbnail = extract_cover(path)
        end
    end

    return notify_media(title, artist, album, thumbnail)
end

mp.register_event("file-loaded", notify_current_media)
