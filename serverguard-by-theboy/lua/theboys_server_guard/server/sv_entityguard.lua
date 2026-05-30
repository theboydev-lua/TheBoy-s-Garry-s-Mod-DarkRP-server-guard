TBSG = TBSG or {}

util.AddNetworkString("tbsg_prop_blacklist_update")
util.AddNetworkString("tbsg_prop_blacklist_batch_update")

local explosiveClasses = {}
local blockedPropModels = {}
local heldProps = {}
local heldSafeProps = {}

local function shouldLetGamemodeHandleBuildPermissions()
    return DarkRP ~= nil or GAMEMODE and string.find(string.lower(GAMEMODE.Name or ""), "darkrp", 1, true)
end

function TBSG.RebuildExplosiveClassList()
    explosiveClasses = {}

    for _, class in ipairs(TBSG.Config.EntityGuard.ExplosiveClasses or {}) do
        explosiveClasses[string.lower(class)] = true
    end
end

function TBSG.NormalizePropModel(model)
    model = string.lower(string.Trim(tostring(model or "")))
    model = string.Replace(model, "\\", "/")
    return model
end

function TBSG.RebuildBlockedPropModelList()
    blockedPropModels = {}

    for _, model in ipairs(TBSG.Config.EntityGuard.BlockedPropModels or {}) do
        model = TBSG.NormalizePropModel(model)
        if model ~= "" then
            blockedPropModels[model] = true
        end
    end
end

local function isBlockedPropModel(model)
    model = TBSG.NormalizePropModel(model)
    return model ~= "" and blockedPropModels[model] == true
end

local function isValidPropModelPath(model)
    model = TBSG.NormalizePropModel(model)
    if model == "" or #model > 160 then return false end
    if not string.StartWith(model, "models/") then return false end
    if not string.EndsWith(model, ".mdl") then return false end
    if string.find(model, "%.%.", 1, true) then return false end
    return true
end

TBSG.RebuildExplosiveClassList()
TBSG.RebuildBlockedPropModelList()

function TBSG.RebuildEntityGuardLists()
    TBSG.RebuildExplosiveClassList()
    TBSG.RebuildBlockedPropModelList()
end

local function rateBucket(ply, key, window)
    local state = TBSG.GetState(ply)
    if not state then return nil end

    state.entity = state.entity or {}
    state.entity[key] = state.entity[key] or { started = CurTime(), count = 0 }

    local bucket = state.entity[key]
    if CurTime() - bucket.started > window then
        bucket.started = CurTime()
        bucket.count = 0
    end

    bucket.count = bucket.count + 1
    return bucket
end

local function checkEntityRate(ply, key, limit, reason)
    if not IsValid(ply) or TBSG.IsStaffBypassed(ply) then return true end

    local bucket = rateBucket(ply, key, 60)
    if not bucket then return true end

    if bucket.count > limit then
        TBSG.Flag(ply, "entity_rate_" .. key, reason, 25, "NetExploit")
        return false
    end

    return true
end

local function parseGhostColor()
    local raw = tostring(TBSG.Config.EntityGuard.GhostHeldPropColor or "80 255 120")
    local r, g, b = string.match(raw, "(%d+)%D+(%d+)%D+(%d+)")

    r = math.Clamp(tonumber(r) or 80, 0, 255)
    g = math.Clamp(tonumber(g) or 255, 0, 255)
    b = math.Clamp(tonumber(b) or 120, 0, 255)

    return Color(r, g, b, math.Clamp(tonumber(TBSG.Config.EntityGuard.GhostHeldPropAlpha) or 120, 20, 255))
end

local function canProtectProp(ent)
    if not IsValid(ent) then return false end
    local class = string.lower(ent:GetClass() or "")
    return class == "prop_physics" or class == "prop_physics_multiplayer"
end

local function savePropGhostState(ent)
    return {
        color = ent:GetColor(),
        renderMode = ent:GetRenderMode(),
        collisionGroup = ent:GetCollisionGroup()
    }
end

local function givePlayerPhysgun(ply)
    if not TBSG.Config.EntityGuard.GivePhysgunToPlayers then return end
    if not IsValid(ply) or not ply:Alive() then return end
    if ply:HasWeapon("weapon_physgun") then return end

    ply:Give("weapon_physgun")
end

local function getPropPhysics(ent)
    if not IsValid(ent) then return nil end
    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then return phys end
end

