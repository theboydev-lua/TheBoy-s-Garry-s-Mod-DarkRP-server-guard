TBSG = TBSG or {}
TBSG.Performance = TBSG.Performance or {}

local function applyCVar(name, value)
    if not name or name == "" then return end
    RunConsoleCommand(name, tostring(value))
end

local function applyPerformanceConfig()
    local cfg = TBSG.Performance.Config or {}
    if not cfg.Enabled or not cfg.ClientFpsBoost then return end

    applyCVar("gmod_mcore_test", "1")
    applyCVar("mat_queue_mode", "-1")
    applyCVar("cl_threaded_bone_setup", "1")
    applyCVar("cl_threaded_client_leaf_system", "1")
    applyCVar("r_threaded_client_shadow_manager", "1")
    applyCVar("r_threaded_particles", "1")
    applyCVar("r_threaded_renderables", "1")

    if cfg.DisableClientShadows then
        applyCVar("r_shadows", "0")
        applyCVar("cl_shadowupdatespacing", "0.2")
    end

    if cfg.DisableClientGibs then
        applyCVar("cl_ejectbrass", "0")
        applyCVar("violence_agibs", "0")
        applyCVar("violence_hgibs", "0")
        applyCVar("props_break_max_pieces", "0")
    end

    if cfg.DisableClientRagdolls then
        applyCVar("cl_ragdoll_collide", "0")
        applyCVar("cl_ragdoll_fade_time", "0")
        applyCVar("cl_ragdoll_forcefade", "1")
    else
        applyCVar("cl_ragdoll_collide", "0")
        applyCVar("cl_ragdoll_fade_time", "8")
        applyCVar("cl_ragdoll_forcefade", "0")
    end

    applyCVar("cl_ragdoll_maxcount", math.Clamp(tonumber(cfg.MaxClientRagdolls) or 8, 0, 64))

    if cfg.AggressiveClient then
        applyCVar("r_3dsky", "0")
        applyCVar("mat_specular", "0")
        applyCVar("mat_bumpmap", "0")
        applyCVar("r_drawflecks", "0")
    end

    if cfg.ClearClientDecals then
        RunConsoleCommand("r_cleardecals")
    end
end

local function refreshTimer()
    timer.Remove("TBSG_PerformanceClientApply")

    local cfg = TBSG.Performance.Config or {}
    if not cfg.Enabled or not cfg.ClientFpsBoost then return end

    local interval = math.Clamp(tonumber(cfg.ApplyInterval) or 60, 15, 600)
    timer.Create("TBSG_PerformanceClientApply", interval, 0, applyPerformanceConfig)
end

net.Receive("tbsg_performance_config", function()
    TBSG.Performance.Config = net.ReadTable() or {}
    applyPerformanceConfig()
    refreshTimer()
end)

hook.Add("InitPostEntity", "TBSG_PerformanceInitialApply", function()
    timer.Simple(3, function()
        if TBSG.Performance.Config then
            applyPerformanceConfig()
            refreshTimer()
        end
    end)
end)
