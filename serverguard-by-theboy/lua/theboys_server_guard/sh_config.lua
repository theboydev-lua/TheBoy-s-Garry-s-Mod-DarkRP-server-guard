TBSG = TBSG or {}

TBSG.Config = {
    Language = "english",
    Prefix = "[TheBoy's Server Guard]",
    LogToFile = true,
    LogFile = "theboys_server_guard/logs.txt",

    Evidence = {
        Enabled = true,
        File = "theboys_server_guard/evidence.txt",
        AutoPunishScore = 100,
        ScoreDecayInterval = 30,
        ScoreDecayAmount = 8
    },

    Punishments = {
        CheatDetected = "kick",
        NetExploit = "ban",
        SpeedHack = "kick",
        BadConCommand = "ban",
        DarkRPExploit = "kick"
    },

    BanMinutes = 0,

    Net = {
        Enabled = true,
        SandboxSpawnGuardEnabled = false,
        ButtonSpamGuardEnabled = true,
        MaxBytesPerMessage = 64000,
        WindowSeconds = 2,
        MaxMessagesPerWindow = 90,
        MaxBytesPerWindow = 120000,
        BurstMessages = 16,

        BlacklistedNames = {
            "nostrip",
            "Sandbox_ArmDupe",
            "Fix_Keypads",
            "Remove_Exploiters",
            "rprotect_terminal_settings",
            "Sbox_gm_attackofnullday_key",
            "ULXQUERY2",
            "memeDoor",
            "DarkRP_Kun_SellDrug",
            "SessionBackdoor",
            "MoonMan",
            "LickMeOut",
            "Im_SOCool",
            "nocheat",
            "enablevac",
            "cucked",
            "jesuslebg",
            "zilnix",
            "odium_backdoor",
            "Sbox_itemstore",
            "Sbox_darkrp",
            "Sbox_Message",
            "Sbox_gm_attackofnullday_key",
            "Sbox_PlayerSpawnNPC",
            "Sbox_PlayerSpawnSENT",
            "Sbox_PlayerSpawnSWEP",
            "Sbox_PlayerSpawnVehicle",
            "Sbox_duplicator"
        }
    },

    Movement = {
        Enabled = true,
        DamageGuardEnabled = true,
        WeaponPickupGuardEnabled = true,
        CheckInterval = 0.35,
        MaxSpeedMultiplier = 2.25,
        MaxVerticalVelocity = 950,
        ViolationsBeforeAction = 8
    },

    ClientProbe = {
        Enabled = true,
        Interval = 20,
        MaxMissedReplies = 4,
        SuspiciousHookTokens = {
            "aim",
            "aimbot",
            "esp",
            "wall",
            "cham",
            "trigger",
            "nospread",
            "silent",
            "rage",
            "hack",
            "cheat"
        },
        SuspiciousConCommands = {
            "aimbot",
            "esp",
            "wallhack",
            "triggerbot",
            "silentaim",
            "nospread",
            "lua_openscript",
            "lua_run"
        },
        KnownGlobals = {
            "SmegHack",
            "SkidCheck",
            "LeyScreen",
            "bSendPacket",
            "Aimbot",
            "TriggerBot",
            "FapHack",
            "Hermes",
            "Helix",
            "JonSuite",
            "BlueBot",
            "InkHack",
            "Nospread"
        },
        BadConVars = {
            "sv_allowcslua",
            "host_timescale",
            "mat_wireframe",
            "r_drawothermodels"
        }
    },

    AimGuard = {
        Enabled = true,
        SnapAngle = 38,
        SnapWindow = 0.22,
        TraceDistance = 12000,
        Score = 35,
        RequireAttack = true
    },

    ConCommands = {
        Enabled = true,
        RateWindow = 1,
        MaxPerWindow = 12,
        Blacklist = {
            "lua_run",
            "lua_openscript",
            "lua_openscript_cl",
            "ulx luarun",
            "ulx rcon",
            "sam luarun",
            "sam rcon",
            "wire_expression2_request_file"
        }
    },

    DarkRP = {
        Enabled = true,
        SalaryCooldown = 40,
        MaxDropMoney = 250000,
        MaxCheque = 250000
    },

    EntityGuard = {
        Enabled = true,
        MaxPropsPerMinute = 18,
        MaxEntitiesPerMinute = 24,
        BlockToolgunForNonStaff = false,
        BlockPhysgunForNonStaff = false,
        BlockPropertyMenuForNonStaff = false,
        BlockExplosiveEntities = true,
        PropProtectionEnabled = true,
        GivePhysgunToPlayers = true,
        BlockPropsInsidePlayers = true,
        FreezePhysgunDroppedProps = true,
        GhostHeldProps = true,
        GhostHeldPropAlpha = 120,
        GhostHeldPropColor = "80 255 120",
        BlockedPropModels = {
            "models/props_c17/oildrum001_explosive.mdl",
            "models/props_junk/gascan001a.mdl",
            "models/props_junk/propanecanister001a.mdl"
        },
        ExplosiveClasses = {
            "env_explosion",
            "env_physexplosion",
            "grenade_helicopter",
            "npc_grenade_frag",
            "prop_combine_ball"
        }
    },

    Hardening = {
        EnforceServerConVars = true,
        BlockLuaUploadNames = true,
        BlockForbiddenChatMessages = true,
        ForbiddenNameTokens = {
            ".lua",
            "lua_run",
            "sv_allowcslua",
            "openscript",
            "backdoor"
        },
        ForbiddenChatMessages = {
            "lua_run",
            "sv_allowcslua",
            "lua_openscript",
            "backdoor"
        }
    },

    Integrity = {
        Enabled = true,
        ScanOnStartup = true,
        MaxFiles = 2500,
        MaxBytesPerFile = 262144,
        IgnorePaths = {
            "addons/anticheat/lua/theboys_server_guard",
            "addons/anticheat/lua/autorun/theboys_server_guard_loader.lua",
            "lua/theboys_server_guard",
            "lua/autorun/theboys_server_guard_loader.lua"
        },
        SuspiciousTokens = {
            "RunString",
            "CompileString",
            "BroadcastLua",
            "SendLua",
            "http.Fetch",
            "http.Post",
            "game.ConsoleCommand",
            "RunConsoleCommand",
            "sv_allowcslua",
            "lua_run",
            "lua_openscript",
            "net.Receive",
            "concommand.Add"
        }
    },

    ScreenGrab = {
        Enabled = true,
        Quality = 70,
        Cooldown = 15,
        MaxBytes = 900000,
        ChunkSize = 30000,
        NotifyTarget = true,
        BlackScreenDetection = true,
        BlackScreenBrightness = 8,
        BlackScreenScore = 45,
        SavePath = "theboys_server_guard/screenshots"
    },

    RankGuard = {
        Enabled = true,
        RestoreUnauthorized = true,
        ProtectedGroups = {
            "superadmin",
            "owner"
        },
        AllowedSourceTokens = {
            "ulib",
            "ulx",
            "sam",
            "xadmin",
            "x_admin",
            "x-admin"
        }
    },

    Performance = {
        Enabled = true,
        ClientFpsBoost = true,
        AggressiveClient = false,
        ApplyInterval = 60,
        ClearClientDecals = true,
        DisableClientShadows = true,
        DisableClientGibs = true,
        DisableClientRagdolls = false,
        MaxClientRagdolls = 8,
        ServerCleanup = true,
        CleanupInterval = 45,
        RemoveRagdollsAfter = 25,
        RemoveDroppedWeaponsAfter = 120,
        MaxServerRagdolls = 16,
        MaxDroppedWeapons = 60
    },

    Access = {
        PermissionLines = {
            "owner: menu, config, screengrab, integrity",
            "moderator: menu, screengrab"
        }
    },

    StaffBypass = {
        enabled = true,
        groups = {
            superadmin = true,
            owner = true
        }
    }
}