hook.Add("PlayerSpawn", "TBSG_GivePlayerPhysgun", function(ply)
    timer.Simple(0, function()
        givePlayerPhysgun(ply)
    end)

    timer.Simple(1, function()
        givePlayerPhysgun(ply)
    end)
end)

local function freezeProp(ent)
    local phys = getPropPhysics(ent)
    if not phys then return end

    phys:SetVelocity(vector_origin)
    if phys.SetAngleVelocityInstantaneous then
        phys:SetAngleVelocityInstantaneous(vector_origin)
    end

    phys:EnableMotion(false)
    phys:Sleep()
end

local function applyHeldGhost(ent)
    if not canProtectProp(ent) then return end
    if not TBSG.Config.EntityGuard.PropProtectionEnabled or not TBSG.Config.EntityGuard.GhostHeldProps then return end

    heldProps[ent] = heldProps[ent] or savePropGhostState(ent)

    ent:SetRenderMode(RENDERMODE_TRANSALPHA)
    ent:SetColor(parseGhostColor())
    ent:SetCollisionGroup(COLLISION_GROUP_WORLD)
end

local function restoreHeldGhost(ent)
    if not IsValid(ent) then
        heldProps[ent] = nil
        return
    end

    local state = heldProps[ent]
    heldProps[ent] = nil
    if not state then return end

    ent:SetColor(state.color or color_white)
    ent:SetRenderMode(state.renderMode or RENDERMODE_NORMAL)
    ent:SetCollisionGroup(state.collisionGroup or COLLISION_GROUP_NONE)
end

local function boxesIntersect(minA, maxA, minB, maxB)
    return minA.x <= maxB.x and maxA.x >= minB.x
        and minA.y <= maxB.y and maxA.y >= minB.y
        and minA.z <= maxB.z and maxA.z >= minB.z
end

local function propOverlapsPlayer(ent, ply)
    if not canProtectProp(ent) or not IsValid(ply) or not ply:Alive() then return false end

    local propMins, propMaxs = ent:WorldSpaceAABB()
    local plyMins, plyMaxs = ply:WorldSpaceAABB()
    return boxesIntersect(propMins, propMaxs, plyMins, plyMaxs)
end

local function propOverlapsAnyPlayer(ent)
    if not canProtectProp(ent) then return false end
    for _, ply in ipairs(player.GetHumans()) do
        if propOverlapsPlayer(ent, ply) then
            return true, ply
        end
    end

    return false
end

local function saveHeldSafePosition(ent)
    if not canProtectProp(ent) then return end

    heldSafeProps[ent] = {
        pos = ent:GetPos(),
        ang = ent:GetAngles()
    }
end

local function restoreHeldSafePosition(ent)
    local state = heldSafeProps[ent]
    heldSafeProps[ent] = nil
    if not state or not IsValid(ent) then return false end

    ent:SetPos(state.pos)
    ent:SetAngles(state.ang)
    freezeProp(ent)
    return true
end

local function blockPropInsidePlayers(ent, reason, owner)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.PropProtectionEnabled then return false end
    if not TBSG.Config.EntityGuard.BlockPropsInsidePlayers then return false end

    local overlaps, victim = propOverlapsAnyPlayer(ent)
    if not overlaps then return false end

    if restoreHeldSafePosition(ent) then
        if IsValid(owner) and owner:IsPlayer() then
            TBSG.Log(string.format("Blocked prop placement inside player: %s (%s) victim=%s reason=%s", owner:Nick(), owner:SteamID(), IsValid(victim) and victim:Nick() or "unknown", reason or "unknown"))
        end
        return true
    end

    if IsValid(ent) then
        ent:Remove()
    end

    if IsValid(owner) and owner:IsPlayer() then
        TBSG.Flag(owner, "prop_inside_player", "blocked prop inside player: " .. tostring(reason or "unknown"), 25, "NetExploit")
    end

    return true
end

hook.Add("PlayerSpawnProp", "TBSG_BlockedPropModelPreSpawn", function(ply, model)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.PropProtectionEnabled then return end
    if not isBlockedPropModel(model) then return end

    TBSG.Flag(ply, "blocked_prop_model", "blocked prop model spawn: " .. TBSG.NormalizePropModel(model), 35, "NetExploit")
    return false
end)

hook.Add("PlayerSpawnedProp", "TBSG_EntityPropRate", function(ply)
    if not TBSG.Config.EntityGuard.Enabled then return end
    checkEntityRate(ply, "props", TBSG.Config.EntityGuard.MaxPropsPerMinute, "prop spawn rate exceeded")
end)

