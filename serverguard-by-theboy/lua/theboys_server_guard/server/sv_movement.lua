TBSG = TBSG or {}

local function allowedSpeed(ply)
    local run = ply:GetRunSpeed() or 240
    local walk = ply:GetWalkSpeed() or 160
    return math.max(run, walk, 240) * TBSG.Config.Movement.MaxSpeedMultiplier
end

hook.Add("SetupMove", "TBSG_MovementGuard", function(ply, mv)
    if not TBSG.Config.Movement.Enabled then return end
    if not IsValid(ply) or not ply:Alive() or TBSG.IsStaffBypassed(ply) then return end
    if ply:InVehicle() or ply:GetMoveType() == MOVETYPE_NOCLIP or ply:GetMoveType() == MOVETYPE_OBSERVER then return end

    local state = TBSG.GetState(ply)
    if not state then return end

    local now = CurTime()
    if now - (state.move.lastCheck or 0) < TBSG.Config.Movement.CheckInterval then return end
    state.move.lastCheck = now

    local velocity = mv:GetVelocity()
    local horizontal = Vector(velocity.x, velocity.y, 0):Length()
    local maxSpeed = allowedSpeed(ply)
    local badHorizontal = horizontal > maxSpeed and ply:OnGround()
    local badVertical = velocity.z > TBSG.Config.Movement.MaxVerticalVelocity and not ply:OnGround()

    if badHorizontal or badVertical then
        state.move.violations = (state.move.violations or 0) + 1
        TBSG.Log(string.format("Movement violation %s count=%d h=%.1f z=%.1f max=%.1f", ply:Nick(), state.move.violations, horizontal, velocity.z, maxSpeed))

        if state.move.violations >= TBSG.Config.Movement.ViolationsBeforeAction then
            TBSG.Punish(ply, "movement/speed anomaly", "SpeedHack")
        end
    else
        state.move.violations = math.max((state.move.violations or 0) - 1, 0)
    end
end)

hook.Add("EntityTakeDamage", "TBSG_DamageGuard", function(target, dmg)
    if not TBSG.Config.Movement.DamageGuardEnabled then return end

    local attacker = dmg:GetAttacker()
    if not IsValid(attacker) or not attacker:IsPlayer() then return end
    if not IsValid(target) or not target:IsPlayer() then return end

    local weapon = attacker:GetActiveWeapon()
    if IsValid(weapon) then
        local class = string.lower(weapon:GetClass() or "")
        if string.find(class, "admin", 1, true) and not TBSG.IsStaffBypassed(attacker) then
            dmg:SetDamage(0)
            TBSG.Punish(attacker, "admin weapon damage attempt", "CheatDetected")
            return true
        end
    end

    if dmg:GetDamage() > 500 and not TBSG.IsStaffBypassed(attacker) then
        TBSG.Log(string.format("High damage blocked: %s -> %s damage=%.1f", attacker:Nick(), target:Nick(), dmg:GetDamage()))
        dmg:SetDamage(0)
        return true
    end
end)

hook.Add("PlayerCanPickupWeapon", "TBSG_WeaponPickupGuard", function(ply, weapon)
    if not TBSG.Config.Movement.WeaponPickupGuardEnabled then return end
    if TBSG.IsStaffBypassed(ply) then return end
    if not IsValid(weapon) then return end

    local class = string.lower(weapon:GetClass() or "")
    if class == "weapon_physgun" then return end

    if string.find(class, "gmod_tool", 1, true) or string.find(class, "admin", 1, true) then
        TBSG.Punish(ply, "restricted weapon pickup: " .. class, "CheatDetected")
        return false
    end
end)