function TBSG.IsStaffBypassed(ply)
    if not IsValid(ply) or not TBSG.Config.StaffBypass.enabled then return false end
    local group = string.lower(ply:GetUserGroup() or "")
    return TBSG.Config.StaffBypass.groups[group] == true
end

function TBSG.CanOpenConfig(ply)
    return TBSG.HasPermission(ply, "menu") or TBSG.HasPermission(ply, "config") or TBSG.HasPermission(ply, "screengrab")
end

function TBSG.HasPermission(ply, permission)
    if not IsValid(ply) then return false end
    if ply:IsSuperAdmin() then return true end

    permission = string.lower(tostring(permission or ""))
    local group = string.lower(ply:GetUserGroup() or "")

    for _, line in ipairs(TBSG.Config.Access.PermissionLines or {}) do
        local rawGroup, rawPerms = string.match(line, "^%s*([^:]+)%s*:%s*(.-)%s*$")
        if rawGroup and rawPerms and string.lower(string.Trim(rawGroup)) == group then
            for token in string.gmatch(rawPerms, "[^,%s]+") do
                token = string.lower(string.Trim(token))
                if token == permission or token == "*" then return true end
            end
        end
    end

    return false
end

function TBSG.CanSaveConfig(ply)
    return TBSG.HasPermission(ply, "config")
end

function TBSG.CanUseScreenGrab(ply)
    return TBSG.HasPermission(ply, "screengrab")
end

function TBSG.GetClientPermissions(ply)
    return {
        menu = TBSG.HasPermission(ply, "menu"),
        config = TBSG.HasPermission(ply, "config"),
        screengrab = TBSG.HasPermission(ply, "screengrab"),
        integrity = TBSG.HasPermission(ply, "integrity")
    }
end
