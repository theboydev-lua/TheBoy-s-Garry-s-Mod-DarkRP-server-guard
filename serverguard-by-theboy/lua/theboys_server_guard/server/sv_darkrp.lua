TBSG = TBSG or {}

local commandBuckets = {}
local blacklistedCommands = {}
local allowedSandboxCommands = {
    gm_spawn = true,
    gm_spawnsent = true,
    gm_spawnvehicle = true,
    gm_spawnnpc = true
}

function TBSG.RefreshBlockedConCommands()
    blacklistedCommands = {}

    for _, cmd in ipairs(TBSG.Config.ConCommands.Blacklist or {}) do
        local lowered = string.lower(cmd)
        blacklistedCommands[lowered] = true
    end
end

TBSG.RefreshBlockedConCommands()

local function isBlacklistedCommand(cmd)
    local lowered = string.lower(cmd or "")
    if allowedSandboxCommands[lowered] then return false end

    if blacklistedCommands[lowered] then return true end

    for blocked in pairs(blacklistedCommands) do
        if not allowedSandboxCommands[blocked] and string.find(lowered, blocked, 1, true) then return true end
    end

    return false
end

hook.Add("PlayerCommand", "TBSG_CommandGuard", function(ply, command)
    if not TBSG.Config.ConCommands.Enabled then return end
    if not IsValid(ply) then return end

    if isBlacklistedCommand(command) and not TBSG.IsStaffBypassed(ply) then
        TBSG.Punish(ply, "blocked console command: " .. tostring(command), "BadConCommand")
        return ""
    end

    local id = ply:SteamID64() or ply:SteamID() or ply:EntIndex()
    local bucket = commandBuckets[id] or { started = CurTime(), count = 0 }
    commandBuckets[id] = bucket

    if CurTime() - bucket.started > TBSG.Config.ConCommands.RateWindow then
        bucket.started = CurTime()
        bucket.count = 0
    end

    bucket.count = bucket.count + 1
    if bucket.count > TBSG.Config.ConCommands.MaxPerWindow and not TBSG.IsStaffBypassed(ply) then
        TBSG.Punish(ply, "console command spam", "BadConCommand")
        return ""
    end
end)

hook.Add("canDropMoney", "TBSG_DropMoneyLimit", function(ply, amount)
    if not TBSG.Config.DarkRP.Enabled then return end
    if TBSG.IsStaffBypassed(ply) then return end

    amount = tonumber(amount) or 0
    if amount <= 0 or amount > TBSG.Config.DarkRP.MaxDropMoney then
        TBSG.Punish(ply, "invalid money drop amount: " .. tostring(amount), "DarkRPExploit")
        return false
    end
end)

hook.Add("canWriteCheque", "TBSG_ChequeLimit", function(ply, _, amount)
    if not TBSG.Config.DarkRP.Enabled then return end
    if TBSG.IsStaffBypassed(ply) then return end

    amount = tonumber(amount) or 0
    if amount <= 0 or amount > TBSG.Config.DarkRP.MaxCheque then
        TBSG.Punish(ply, "invalid cheque amount: " .. tostring(amount), "DarkRPExploit")
        return false
    end
end)

hook.Add("playerCanChangeTeam", "TBSG_TeamChangeGuard", function(ply, teamID)
    if not TBSG.Config.DarkRP.Enabled then return end
    if TBSG.IsStaffBypassed(ply) then return end
    if not RPExtraTeams or not RPExtraTeams[teamID] then
        TBSG.Punish(ply, "invalid DarkRP team id: " .. tostring(teamID), "DarkRPExploit")
        return false
    end
end)

hook.Add("canBuyCustomEntity", "TBSG_CustomEntityGuard", function(ply, ent)
    if not TBSG.Config.DarkRP.Enabled then return end
    if TBSG.IsStaffBypassed(ply) then return end
    if not ent or not ent.ent then
        TBSG.Punish(ply, "invalid custom entity purchase", "DarkRPExploit")
        return false
    end
end)

hook.Add("canBuyShipment", "TBSG_ShipmentGuard", function(ply, shipment)
    if not TBSG.Config.DarkRP.Enabled then return end
    if TBSG.IsStaffBypassed(ply) then return end
    if not shipment or not shipment.entity then
        TBSG.Punish(ply, "invalid shipment purchase", "DarkRPExploit")
        return false
    end
end)

hook.Add("onLockpickCompleted", "TBSG_LockpickAudit", function(ply, success, ent)
    if not TBSG.Config.DarkRP.Enabled then return end
    if not success or not IsValid(ply) or TBSG.IsStaffBypassed(ply) then return end
    if not IsValid(ent) or ply:GetPos():DistToSqr(ent:GetPos()) > 250000 then
        TBSG.Punish(ply, "invalid lockpick completion", "DarkRPExploit")
    end
end)

hook.Add("playerGetSalary", "TBSG_SalaryGuard", function(ply)
    if not TBSG.Config.DarkRP.Enabled then return end
    if not IsValid(ply) or TBSG.IsStaffBypassed(ply) then return end

    local state = TBSG.GetState(ply)
    if not state then return end

    local now = CurTime()
    local last = state.darkrp.lastSalary or 0
    state.darkrp.lastSalary = now

    if last > 0 and now - last < TBSG.Config.DarkRP.SalaryCooldown then
        TBSG.Punish(ply, "salary cooldown abuse", "DarkRPExploit")
        return false
    end
end)

hook.Add("PlayerDisconnected", "TBSG_CommandCleanup", function(ply)
    local id = ply:SteamID64() or ply:SteamID() or ply:EntIndex()
    commandBuckets[id] = nil
end)
