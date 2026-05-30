TBSG = TBSG or {}

local enforcedConVars = {
    sv_allowcslua = "0",
    sv_cheats = "0"
}

local function enforceConVars()
    if not TBSG.Config.Hardening.EnforceServerConVars then return end

    for name, wanted in pairs(enforcedConVars) do
        local cvar = GetConVar(name)
        if cvar and cvar:GetString() ~= wanted then
            RunConsoleCommand(name, wanted)
            TBSG.Log("Forced " .. name .. " back to " .. wanted)
        end
    end
end

timer.Create("TBSG_ConVarHardening", 10, 0, enforceConVars)
hook.Add("Initialize", "TBSG_InitialConVarHardening", enforceConVars)

function TBSG.FindForbiddenNameToken(name)
    if not TBSG.Config.Hardening.BlockLuaUploadNames then return end

    name = string.lower(name or "")
    for _, token in ipairs(TBSG.Config.Hardening.ForbiddenNameTokens or {}) do
        token = string.lower(token or "")
        if token ~= "" and string.find(name, token, 1, true) then
            return token
        end
    end
end

hook.Add("PlayerAuthed", "TBSG_NameHardening", function(ply)
    if not IsValid(ply) or TBSG.IsStaffBypassed(ply) then return end

    local token = TBSG.FindForbiddenNameToken(ply:Nick())
    if token then
        TBSG.Punish(ply, "suspicious player name token: " .. token, "CheatDetected")
    end
end)

hook.Add("canChangeRPName", "TBSG_RPNameHardening", function(ply, name)
    if not IsValid(ply) or TBSG.IsStaffBypassed(ply) then return end

    local token = TBSG.FindForbiddenNameToken(name)
    if token then
        TBSG.Punish(ply, "suspicious RP name token: " .. token, "CheatDetected")
        return false
    end
end)
