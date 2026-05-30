TBSG = TBSG or {}
TBSG.State = TBSG.State or {}

util.AddNetworkString("tbsg_probe")
util.AddNetworkString("tbsg_probe_result")

local function sid(ply)
    return IsValid(ply) and (ply:SteamID() or ply:Nick()) or "unknown"
end

function TBSG.Log(message)
    local line = string.format("%s %s", TBSG.Config.Prefix, message)
    print(line)

    if TBSG.Config.LogToFile then
        file.CreateDir("theboys_server_guard")
        file.Append(TBSG.Config.LogFile, os.date("[%Y-%m-%d %H:%M:%S] ") .. message .. "\n")
    end
end

function TBSG.GetState(ply)
    if not IsValid(ply) then return nil end

    local id = ply:SteamID64() or ply:SteamID() or ply:EntIndex()
    TBSG.State[id] = TBSG.State[id] or {
        net = {},
        cmd = {},
        move = { violations = 0, lastCheck = 0 },
        probe = { token = "", missed = 0, last = 0 },
        darkrp = {},
        score = 0,
        flags = {}
    }

    return TBSG.State[id]
end

function TBSG.WriteEvidence(message)
    if not TBSG.Config.Evidence.Enabled then return end

    file.CreateDir("theboys_server_guard")
    file.Append(TBSG.Config.Evidence.File, os.date("[%Y-%m-%d %H:%M:%S] ") .. message .. "\n")
end

function TBSG.Flag(ply, code, reason, score, punishKind)
    if not IsValid(ply) then return end

    local state = TBSG.GetState(ply)
    if not state then return end

    score = tonumber(score) or 0
    state.score = math.max((state.score or 0) + score, 0)
    state.flags[code] = (state.flags[code] or 0) + 1

    local message = string.format(
        "%s (%s) code=%s score=%d total=%d count=%d reason=%s",
        ply:Nick(),
        sid(ply),
        tostring(code),
        score,
        state.score,
        state.flags[code],
        tostring(reason)
    )

    TBSG.Log("Flag: " .. message)
    TBSG.WriteEvidence(message)

    if state.score >= TBSG.Config.Evidence.AutoPunishScore then
        TBSG.Punish(ply, "evidence score threshold: " .. tostring(reason), punishKind or "CheatDetected")
    end
end

function TBSG.Punish(ply, reason, kind)
    if not IsValid(ply) then return end
    if TBSG.IsStaffBypassed(ply) then
        TBSG.Log(string.format("Staff bypass: %s (%s) reason=%s", ply:Nick(), sid(ply), reason))
        return
    end

    local action = TBSG.Config.Punishments[kind or "CheatDetected"] or "kick"
    TBSG.Log(string.format("%s (%s) action=%s reason=%s", ply:Nick(), sid(ply), action, reason))

    if action == "ban" then
        ply:Ban(TBSG.Config.BanMinutes, false)
        ply:Kick("Anti-cheat: " .. reason)
    elseif action == "kick" then
        ply:Kick("Anti-cheat: " .. reason)
    end
end

hook.Add("PlayerDisconnected", "TBSG_Cleanup", function(ply)
    local id = ply:SteamID64() or ply:SteamID() or ply:EntIndex()
    TBSG.State[id] = nil
end)

hook.Add("PlayerInitialSpawn", "TBSG_PlayerInit", function(ply)
    TBSG.GetState(ply)
    TBSG.Log(string.format("Joined: %s (%s)", ply:Nick(), sid(ply)))
end)

hook.Add("PlayerAuthed", "TBSG_PlayerAuthed", function(ply, steamID)
    if steamID == "BOT" then return end
    TBSG.Log(string.format("Authed: %s (%s)", ply:Nick(), steamID))
end)

timer.Create("TBSG_EvidenceDecay", TBSG.Config.Evidence.ScoreDecayInterval, 0, function()
    for _, ply in ipairs(player.GetHumans()) do
        local state = TBSG.GetState(ply)
        if state then
            state.score = math.max((state.score or 0) - TBSG.Config.Evidence.ScoreDecayAmount, 0)
        end
    end
end)

timer.Create("TBSG_ClientProbe", TBSG.Config.ClientProbe.Interval, 0, function()
    if not TBSG.Config.ClientProbe.Enabled then return end

    for _, ply in ipairs(player.GetHumans()) do
        if IsValid(ply) and not TBSG.IsStaffBypassed(ply) then
            local state = TBSG.GetState(ply)
            if state then
                state.probe.missed = state.probe.missed + 1

                if state.probe.missed > TBSG.Config.ClientProbe.MaxMissedReplies then
                    TBSG.Punish(ply, "client probe timeout", "CheatDetected")
                else
                    state.probe.token = util.CRC(tostring(CurTime()) .. ply:SteamID64() .. math.random(1, 999999))
                    state.probe.last = CurTime()

                    net.Start("tbsg_probe")
                        net.WriteString(state.probe.token)
                        net.WriteTable(TBSG.Config.ClientProbe.KnownGlobals)
                        net.WriteTable(TBSG.Config.ClientProbe.BadConVars)
                        net.WriteTable(TBSG.Config.ClientProbe.SuspiciousHookTokens or {})
                        net.WriteTable(TBSG.Config.ClientProbe.SuspiciousConCommands or {})
                    net.Send(ply)
                end
            end
        end
    end
end)

net.Receive("tbsg_probe_result", function(_, ply)
    local state = TBSG.GetState(ply)
    if not state then return end

    local token = net.ReadString()
    local flags = net.ReadTable() or {}

    if token ~= state.probe.token then
        TBSG.Punish(ply, "invalid client probe token", "CheatDetected")
        return
    end

    state.probe.missed = 0

    if #flags > 0 then
        TBSG.Punish(ply, "client indicators: " .. table.concat(flags, ", "), "CheatDetected")
    end
end)

hook.Add("PlayerSay", "TBSG_ChatCommands", function(ply, text)
    if not TBSG.Config.Hardening.BlockForbiddenChatMessages then return end

    local lowered = string.lower(text or "")

    for _, token in ipairs(TBSG.Config.Hardening.ForbiddenChatMessages or {}) do
        token = string.lower(token or "")
        if token ~= "" and string.find(lowered, token, 1, true) then
            TBSG.Punish(ply, "forbidden chat message token: " .. token, "BadConCommand")
            return ""
        end
    end
end)
