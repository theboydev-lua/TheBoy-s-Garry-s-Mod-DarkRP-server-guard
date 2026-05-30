TBSG = TBSG or {}

local scanResults = {}

local function hasLuaExtension(path)
    path = string.lower(path or "")
    return string.sub(path, -4) == ".lua"
end

local function isIgnoredPath(path)
    local lowered = string.lower(path or "")

    for _, ignore in ipairs(TBSG.Config.Integrity.IgnorePaths or {}) do
        ignore = string.lower(ignore or "")
        if ignore ~= "" and string.find(lowered, ignore, 1, true) then
            return true
        end
    end

    return false
end

local function listLuaFiles(base, out, depth)
    if #out >= TBSG.Config.Integrity.MaxFiles then return end
    if depth > 8 then return end

    local files, dirs = file.Find(base .. "/*", "GAME")

    for _, name in ipairs(files or {}) do
        if #out >= TBSG.Config.Integrity.MaxFiles then return end

        local path = base .. "/" .. name
        if hasLuaExtension(path) and not isIgnoredPath(path) then
            out[#out + 1] = path
        end
    end

    for _, dir in ipairs(dirs or {}) do
        if dir ~= "." and dir ~= ".." then
            listLuaFiles(base .. "/" .. dir, out, depth + 1)
        end
    end
end

local function scoreFile(path, body)
    local hits = {}
    local score = 0
    local lowered = string.lower(body)

    for _, token in ipairs(TBSG.Config.Integrity.SuspiciousTokens or {}) do
        local tokenLower = string.lower(token)
        if tokenLower ~= "" and string.find(lowered, tokenLower, 1, true) then
            hits[#hits + 1] = token
            score = score + 1
        end
    end

    local highRisk =
        (string.find(lowered, "net.receive", 1, true) and (string.find(lowered, "runstring", 1, true) or string.find(lowered, "compilestring", 1, true))) or
        (string.find(lowered, "http.fetch", 1, true) and (string.find(lowered, "runstring", 1, true) or string.find(lowered, "compilestring", 1, true))) or
        (string.find(lowered, "broadcastlua", 1, true) or string.find(lowered, "sendlua", 1, true))

    return score, hits, highRisk
end

function TBSG.RunIntegrityScan()
    if not TBSG.Config.Integrity.Enabled then return {} end

    local files = {}
    local bases = {
        "lua",
        "addons"
    }

    for _, base in ipairs(bases) do
        listLuaFiles(base, files, 0)
    end

    scanResults = {}

    for _, path in ipairs(files) do
        local body = file.Read(path, "GAME")
        if body and #body <= TBSG.Config.Integrity.MaxBytesPerFile then
            local score, hits, highRisk = scoreFile(path, body)
            if score >= 3 or highRisk then
                local severity = highRisk and "high" or "medium"
                local result = {
                    path = path,
                    severity = severity,
                    hits = hits
                }

                scanResults[#scanResults + 1] = result
                TBSG.Log(string.format("Integrity %s risk: %s hits=%s", severity, path, table.concat(hits, ",")))
                TBSG.WriteEvidence(string.format("integrity severity=%s path=%s hits=%s", severity, path, table.concat(hits, ",")))
            end
        end
    end

    TBSG.Log("Integrity scan completed. Files scanned=" .. tostring(#files) .. " findings=" .. tostring(#scanResults))
    return scanResults
end

function TBSG.GetIntegrityResults()
    return scanResults
end

hook.Add("Initialize", "TBSG_IntegrityStartupScan", function()
    if not TBSG.Config.Integrity.ScanOnStartup then return end

    timer.Simple(5, function()
        TBSG.RunIntegrityScan()
    end)
end)

concommand.Add("tbsg_scan_integrity", function(ply)
    if IsValid(ply) and not TBSG.HasPermission(ply, "integrity") then
        TBSG.Punish(ply, "unauthorized integrity scan command", "BadConCommand")
        return
    end

    TBSG.RunIntegrityScan()
end)
