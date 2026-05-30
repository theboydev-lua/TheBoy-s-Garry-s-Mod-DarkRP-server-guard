TBSG = TBSG or {}
TBSG.Version = "1.0.0"

local function includeShared(path)
    if SERVER then
        AddCSLuaFile(path)
    end

    include(path)
end

includeShared("theboys_server_guard/sh_config.lua")

if SERVER then
    include("theboys_server_guard/server/sv_config.lua")
    include("theboys_server_guard/server/sv_core.lua")
    include("theboys_server_guard/server/sv_netguard.lua")
    include("theboys_server_guard/server/sv_movement.lua")
    include("theboys_server_guard/server/sv_darkrp.lua")
    include("theboys_server_guard/server/sv_hardening.lua")
    include("theboys_server_guard/server/sv_aimguard.lua")
    include("theboys_server_guard/server/sv_entityguard.lua")
    include("theboys_server_guard/server/sv_integrity.lua")
    include("theboys_server_guard/server/sv_screengrab.lua")
    include("theboys_server_guard/server/sv_rankguard.lua")
    include("theboys_server_guard/server/sv_performance.lua")

    AddCSLuaFile("theboys_server_guard/client/cl_probe.lua")
    AddCSLuaFile("theboys_server_guard/client/cl_menu.lua")
    AddCSLuaFile("theboys_server_guard/client/cl_screengrab.lua")
    AddCSLuaFile("theboys_server_guard/client/cl_spawnmenu.lua")
    AddCSLuaFile("theboys_server_guard/client/cl_fpsboost.lua")
else
    include("theboys_server_guard/client/cl_probe.lua")
    include("theboys_server_guard/client/cl_menu.lua")
    include("theboys_server_guard/client/cl_screengrab.lua")
    include("theboys_server_guard/client/cl_spawnmenu.lua")
    include("theboys_server_guard/client/cl_fpsboost.lua")
end
