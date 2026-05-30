TBSG = TBSG or {}

TBSG.ConfigFile = "theboys_server_guard/config.txt"
TBSG.ConfigSchema = {
    { path = "Language", kind = "choice", choices = { english = true, turkish = true, french = true, russian = true, spanish = true } },
    { path = "Prefix", kind = "string", maxLength = 32 },
    { path = "LogToFile", kind = "bool" },
    { path = "LogFile", kind = "path", maxLength = 96 },
    { path = "BanMinutes", kind = "number", min = 0, max = 5256000, round = true },
    { path = "Evidence.Enabled", kind = "bool" },
    { path = "Evidence.File", kind = "path", maxLength = 96 },
    { path = "Evidence.AutoPunishScore", kind = "number", min = 20, max = 500, round = true },
    { path = "Evidence.ScoreDecayInterval", kind = "number", min = 5, max = 300, round = true },
    { path = "Evidence.ScoreDecayAmount", kind = "number", min = 1, max = 100, round = true },

    { path = "Punishments.CheatDetected", kind = "choice", choices = { none = true, kick = true, ban = true } },
    { path = "Punishments.NetExploit", kind = "choice", choices = { none = true, kick = true, ban = true } },
    { path = "Punishments.SpeedHack", kind = "choice", choices = { none = true, kick = true, ban = true } },
    { path = "Punishments.BadConCommand", kind = "choice", choices = { none = true, kick = true, ban = true } },
    { path = "Punishments.DarkRPExploit", kind = "choice", choices = { none = true, kick = true, ban = true } },

    { path = "Net.Enabled", kind = "bool" },
    { path = "Net.SandboxSpawnGuardEnabled", kind = "bool" },
    { path = "Net.ButtonSpamGuardEnabled", kind = "bool" },
    { path = "Net.MaxBytesPerMessage", kind = "number", min = 512, max = 65535, round = true },
    { path = "Net.WindowSeconds", kind = "number", min = 1, max = 10 },
    { path = "Net.MaxMessagesPerWindow", kind = "number", min = 5, max = 500, round = true },
    { path = "Net.MaxBytesPerWindow", kind = "number", min = 2048, max = 500000, round = true },
    { path = "Net.BurstMessages", kind = "number", min = 3, max = 80, round = true },
    { path = "Net.BlacklistedNames", kind = "list", maxItems = 256, maxLength = 64 },

    { path = "Movement.Enabled", kind = "bool" },
    { path = "Movement.DamageGuardEnabled", kind = "bool" },
    { path = "Movement.WeaponPickupGuardEnabled", kind = "bool" },
    { path = "Movement.CheckInterval", kind = "number", min = 0.1, max = 2 },
    { path = "Movement.MaxSpeedMultiplier", kind = "number", min = 1, max = 8 },
    { path = "Movement.MaxVerticalVelocity", kind = "number", min = 200, max = 5000, round = true },
    { path = "Movement.ViolationsBeforeAction", kind = "number", min = 1, max = 50, round = true },

    { path = "ClientProbe.Enabled", kind = "bool" },
    { path = "ClientProbe.Interval", kind = "number", min = 5, max = 180, round = true },
    { path = "ClientProbe.MaxMissedReplies", kind = "number", min = 1, max = 12, round = true },
    { path = "ClientProbe.SuspiciousHookTokens", kind = "list", maxItems = 128, maxLength = 48 },
    { path = "ClientProbe.SuspiciousConCommands", kind = "list", maxItems = 128, maxLength = 64 },
    { path = "ClientProbe.KnownGlobals", kind = "list", maxItems = 256, maxLength = 64 },
    { path = "ClientProbe.BadConVars", kind = "list", maxItems = 64, maxLength = 64 },

    { path = "AimGuard.Enabled", kind = "bool" },
    { path = "AimGuard.SnapAngle", kind = "number", min = 8, max = 180 },
    { path = "AimGuard.SnapWindow", kind = "number", min = 0.05, max = 1 },
    { path = "AimGuard.TraceDistance", kind = "number", min = 1000, max = 50000, round = true },
    { path = "AimGuard.Score", kind = "number", min = 1, max = 200, round = true },
    { path = "AimGuard.RequireAttack", kind = "bool" },

    { path = "ConCommands.Enabled", kind = "bool" },
    { path = "ConCommands.RateWindow", kind = "number", min = 0.25, max = 10 },
    { path = "ConCommands.MaxPerWindow", kind = "number", min = 2, max = 120, round = true },
    { path = "ConCommands.Blacklist", kind = "list", maxItems = 256, maxLength = 64 },

    { path = "DarkRP.Enabled", kind = "bool" },
    { path = "DarkRP.SalaryCooldown", kind = "number", min = 5, max = 3600, round = true },
    { path = "DarkRP.MaxDropMoney", kind = "number", min = 1, max = 100000000, round = true },
    { path = "DarkRP.MaxCheque", kind = "number", min = 1, max = 100000000, round = true },

    { path = "EntityGuard.Enabled", kind = "bool" },
    { path = "EntityGuard.MaxPropsPerMinute", kind = "number", min = 1, max = 300, round = true },
    { path = "EntityGuard.MaxEntitiesPerMinute", kind = "number", min = 1, max = 500, round = true },
    { path = "EntityGuard.BlockToolgunForNonStaff", kind = "bool" },
    { path = "EntityGuard.BlockPhysgunForNonStaff", kind = "bool" },
    { path = "EntityGuard.BlockPropertyMenuForNonStaff", kind = "bool" },
    { path = "EntityGuard.BlockExplosiveEntities", kind = "bool" },
    { path = "EntityGuard.PropProtectionEnabled", kind = "bool" },
    { path = "EntityGuard.GivePhysgunToPlayers", kind = "bool" },
    { path = "EntityGuard.BlockPropsInsidePlayers", kind = "bool" },
    { path = "EntityGuard.FreezePhysgunDroppedProps", kind = "bool" },
    { path = "EntityGuard.GhostHeldProps", kind = "bool" },
    { path = "EntityGuard.GhostHeldPropAlpha", kind = "number", min = 20, max = 255, round = true },
    { path = "EntityGuard.GhostHeldPropColor", kind = "string", maxLength = 32 },
    { path = "EntityGuard.BlockedPropModels", kind = "list", maxItems = 256, maxLength = 160 },
    { path = "EntityGuard.ExplosiveClasses", kind = "list", maxItems = 128, maxLength = 80 },

    { path = "Hardening.EnforceServerConVars", kind = "bool" },
    { path = "Hardening.BlockLuaUploadNames", kind = "bool" },
    { path = "Hardening.BlockForbiddenChatMessages", kind = "bool" },
    { path = "Hardening.ForbiddenNameTokens", kind = "list", maxItems = 128, maxLength = 64 },
    { path = "Hardening.ForbiddenChatMessages", kind = "list", maxItems = 128, maxLength = 96 },

    { path = "Integrity.Enabled", kind = "bool" },
    { path = "Integrity.ScanOnStartup", kind = "bool" },
    { path = "Integrity.MaxFiles", kind = "number", min = 50, max = 20000, round = true },
    { path = "Integrity.MaxBytesPerFile", kind = "number", min = 8192, max = 2097152, round = true },
    { path = "Integrity.IgnorePaths", kind = "list", maxItems = 128, maxLength = 160 },
    { path = "Integrity.SuspiciousTokens", kind = "list", maxItems = 256, maxLength = 96 },

    { path = "ScreenGrab.Enabled", kind = "bool" },
    { path = "ScreenGrab.Quality", kind = "number", min = 35, max = 95, round = true },
    { path = "ScreenGrab.Cooldown", kind = "number", min = 5, max = 300, round = true },
    { path = "ScreenGrab.MaxBytes", kind = "number", min = 100000, max = 3000000, round = true },
    { path = "ScreenGrab.ChunkSize", kind = "number", min = 8000, max = 60000, round = true },
    { path = "ScreenGrab.NotifyTarget", kind = "bool" },
    { path = "ScreenGrab.BlackScreenDetection", kind = "bool" },
    { path = "ScreenGrab.BlackScreenBrightness", kind = "number", min = 0, max = 40, round = true },
    { path = "ScreenGrab.BlackScreenScore", kind = "number", min = 1, max = 200, round = true },
    { path = "ScreenGrab.SavePath", kind = "path", maxLength = 96 },

    { path = "RankGuard.Enabled", kind = "bool" },
    { path = "RankGuard.RestoreUnauthorized", kind = "bool" },
    { path = "RankGuard.ProtectedGroups", kind = "list", maxItems = 32, maxLength = 48 },
    { path = "RankGuard.AllowedSourceTokens", kind = "list", maxItems = 64, maxLength = 48 },

    { path = "Performance.Enabled", kind = "bool" },
    { path = "Performance.ClientFpsBoost", kind = "bool" },
    { path = "Performance.AggressiveClient", kind = "bool" },
    { path = "Performance.ApplyInterval", kind = "number", min = 15, max = 600, round = true },
    { path = "Performance.ClearClientDecals", kind = "bool" },
    { path = "Performance.DisableClientShadows", kind = "bool" },
    { path = "Performance.DisableClientGibs", kind = "bool" },
    { path = "Performance.DisableClientRagdolls", kind = "bool" },
    { path = "Performance.MaxClientRagdolls", kind = "number", min = 0, max = 64, round = true },
    { path = "Performance.ServerCleanup", kind = "bool" },
    { path = "Performance.CleanupInterval", kind = "number", min = 10, max = 600, round = true },
    { path = "Performance.RemoveRagdollsAfter", kind = "number", min = 5, max = 600, round = true },
    { path = "Performance.RemoveDroppedWeaponsAfter", kind = "number", min = 10, max = 1800, round = true },
    { path = "Performance.MaxServerRagdolls", kind = "number", min = 0, max = 256, round = true },
    { path = "Performance.MaxDroppedWeapons", kind = "number", min = 0, max = 512, round = true },

    { path = "Access.PermissionLines", kind = "list", maxItems = 128, maxLength = 128 },

    { path = "StaffBypass.enabled", kind = "bool" },
    { path = "StaffBypass.groups", kind = "set", maxItems = 64, maxLength = 48 }
}