hook.Add("PlayerSpawnedProp", "TBSG_BlockedPropModelPostSpawn", function(ply, _, ent)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.PropProtectionEnabled then return end
    if not IsValid(ent) then return end

    local model = TBSG.NormalizePropModel(ent:GetModel())
    if not isBlockedPropModel(model) then return end

    ent:Remove()
    TBSG.Flag(ply, "blocked_prop_model_post", "removed blocked prop model: " .. model, 35, "NetExploit")
end)

hook.Add("PlayerSpawnedProp", "TBSG_PlayerOverlapPostSpawn", function(ply, _, ent)
    if not IsValid(ent) then return end

    timer.Simple(0, function()
        if IsValid(ent) then
            blockPropInsidePlayers(ent, "spawned inside player", ply)
        end
    end)
end)

hook.Add("PlayerSpawnedSENT", "TBSG_EntitySentRate", function(ply, ent)
    if not TBSG.Config.EntityGuard.Enabled then return end
    checkEntityRate(ply, "entities", TBSG.Config.EntityGuard.MaxEntitiesPerMinute, "SENT spawn rate exceeded")

    if IsValid(ent) and TBSG.Config.EntityGuard.BlockExplosiveEntities then
        local class = string.lower(ent:GetClass() or "")
        if explosiveClasses[class] and not TBSG.IsStaffBypassed(ply) then
            ent:Remove()
            TBSG.Flag(ply, "explosive_entity", "blocked explosive SENT: " .. class, 50, "NetExploit")
        end
    end
end)

hook.Add("PlayerSpawnedVehicle", "TBSG_EntityVehicleRate", function(ply)
    if not TBSG.Config.EntityGuard.Enabled then return end
    checkEntityRate(ply, "entities", TBSG.Config.EntityGuard.MaxEntitiesPerMinute, "vehicle spawn rate exceeded")
end)

hook.Add("OnEntityCreated", "TBSG_EntityCreatedAudit", function(ent)
    if not TBSG.Config.EntityGuard.Enabled then return end
    if not IsValid(ent) then return end

    timer.Simple(0, function()
        if not IsValid(ent) then return end

        local class = string.lower(ent:GetClass() or "")
        local model = TBSG.NormalizePropModel(ent:GetModel())

        local owner = nil
        if ent.CPPIGetOwner then
            owner = ent:CPPIGetOwner()
        end

        if TBSG.Config.EntityGuard.PropProtectionEnabled and canProtectProp(ent) and isBlockedPropModel(model) then
            ent:Remove()
            if IsValid(owner) and owner:IsPlayer() then
                TBSG.Flag(owner, "blocked_prop_model_created", "removed blocked prop model: " .. model, 35, "NetExploit")
            else
                TBSG.Log("Removed blocked prop model without CPPI owner: " .. model)
            end

            return
        end

        if not TBSG.Config.EntityGuard.BlockExplosiveEntities or not explosiveClasses[class] then return end

        if IsValid(owner) and owner:IsPlayer() and not TBSG.IsStaffBypassed(owner) then
            ent:Remove()
            TBSG.Flag(owner, "explosive_entity_created", "blocked explosive entity: " .. class, 50, "NetExploit")
        end
    end)
end)

hook.Add("CanTool", "TBSG_ToolgunGuard", function(ply, _, tool)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.BlockToolgunForNonStaff then return end
    if shouldLetGamemodeHandleBuildPermissions() then return end
    if TBSG.IsStaffBypassed(ply) then return end

    TBSG.Flag(ply, "toolgun_blocked", "blocked toolgun usage: " .. tostring(tool), 20, "NetExploit")
    return false
end)

hook.Add("PhysgunPickup", "TBSG_PhysgunGuard", function(ply, ent)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.BlockPhysgunForNonStaff then return end
    if shouldLetGamemodeHandleBuildPermissions() then return end
    if TBSG.IsStaffBypassed(ply) then return end

    local class = IsValid(ent) and ent:GetClass() or "unknown"
    TBSG.Flag(ply, "physgun_blocked", "blocked physgun pickup: " .. tostring(class), 20, "NetExploit")
    return false
end)

hook.Add("PhysgunPickup", "TBSG_PropProtectionPickup", function(ply, ent)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.PropProtectionEnabled then return end
    if TBSG.Config.EntityGuard.BlockPhysgunForNonStaff and not shouldLetGamemodeHandleBuildPermissions() and not TBSG.IsStaffBypassed(ply) then return end
    if not canProtectProp(ent) then return end

    saveHeldSafePosition(ent)
    applyHeldGhost(ent)
end)

