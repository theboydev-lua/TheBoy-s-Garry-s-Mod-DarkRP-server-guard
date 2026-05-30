TBSG = TBSG or {}

local function readGlobal(path)
    local current = _G
    for part in string.gmatch(path, "[^%.]+") do
        if type(current) ~= "table" then return nil end
        current = rawget(current, part)
    end

    return current
end

net.Receive("tbsg_probe", function()
    local token = net.ReadString()
    local globals = net.ReadTable() or {}
    local convars = net.ReadTable() or {}
    local hookTokens = net.ReadTable() or {}
    local badCommands = net.ReadTable() or {}
    local flags = {}

    for _, name in ipairs(globals) do
        if readGlobal(name) ~= nil then
            flags[#flags + 1] = "global:" .. name
        end
    end

    for _, name in ipairs(convars) do
        local cvar = GetConVar(name)
        if cvar then
            local value = cvar:GetString()
            if name == "sv_allowcslua" and value ~= "0" then
                flags[#flags + 1] = "cvar:" .. name .. "=" .. value
            elseif name == "host_timescale" and value ~= "1" then
                flags[#flags + 1] = "cvar:" .. name .. "=" .. value
            elseif (name == "mat_wireframe" or name == "r_drawothermodels") and value ~= "0" then
                flags[#flags + 1] = "cvar:" .. name .. "=" .. value
            end
        end
    end

    local suspiciousHooks = {
        "CreateMove",
        "CalcView",
        "HUDPaint",
        "RenderScreenspaceEffects",
        "PreDrawHalos",
        "PostDrawOpaqueRenderables",
        "PostDrawTranslucentRenderables"
    }

    local function hasToken(value, tokens)
        local lowered = string.lower(tostring(value or ""))
        for _, token in ipairs(tokens or {}) do
            token = string.lower(tostring(token or ""))
            if token ~= "" and string.find(lowered, token, 1, true) then
                return true, token
            end
        end

        return false
    end

    for _, hookName in ipairs(suspiciousHooks) do
        local hooks = hook.GetTable()[hookName] or {}
        for id, fn in pairs(hooks) do
            local matched = hasToken(id, hookTokens)
            if matched then
                flags[#flags + 1] = "hook:" .. hookName .. ":" .. tostring(id)
            elseif debug and debug.getinfo and type(fn) == "function" then
                local info = debug.getinfo(fn, "S") or {}
                matched = hasToken(info.short_src or info.source or "", hookTokens)
                if matched then
                    flags[#flags + 1] = "hooksrc:" .. hookName .. ":" .. tostring(id)
                end
            end
        end
    end

    if concommand and concommand.GetTable then
        local commands = concommand.GetTable() or {}
        for name in pairs(commands) do
            local matched = hasToken(name, badCommands)
            if matched then
                flags[#flags + 1] = "concommand:" .. tostring(name)
            end
        end
    end

    net.Start("tbsg_probe_result")
        net.WriteString(token)
        net.WriteTable(flags)
    net.SendToServer()
end)