local function deepCopy(value)
    if type(value) ~= "table" then return value end

    local out = {}
    for k, v in pairs(value) do
        out[k] = deepCopy(v)
    end

    return out
end

local function getPath(tbl, path)
    local current = tbl
    for part in string.gmatch(path, "[^%.]+") do
        if type(current) ~= "table" then return nil end
        current = current[part]
    end

    return current
end

local function setPath(tbl, path, value)
    local current = tbl
    local parts = {}
    for part in string.gmatch(path, "[^%.]+") do
        parts[#parts + 1] = part
    end

    for i = 1, #parts - 1 do
        current[parts[i]] = current[parts[i]] or {}
        current = current[parts[i]]
    end

    current[parts[#parts]] = value
end

local function cleanString(value, maxLength)
    value = string.Trim(tostring(value or ""))
    value = string.gsub(value, "[\r\n\t]", "")
    if value == "" then return nil end
    return string.Left(value, maxLength or 64)
end

local function cleanValue(rule, value)
    if rule.kind == "bool" then
        return value == true
    end

    if rule.kind == "number" then
        local num = tonumber(value)
        if not num then return nil end
        num = math.Clamp(num, rule.min, rule.max)
        if rule.round then num = math.floor(num + 0.5) end
        return num
    end

    if rule.kind == "choice" then
        value = string.lower(tostring(value or ""))
        if not rule.choices[value] then return nil end
        return value
    end

    if rule.kind == "string" then
        return cleanString(value, rule.maxLength)
    end

    if rule.kind == "path" then
        local path = cleanString(value, rule.maxLength)
        if not path then return nil end

        path = string.Replace(path, "\\", "/")
        path = string.gsub(path, "%.%.", "")
        path = string.gsub(path, "^/+", "")
        path = string.gsub(path, "[^%w_/%-%.]", "_")
        path = string.gsub(path, "^/+", "")
        path = string.gsub(path, "/+$", "")

        if path == "" then return nil end
        return path
    end

    if rule.kind == "list" then
        if type(value) ~= "table" then return nil end

        local seen = {}
        local out = {}
        for _, raw in ipairs(value) do
            local item = cleanString(raw, rule.maxLength)
            local key = item and string.lower(item)
            if item and not seen[key] then
                seen[key] = true
                out[#out + 1] = item
            end

            if #out >= rule.maxItems then break end
        end

        return out
    end

    if rule.kind == "set" then
        if type(value) ~= "table" then return nil end

        local out = {}
        local count = 0

        for key, raw in pairs(value) do
            local item = cleanString(isnumber(key) and raw or key, rule.maxLength)
            if item then
                out[string.lower(item)] = true
                count = count + 1
            end

            if count >= rule.maxItems then break end
        end

        return out
    end
end

function TBSG.SanitizeConfig(incoming)
    local clean = deepCopy(TBSG.Config)
    if type(incoming) ~= "table" then return clean end

    for _, rule in ipairs(TBSG.ConfigSchema) do
        local raw = getPath(incoming, rule.path)
        if raw ~= nil then
            local value = cleanValue(rule, raw)
            if value ~= nil then
                setPath(clean, rule.path, value)
            end
        end
    end

    return clean
end

function TBSG.ExportEditableConfig()
    return TBSG.SanitizeConfig(TBSG.Config)
end

function TBSG.ExportConfigFor(ply)
    local clean = TBSG.ExportEditableConfig()
    if TBSG.CanSaveConfig(ply) then return clean end

    local out = {}

    if TBSG.CanUseScreenGrab(ply) then
        out.ScreenGrab = deepCopy(clean.ScreenGrab)
    end

    return out
end

function TBSG.SaveConfig()
    file.CreateDir("theboys_server_guard")
    file.Write(TBSG.ConfigFile, util.TableToJSON(TBSG.ExportEditableConfig(), true))
end

function TBSG.ApplyConfig(config, save)
    TBSG.Config = TBSG.SanitizeConfig(config)

    if timer.Exists("TBSG_ClientProbe") then
        timer.Adjust("TBSG_ClientProbe", TBSG.Config.ClientProbe.Interval, 0)
    end

    if TBSG.RebuildNetBlacklist then TBSG.RebuildNetBlacklist() end
    if TBSG.RefreshBlockedConCommands then TBSG.RefreshBlockedConCommands() end
    if TBSG.RebuildEntityGuardLists then
        TBSG.RebuildEntityGuardLists()
    elseif TBSG.RebuildExplosiveClassList then
        TBSG.RebuildExplosiveClassList()
    end

    if timer.Exists("TBSG_EvidenceDecay") then
        timer.Adjust("TBSG_EvidenceDecay", TBSG.Config.Evidence.ScoreDecayInterval, 0)
    end

    if TBSG.RefreshPerformanceTimers then TBSG.RefreshPerformanceTimers() end
    if TBSG.BroadcastPerformanceConfig then TBSG.BroadcastPerformanceConfig() end

    if save then TBSG.SaveConfig() end
end

function TBSG.LoadConfig()
    if not file.Exists(TBSG.ConfigFile, "DATA") then
        TBSG.SaveConfig()
        return
    end

    local raw = file.Read(TBSG.ConfigFile, "DATA") or ""
    local decoded = util.JSONToTable(raw)
    if type(decoded) ~= "table" then
        if TBSG.Log then
            TBSG.Log("Config file is invalid JSON; using defaults")
        else
            print("[TBSG] Config file is invalid JSON; using defaults")
        end
        return
    end

    TBSG.ApplyConfig(decoded, false)
end

function TBSG.SendConfig(ply, focusTab)
    if not TBSG.CanOpenConfig(ply) then return end

    net.Start("tbsg_config_sync")
        net.WriteUInt(#TBSG.ConfigSchema, 9)
        for _, rule in ipairs(TBSG.ConfigSchema) do
            net.WriteString(rule.path)
            net.WriteString(rule.kind)
            net.WriteFloat(rule.min or 0)
            net.WriteFloat(rule.max or 0)
        end
        net.WriteTable(TBSG.ExportConfigFor(ply))
        net.WriteTable(TBSG.GetClientPermissions(ply))
        net.WriteString(focusTab or "")
    net.Send(ply)
end

util.AddNetworkString("tbsg_config_request")
util.AddNetworkString("tbsg_config_sync")
util.AddNetworkString("tbsg_config_save")
util.AddNetworkString("tbsg_config_notice")

TBSG.LoadConfig()

net.Receive("tbsg_config_request", function(_, ply)
    if not TBSG.CanOpenConfig(ply) then
        TBSG.Punish(ply, "unauthorized config menu request", "NetExploit")
        return
    end

    TBSG.SendConfig(ply)
end)

net.Receive("tbsg_config_save", function(len, ply)
    if not TBSG.CanSaveConfig(ply) then
        TBSG.Punish(ply, "unauthorized config save attempt", "NetExploit")
        return
    end

    if len > 131072 then
        TBSG.Punish(ply, "oversized config payload", "NetExploit")
        return
    end

    local state = TBSG.GetState(ply)
    if state then
        state.configLastSave = state.configLastSave or 0
        if CurTime() - state.configLastSave < 2 then
            return
        end
        state.configLastSave = CurTime()
    end

    local incoming = net.ReadTable()
    TBSG.ApplyConfig(incoming, true)
    TBSG.Log(string.format("Config saved by %s (%s)", ply:Nick(), ply:SteamID()))

    net.Start("tbsg_config_notice")
        net.WriteBool(true)
        net.WriteString("Config saved and applied.")
    net.Send(ply)

    TBSG.SendConfig(ply)
end)

concommand.Add("tbsg_config", function(ply)
    if not TBSG.CanOpenConfig(ply) then
        if IsValid(ply) then
            TBSG.Punish(ply, "unauthorized config console command", "BadConCommand")
        end
        return
    end

    ply:ConCommand("tbsg_config_open")
end)
