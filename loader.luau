--[[
    ATHENA — Universal Hub · Loader
    ---------------------------------------------------------------
    Paste this one line into your executor:

        loadstring(game:HttpGet("https://raw.githubusercontent.com/Zaymadkid/athena-hub/main/loader.luau"))()

    The loader always downloads the latest version from GitHub, so you never
    have to copy or paste the full script again.
]]

local SCRIPT_URL = "https://raw.githubusercontent.com/Zaymadkid/athena-hub/main/athena.luau"

local function fetch(url)
    local stamped = url .. (url:find("?") and "&" or "?") .. "t=" .. tostring(os.time())
    local ok, res = pcall(function()
        return request({ Url = stamped, Method = "GET" })
    end)
    if ok then
        if type(res) == "table" and type(res.Body) == "string" and #res.Body > 500 then
            return res.Body
        elseif type(res) == "string" and #res > 500 then
            return res
        end
    end
    local ok2, body = pcall(function()
        return game:HttpGet(stamped, true)
    end)
    if ok2 and type(body) == "string" and #body > 500 then
        return body
    end
    return nil
end

local body = fetch(SCRIPT_URL)
if not body then
    warn("[ATHENA] Could not download the hub. Check your internet connection and try again.")
    return
end

local fn, err = loadstring(body, "AthenaHub")
if not fn then
    warn("[ATHENA] Failed to load the hub: " .. tostring(err))
    return
end

local ok, runErr = pcall(fn)
if not ok then
    warn("[ATHENA] Runtime error: " .. tostring(runErr))
end