hook.Add("PhysgunDrop", "TBSG_PropProtectionDrop", function(ply, ent)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.PropProtectionEnabled then return end
    if not canProtectProp(ent) then return end

    restoreHeldGhost(ent)

    if blockPropInsidePlayers(ent, "physgun drop inside player", ply) then return end
    heldSafeProps[ent] = nil

    if TBSG.Config.EntityGuard.FreezePhysgunDroppedProps then
        freezeProp(ent)
    end
end)

hook.Add("OnPhysgunFreeze", "TBSG_PropProtectionFreeze", function(_, phys, ent)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.PropProtectionEnabled then return end
    if blockPropInsidePlayers(ent, "physgun freeze inside player") then return end
    if not TBSG.Config.EntityGuard.FreezePhysgunDroppedProps then return end
    if not canProtectProp(ent) then return end

    if IsValid(phys) then
        phys:EnableMotion(false)
        phys:Sleep()
    else
        freezeProp(ent)
    end
end)

hook.Add("CanProperty", "TBSG_PropertyGuard", function(ply, property, ent)
    if not TBSG.Config.EntityGuard.Enabled or not TBSG.Config.EntityGuard.BlockPropertyMenuForNonStaff then return end
    if shouldLetGamemodeHandleBuildPermissions() then return end
    if TBSG.IsStaffBypassed(ply) then return end

    local class = IsValid(ent) and ent:GetClass() or "unknown"
    TBSG.Flag(ply, "property_blocked", "blocked property menu: " .. tostring(property) .. " on " .. class, 15, "NetExploit")
    return false
end)

local function sendPropBlacklistNotice(ply, ok, message)
    net.Start("tbsg_config_notice")
        net.WriteBool(ok == true)
        net.WriteString(message)
    net.Send(ply)
end

local function applyPropBlacklistUpdate(ply, models, add)
    if not TBSG.CanSaveConfig(ply) then
        TBSG.Punish(ply, "unauthorized prop blacklist update", "NetExploit")
        return
    end

    local wanted = {}
    local wantedCount = 0

    for _, raw in ipairs(models or {}) do
        local model = TBSG.NormalizePropModel(raw)
        if not isValidPropModelPath(model) then
            sendPropBlacklistNotice(ply, false, "Invalid prop model path.")
            return
        end

        if not wanted[model] then
            wanted[model] = true
            wantedCount = wantedCount + 1
        end
    end

    if wantedCount <= 0 then
        sendPropBlacklistNotice(ply, false, "No valid prop models selected.")
        return
    end

    local list = TBSG.Config.EntityGuard.BlockedPropModels or {}
    local seen = {}
    local out = {}

    for _, item in ipairs(list) do
        item = TBSG.NormalizePropModel(item)
        if item ~= "" and not wanted[item] and not seen[item] then
            seen[item] = true
            out[#out + 1] = item
        end
    end

    if add then
        if #out + wantedCount > 256 then
            sendPropBlacklistNotice(ply, false, "Prop blacklist is full.")
            return
        end

        local sorted = {}
        for model in pairs(wanted) do
            sorted[#sorted + 1] = model
        end

        table.sort(sorted)
        for _, model in ipairs(sorted) do
            out[#out + 1] = model
        end
    end

    TBSG.Config.EntityGuard.BlockedPropModels = out
    TBSG.SaveConfig()
    TBSG.RebuildBlockedPropModelList()

    TBSG.Log(string.format("%s (%s) %s %d prop blacklist model(s)", ply:Nick(), ply:SteamID(), add and "added" or "removed", wantedCount))

    sendPropBlacklistNotice(ply, true, add and ("Added " .. wantedCount .. " prop model(s) to blacklist.") or ("Removed " .. wantedCount .. " prop model(s) from blacklist."))
end

net.Receive("tbsg_prop_blacklist_update", function(_, ply)
    local model = net.ReadString()
    local add = net.ReadBool()
    applyPropBlacklistUpdate(ply, { model }, add)
end)

net.Receive("tbsg_prop_blacklist_batch_update", function(_, ply)
    local add = net.ReadBool()
    local count = math.Clamp(net.ReadUInt(9), 0, 256)
    local models = {}

    for i = 1, count do
        models[#models + 1] = net.ReadString()
    end

    applyPropBlacklistUpdate(ply, models, add)
end)
