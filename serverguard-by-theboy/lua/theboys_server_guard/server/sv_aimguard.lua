TBSG = TBSG or {}

local function angleDelta(a, b)
    return math.max(
        math.abs(math.AngleDifference(a.p, b.p)),
        math.abs(math.AngleDifference(a.y, b.y))
    )
end

local function traceTarget(ply, ang)
    local startPos = ply:EyePos()
    local tr = util.TraceLine({
        start = startPos,
        endpos = startPos + ang:Forward() * TBSG.Config.AimGuard.TraceDistance,
        filter = ply,
        mask = MASK_SHOT
    })

    local ent = tr.Entity
    return IsValid(ent) and ent:IsPlayer() and ent:Alive(), ent
end

hook.Add("StartCommand", "TBSG_AimGuard", function(ply, cmd)
    if not TBSG.Config.AimGuard.Enabled then return end
    if not IsValid(ply) or not ply:Alive() or TBSG.IsStaffBypassed(ply) then return end
    if ply:InVehicle() or ply:GetMoveType() == MOVETYPE_OBSERVER then return end

    local state = TBSG.GetState(ply)
    if not state then return end

    state.aim = state.aim or {}
    local now = CurTime()
    local ang = cmd:GetViewAngles()

    if state.aim.lastAngle then
        local dt = math.max(now - (state.aim.lastTime or now), 0)
        local delta = angleDelta(ang, state.aim.lastAngle)
        local attacking = bit.band(cmd:GetButtons(), IN_ATTACK) ~= 0

        if dt <= TBSG.Config.AimGuard.SnapWindow and delta >= TBSG.Config.AimGuard.SnapAngle then
            local hasTarget, target = traceTarget(ply, ang)
            if hasTarget and (attacking or not TBSG.Config.AimGuard.RequireAttack) then
                local reason = string.format(
                    "aim snap delta=%.1f dt=%.3f target=%s",
                    delta,
                    dt,
                    target:Nick()
                )
                TBSG.Flag(ply, "aim_snap", reason, TBSG.Config.AimGuard.Score, "CheatDetected")
            end
        end
    end

    state.aim.lastAngle = Angle(ang.p, ang.y, ang.r)
    state.aim.lastTime = now
end)
