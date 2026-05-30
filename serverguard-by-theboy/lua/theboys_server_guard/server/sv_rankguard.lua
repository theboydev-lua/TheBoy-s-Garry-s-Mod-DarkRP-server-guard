TBSG = TBSG or {}
TBSG.RankGuard = TBSG.RankGuard or {
    known = {},
    allowed = {},
    restoring = false
}

local function sid(ply)
    if not IsValid(ply) then return "unknown" end
    return ply:SteamID64() or ply:SteamID() or tostring(ply:EntIndex())
end

local function cleanGroup(group)
    return string.lower(string.Trim(tostring(group or "")))
end

local function rankConfig()
    TBSG.Config.RankGuard = TBSG.Config.RankGuard or {}
    return TBSG.Config.RankGuard
end

local function isProtectedGroup(group)
    group = cleanGroup(group)
    if group == "" then return false end

    for _, protected in ipairs(rankConfig().ProtectedGroups or {}) do
        if group == cleanGroup(protected) then return true end
    end

    return false
end

local function sourceMatchesToken(source, token)
    source = string.lower(string.Replace(tostring(source or ""), "\\", "/"))
    token = string.lower(string.Replace(string.Trim(tostring(token or "")), "\\", "/"))
    if source == "" or token == "" then return false end

    local pattern = "[^/]+"
    for segment in string.gmatch(source, pattern) do
        if segment == token then return true end
    end

    return false
end

local function captureSourceStack()
    local frames = {}

    for level = 3, 14 do
        local info = debug.getinfo(level, "Sl")
        if not info then break end

        local source = tostring(info.short_src or info.source or "unknown")
        frames[#frames + 1] = string.format("%s:%s", source, tostring(info.currentline or 0))
    end

    return frames
end

local function isAllowedSource(frames)
    for _, frame in ipairs(frames or {}) do
        for _, token in ipairs(rankConfig().AllowedSourceTokens or {}) do
            if sourceMatchesToken(frame, token) then
                return true, token
            end
        end
    end

    return false
end

local function rememberKnownGroup(ply, group)
    if not IsValid(ply) then return end

    group = cleanGroup(group or ply:GetUserGroup())
    if group == "" then group = "user" end

    local id = sid(ply)
    local previous = TBSG.RankGuard.known[id]
    local safe = previous and previous.safe or "user"

    if not isProtectedGroup(group) then
        safe = group
    end

    TBSG.RankGuard.known[id] = {
        current = group,
        safe = safe,
        updated = CurTime()
    }
end

local function writeRankEvidence(message)
    TBSG.Log(message)
    TBSG.WriteEvidence(message)
end

local function markAllowedChange(ply, group)
    local id = sid(ply)
    TBSG.RankGuard.allowed[id] = {
        group = cleanGroup(group),
        expires = CurTime() + 8
    }
end

local function hasRecentAllowedChange(ply, group)
    local allowed = TBSG.RankGuard.allowed[sid(ply)]
    if not allowed then return false end
    if allowed.expires < CurTime() then return false end
    return allowed.group == cleanGroup(group)
end

local PLAYER = FindMetaTable("Player")
local guardSetUserGroup

local function callOriginalSetUserGroup(ply, group, ...)
    if not PLAYER or not PLAYER.TBSG_OriginalSetUserGroup then return end
    return PLAYER.TBSG_OriginalSetUserGroup(ply, group, ...)
end

local function installRankGuardWrapper()
    if not guardSetUserGroup then return end
    if not PLAYER or not PLAYER.SetUserGroup then return end
    if PLAYER.SetUserGroup == guardSetUserGroup then return end

    if not PLAYER.TBSG_RankGuardWrapper or PLAYER.SetUserGroup ~= PLAYER.TBSG_RankGuardWrapper then
        PLAYER.TBSG_OriginalSetUserGroup = PLAYER.SetUserGroup
    end

    PLAYER.SetUserGroup = guardSetUserGroup
    PLAYER.TBSG_RankGuardWrapper = guardSetUserGroup
end

if PLAYER and PLAYER.SetUserGroup then
    guardSetUserGroup = function(self, group, ...)
        local wanted = cleanGroup(group)
        local cfg = rankConfig()

        if not cfg.Enabled or TBSG.RankGuard.restoring or not isProtectedGroup(wanted) then
            local result = callOriginalSetUserGroup(self, group, ...)
            rememberKnownGroup(self, wanted)
            return result
        end

        local frames = captureSourceStack()
        local allowed, token = isAllowedSource(frames)
        if allowed then
            markAllowedChange(self, wanted)
            local result = callOriginalSetUserGroup(self, group, ...)
            rememberKnownGroup(self, wanted)
            writeRankEvidence(string.format(
                "RankGuard allowed protected rank: %s (%s) -> %s via %s",
                IsValid(self) and self:Nick() or "unknown",
                sid(self),
                wanted,
                tostring(token)
            ))
            return result
        end

        writeRankEvidence(string.format(
            "RankGuard blocked protected rank: %s (%s) -> %s source=%s",
            IsValid(self) and self:Nick() or "unknown",
            sid(self),
            wanted,
            table.concat(frames, " > ")
        ))

        return false
    end

    installRankGuardWrapper()
end

local function auditPlayerRank(ply)
    if not IsValid(ply) then return end

    local cfg = rankConfig()
    if not cfg.Enabled then
        rememberKnownGroup(ply)
        return
    end

    local current = cleanGroup(ply:GetUserGroup())
    if current == "" then current = "user" end

    local known = TBSG.RankGuard.known[sid(ply)]
    if not known then
        rememberKnownGroup(ply, current)
        return
    end

    if current == known.current then return end

    if isProtectedGroup(current) and not hasRecentAllowedChange(ply, current) then
        local restore = cleanGroup(known.safe)
        if restore == "" or isProtectedGroup(restore) then restore = "user" end

        writeRankEvidence(string.format(
            "RankGuard audit reverted unauthorized protected rank: %s (%s) %s -> %s",
            ply:Nick(),
            sid(ply),
            current,
            restore
        ))

        if cfg.RestoreUnauthorized and PLAYER and PLAYER.TBSG_OriginalSetUserGroup then
            TBSG.RankGuard.restoring = true
            callOriginalSetUserGroup(ply, restore)
            TBSG.RankGuard.restoring = false
            rememberKnownGroup(ply, restore)
        end

        return
    end

    rememberKnownGroup(ply, current)
end

hook.Add("PlayerInitialSpawn", "TBSG_RankGuardInitial", function(ply)
    rememberKnownGroup(ply)

    timer.Simple(1, function()
        if IsValid(ply) then
            rememberKnownGroup(ply)
        end
    end)
end)

hook.Add("PlayerDisconnected", "TBSG_RankGuardCleanup", function(ply)
    local id = sid(ply)
    TBSG.RankGuard.known[id] = nil
    TBSG.RankGuard.allowed[id] = nil
end)

timer.Create("TBSG_RankGuardAudit", 3, 0, function()
    installRankGuardWrapper()

    for _, ply in ipairs(player.GetHumans()) do
        auditPlayerRank(ply)
    end
end)

timer.Simple(0, function()
    for _, ply in ipairs(player.GetHumans()) do
        rememberKnownGroup(ply)
    end
end)
