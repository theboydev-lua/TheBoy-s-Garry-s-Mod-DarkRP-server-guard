TBSG = TBSG or {}

util.AddNetworkString("tbsg_performance_config")

local tracked = {}

local function markEntity(ent)
    if not IsValid(ent) then return end
    tracked[ent] = CurTime()
end

hook.Add("OnEntityCreated", "TBSG_PerformanceTrackEntity", function(ent)
    timer.Simple(0, function()
        if not IsValid(ent) then return end

        local class = string.lower(ent:GetClass() or "")
        if class == "prop_ragdoll" or ent:IsWeapon() or string.find(class, "gib", 1, true) then
            markEntity(ent)
        end
    end)
end)

local function exportClientConfig()
    local cfg = TBSG.Config.Performance or {}
    return {
        Enabled = cfg.Enabled == true,
        ClientFpsBoost = cfg.ClientFpsBoost == true,
        AggressiveClient = cfg.AggressiveClient == true,
        ApplyInterval = cfg.ApplyInterval or 60,
        ClearClientDecals = cfg.ClearClientDecals == true,
        DisableClientShadows = cfg.DisableClientShadows == true,
        DisableClientGibs = cfg.DisableClientGibs == true,
        DisableClientRagdolls = cfg.DisableClientRagdolls == true,
        MaxClientRagdolls = cfg.MaxClientRagdolls or 8
    }
end

local function isDroppedWeapon(ent)
    if not IsValid(ent) or not ent:IsWeapon() then return false end
    if IsValid(ent:GetOwner()) then return false end
    if IsValid(ent:GetParent()) then return false end
    return true
end

function TBSG.SendPerformanceConfig(ply)
    if not IsValid(ply) then return end

    net.Start("tbsg_performance_config")
        net.WriteTable(exportClientConfig())
    net.Send(ply)
end

function TBSG.BroadcastPerformanceConfig()
    for _, ply in ipairs(player.GetHumans()) do
        TBSG.SendPerformanceConfig(ply)
    end
end

local function removeOldOrOverflow(className, maxCount, maxAge)
    local items = {}
    local now = CurTime()

    for _, ent in ipairs(ents.GetAll()) do
        if IsValid(ent) then
            local class = string.lower(ent:GetClass() or "")
            local matches = class == className or (className == "weapon" and isDroppedWeapon(ent)) or (className == "gib" and string.find(class, "gib", 1, true))
            if matches then
                local age = now - (tracked[ent] or now)
                items[#items + 1] = { ent = ent, age = age }
            end
        end
    end

    table.sort(items, function(a, b) return a.age > b.age end)

    local removed = 0
    for i, item in ipairs(items) do
        if IsValid(item.ent) and (item.age >= maxAge or (maxCount >= 0 and i > maxCount)) then
            item.ent:Remove()
            removed = removed + 1
        end
    end

    return removed
end

local function runCleanup()
    local cfg = TBSG.Config.Performance or {}
    if not cfg.Enabled or not cfg.ServerCleanup then return end

    local removed = 0
    removed = removed + removeOldOrOverflow("prop_ragdoll", cfg.MaxServerRagdolls or 16, cfg.RemoveRagdollsAfter or 25)
    removed = removed + removeOldOrOverflow("weapon", cfg.MaxDroppedWeapons or 60, cfg.RemoveDroppedWeaponsAfter or 120)
    removed = removed + removeOldOrOverflow("gib", 0, cfg.RemoveRagdollsAfter or 25)

    for ent in pairs(tracked) do
        if not IsValid(ent) then tracked[ent] = nil end
    end

    if removed > 0 then
        TBSG.Log("Performance cleanup removed " .. removed .. " temporary entity(s)")
    end
end

function TBSG.RefreshPerformanceTimers()
    timer.Remove("TBSG_PerformanceCleanup")

    local cfg = TBSG.Config.Performance or {}
    if not cfg.Enabled or not cfg.ServerCleanup then return end

    timer.Create("TBSG_PerformanceCleanup", math.Clamp(tonumber(cfg.CleanupInterval) or 45, 10, 600), 0, runCleanup)
end

hook.Add("PlayerInitialSpawn", "TBSG_PerformanceSendConfig", function(ply)
    timer.Simple(5, function()
        if IsValid(ply) then TBSG.SendPerformanceConfig(ply) end
    end)
end)

timer.Simple(1, function()
    if TBSG.RefreshPerformanceTimers then TBSG.RefreshPerformanceTimers() end
    if TBSG.BroadcastPerformanceConfig then TBSG.BroadcastPerformanceConfig() end
end)
