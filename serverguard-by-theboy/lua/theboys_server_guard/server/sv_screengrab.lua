TBSG = TBSG or {}

util.AddNetworkString("tbsg_screengrab_players")
util.AddNetworkString("tbsg_screengrab_request_players")
util.AddNetworkString("tbsg_screengrab_request")
util.AddNetworkString("tbsg_screengrab_capture")
util.AddNetworkString("tbsg_screengrab_chunk")
util.AddNetworkString("tbsg_screengrab_preview")

local pending = {}

local function sendPreview(admin, target, filename, body)
    if not IsValid(admin) then return end

    local chunkSize = 30000
    local count = math.ceil(#body / chunkSize)
    local meta = {
        target = IsValid(target) and target:Nick() or "unknown",
        steamid = IsValid(target) and target:SteamID() or "unknown",
        file = filename,
        time = os.date("%H:%M:%S")
    }

    for i = 1, count do
        local startPos = (i - 1) * chunkSize + 1
        local chunk = string.sub(body, startPos, startPos + chunkSize - 1)

        net.Start("tbsg_screengrab_preview")
            net.WriteTable(meta)
            net.WriteUInt(i, 16)
            net.WriteUInt(count, 16)
            net.WriteUInt(#body, 32)
            net.WriteUInt(#chunk, 16)
            net.WriteData(chunk, #chunk)
        net.Send(admin)
    end
end

local function notice(ply, ok, message)
    net.Start("tbsg_config_notice")
        net.WriteBool(ok)
        net.WriteString(message)
    net.Send(ply)
end

local function safeName(value)
    value = tostring(value or "unknown")
    value = string.gsub(value, "[^%w_%-]", "_")
    return string.Left(value, 64)
end

local function sendPlayers(ply)
    if not TBSG.CanUseScreenGrab(ply) then return end

    local rows = {}
    for _, target in ipairs(player.GetHumans()) do
        rows[#rows + 1] = {
            userid = target:UserID(),
            nick = target:Nick(),
            steamid = target:SteamID(),
            steamid64 = target:SteamID64()
        }
    end

    net.Start("tbsg_screengrab_players")
        net.WriteTable(rows)
    net.Send(ply)
end

net.Receive("tbsg_screengrab_request_players", function(_, ply)
    if not TBSG.CanUseScreenGrab(ply) then
        TBSG.Punish(ply, "unauthorized screengrab player list request", "NetExploit")
        return
    end

    sendPlayers(ply)
end)

net.Receive("tbsg_screengrab_request", function(_, ply)
    if not TBSG.CanUseScreenGrab(ply) then
        TBSG.Punish(ply, "unauthorized screengrab request", "NetExploit")
        return
    end

    if not TBSG.Config.ScreenGrab.Enabled then
        notice(ply, false, "Screen grab is disabled.")
        return
    end

    local userID = net.ReadUInt(16)
    local target = Player(userID)
    if not IsValid(target) or not target:IsPlayer() then
        notice(ply, false, "Target player is not available.")
        return
    end

    local state = TBSG.GetState(ply)
    if state then
        state.lastScreenGrab = state.lastScreenGrab or 0
        if CurTime() - state.lastScreenGrab < TBSG.Config.ScreenGrab.Cooldown then
            notice(ply, false, "Screen grab cooldown is active.")
            return
        end
        state.lastScreenGrab = CurTime()
    end

    local token = util.CRC(tostring(CurTime()) .. ply:SteamID64() .. target:SteamID64() .. math.random(1, 999999))
    pending[token] = {
        admin = ply,
        target = target,
        started = CurTime(),
        chunks = {},
        received = 0,
        expected = nil,
        totalBytes = 0,
        brightness = nil
    }

    net.Start("tbsg_screengrab_capture")
        net.WriteString(token)
        net.WriteUInt(TBSG.Config.ScreenGrab.Quality, 7)
        net.WriteUInt(TBSG.Config.ScreenGrab.MaxBytes, 32)
        net.WriteUInt(TBSG.Config.ScreenGrab.ChunkSize, 16)
        net.WriteBool(TBSG.Config.ScreenGrab.NotifyTarget)
    net.Send(target)

    notice(ply, true, "Screen grab requested from " .. target:Nick() .. ".")
end)

net.Receive("tbsg_screengrab_chunk", function(_, ply)
    local token = net.ReadString()
    local failed = net.ReadBool()
    local item = pending[token]

    if not item or item.target ~= ply then
        local state = TBSG.GetState(ply)
        if state then
            state.invalidScreenGrab = state.invalidScreenGrab or { started = CurTime(), count = 0 }
            if CurTime() - state.invalidScreenGrab.started > 2 then
                state.invalidScreenGrab.started = CurTime()
                state.invalidScreenGrab.count = 0
            end

            state.invalidScreenGrab.count = state.invalidScreenGrab.count + 1
            if state.invalidScreenGrab.count > 5 then
                TBSG.Punish(ply, "invalid screengrab upload token spam", "NetExploit")
            end
        end

        return
    end

    if CurTime() - item.started > 30 then
        pending[token] = nil
        if IsValid(item.admin) then notice(item.admin, false, "Screen grab timed out.") end
        return
    end

    if failed then
        local message = net.ReadString()
        pending[token] = nil
        if IsValid(item.admin) then notice(item.admin, false, "Screen grab failed: " .. message) end
        return
    end

    local index = net.ReadUInt(16)
    local count = net.ReadUInt(16)
    local totalBytes = net.ReadUInt(32)
    local size = net.ReadUInt(16)
    local brightness = net.ReadUInt(8)

    if totalBytes > TBSG.Config.ScreenGrab.MaxBytes or size > TBSG.Config.ScreenGrab.ChunkSize + 512 then
        pending[token] = nil
        TBSG.Flag(ply, "screengrab_size_abuse", "invalid screengrab upload size", 50, "NetExploit")
        if IsValid(item.admin) then notice(item.admin, false, "Screen grab rejected: payload too large.") end
        return
    end

    local data = net.ReadData(size)
    item.expected = count
    item.totalBytes = totalBytes
    item.brightness = math.min(tonumber(item.brightness) or 255, tonumber(brightness) or 255)

    if not item.chunks[index] then
        item.chunks[index] = data
        item.received = item.received + 1
    end

    if item.received < item.expected then return end

    local assembled = {}
    for i = 1, item.expected do
        if not item.chunks[i] then
            pending[token] = nil
            if IsValid(item.admin) then notice(item.admin, false, "Screen grab failed: missing chunk.") end
            return
        end

        assembled[#assembled + 1] = item.chunks[i]
    end

    local body = table.concat(assembled, "")
    if #body ~= item.totalBytes then
        pending[token] = nil
        if IsValid(item.admin) then notice(item.admin, false, "Screen grab failed: size mismatch.") end
        return
    end

    file.CreateDir("theboys_server_guard")
    file.CreateDir(TBSG.Config.ScreenGrab.SavePath)

    local filename = string.format(
        "%s/%s_%s_%s.jpg",
        TBSG.Config.ScreenGrab.SavePath,
        safeName(ply:SteamID64()),
        os.time(),
        safeName(token)
    )

    file.Write(filename, body)
    pending[token] = nil

    TBSG.Log("Screen grab saved: " .. filename .. " target=" .. ply:Nick())
    TBSG.WriteEvidence("screengrab target=" .. ply:Nick() .. " file=" .. filename)

    if TBSG.Config.ScreenGrab.BlackScreenDetection and (item.brightness or 255) <= TBSG.Config.ScreenGrab.BlackScreenBrightness then
        TBSG.Flag(
            ply,
            "screengrab_black_frame",
            "screen grab returned very low brightness: " .. tostring(item.brightness),
            TBSG.Config.ScreenGrab.BlackScreenScore,
            "CheatDetected"
        )
    end

    if IsValid(item.admin) then
        notice(item.admin, true, "Screen grab saved: data/" .. filename)
        sendPreview(item.admin, ply, filename, body)
    end
end)

timer.Create("TBSG_ScreenGrabCleanup", 10, 0, function()
    for token, item in pairs(pending) do
        if CurTime() - item.started > 30 then
            if IsValid(item.admin) then notice(item.admin, false, "Screen grab timed out.") end
            pending[token] = nil
        end
    end
end)

hook.Add("PlayerSay", "TBSG_ScreenGrabChatCommand", function(ply, text)
    text = string.lower(string.Trim(text or ""))
    if text ~= "!screengrab" and text ~= "/screengrab" then return end

    if not TBSG.CanUseScreenGrab(ply) then
        return ""
    end

    TBSG.SendConfig(ply, "screengrab")
    timer.Simple(0.2, function()
        if not IsValid(ply) then return end
        sendPlayers(ply)
    end)

    return ""
end)
