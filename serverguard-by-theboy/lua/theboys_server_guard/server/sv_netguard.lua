TBSG = TBSG or {}

local blacklisted = {}

function TBSG.RebuildNetBlacklist()
    blacklisted = {}

    for _, name in ipairs(TBSG.Config.Net.BlacklistedNames or {}) do
        blacklisted[string.lower(name)] = true
    end
end

TBSG.RebuildNetBlacklist()

local function resetWindow(bucket, now)
    bucket.started = now
    bucket.count = 0
    bucket.bytes = 0
    bucket.burst = 0
end

function net.Incoming(len, client)
    local netID = net.ReadHeader()
    local name = util.NetworkIDToString(netID) or ""
    local isInternalBulk = name == "tbsg_screengrab_chunk"

    if IsValid(client) then
        if name == "" then
            TBSG.Punish(client, "unknown net channel id " .. tostring(netID), "NetExploit")
            return
        end

        if blacklisted[string.lower(name)] then
            TBSG.Punish(client, "blacklisted net channel: " .. name, "NetExploit")
            return
        end

        if not TBSG.Config.Net.Enabled then
            local receiver = net.Receivers[string.lower(name)]
            if not receiver then return end

            return receiver((len or 16) - 16, client)
        end

        local bytes = math.ceil((len or 0) / 8)
        local state = TBSG.GetState(client)
        local bucket = state and state.net
        local now = CurTime()

        if isInternalBulk then
            if bytes > TBSG.Config.Net.MaxBytesPerMessage then
                TBSG.Punish(client, "oversized internal net message: " .. bytes .. " bytes", "NetExploit")
                return
            end
        elseif bucket then
            if not bucket.started or now - bucket.started > TBSG.Config.Net.WindowSeconds then
                resetWindow(bucket, now)
            end

            bucket.count = (bucket.count or 0) + 1
            bucket.bytes = (bucket.bytes or 0) + bytes
            bucket.burst = (bucket.burst or 0) + 1

            timer.Simple(0.25, function()
                if bucket then
                    bucket.burst = math.max((bucket.burst or 1) - 1, 0)
                end
            end)

            if bytes > TBSG.Config.Net.MaxBytesPerMessage then
                TBSG.Punish(client, "oversized net message: " .. bytes .. " bytes", "NetExploit")
                return
            end

            if bucket.count > TBSG.Config.Net.MaxMessagesPerWindow or bucket.bytes > TBSG.Config.Net.MaxBytesPerWindow or bucket.burst > TBSG.Config.Net.BurstMessages then
                TBSG.Punish(client, "net spam/rate abuse", "NetExploit")
                return
            end
        end

    end

    if name == "" then return end

    local receiver = net.Receivers[string.lower(name)]
    if not receiver then return end

    return receiver((len or 16) - 16, client)
end

hook.Add("PlayerButtonDown", "TBSG_ButtonRate", function(ply)
    if not TBSG.Config.Net.ButtonSpamGuardEnabled then return end

    local state = TBSG.GetState(ply)
    if not state then return end

    local now = CurTime()
    state.button = state.button or { started = now, count = 0 }
    if now - state.button.started > 1 then
        state.button.started = now
        state.button.count = 0
    end

    state.button.count = state.button.count + 1
    if state.button.count > 120 then
        TBSG.Punish(ply, "button input spam", "NetExploit")
    end
end)

hook.Add("PlayerNoClip", "TBSG_BlockNoClip", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if TBSG.IsStaffBypassed(ply) then return end
    return false
end)

local function shouldLetGamemodeHandleSandbox()
    return DarkRP ~= nil or GAMEMODE and string.find(string.lower(GAMEMODE.Name or ""), "darkrp", 1, true)
end

hook.Add("PlayerSpawnProp", "TBSG_BlockPropSpawn", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    TBSG.Punish(ply, "unauthorized prop spawn attempt", "NetExploit")
    return false
end)

hook.Add("PlayerSpawnSENT", "TBSG_BlockSentSpawn", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    TBSG.Punish(ply, "unauthorized SENT spawn attempt", "NetExploit")
    return false
end)

hook.Add("PlayerSpawnSWEP", "TBSG_BlockSwepSpawn", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    TBSG.Punish(ply, "unauthorized SWEP spawn attempt", "NetExploit")
    return false
end)

hook.Add("PlayerSpawnVehicle", "TBSG_BlockVehicleSpawn", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    TBSG.Punish(ply, "unauthorized vehicle spawn attempt", "NetExploit")
    return false
end)

hook.Add("PlayerSpawnNPC", "TBSG_BlockNpcSpawn", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if TBSG.IsStaffBypassed(ply) then return end
    TBSG.Punish(ply, "unauthorized NPC spawn attempt", "NetExploit")
    return false
end)

hook.Add("PlayerGiveSWEP", "TBSG_BlockGiveSwep", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    TBSG.Punish(ply, "unauthorized give swep attempt", "NetExploit")
    return false
end)

hook.Add("PlayerSpawnEffect", "TBSG_BlockEffects", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    return false
end)

hook.Add("PlayerSpawnRagdoll", "TBSG_BlockRagdolls", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    return false
end)

hook.Add("PlayerSpawnObject", "TBSG_BlockObjects", function(ply)
    if not TBSG.Config.Net.SandboxSpawnGuardEnabled then return end
    if shouldLetGamemodeHandleSandbox() then return end
    if TBSG.IsStaffBypassed(ply) then return end
    return false
end)
