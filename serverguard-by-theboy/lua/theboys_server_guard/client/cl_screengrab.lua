TBSG = TBSG or {}

local function sampleBrightness()
    if not render.CapturePixels or not render.ReadPixel then return 255 end

    render.CapturePixels()

    local w, h = ScrW(), ScrH()
    local points = {
        { 0.5, 0.5 },
        { 0.25, 0.25 },
        { 0.75, 0.25 },
        { 0.25, 0.75 },
        { 0.75, 0.75 },
        { 0.5, 0.25 },
        { 0.5, 0.75 },
        { 0.25, 0.5 },
        { 0.75, 0.5 }
    }

    local total = 0
    for _, point in ipairs(points) do
        local r, g, b = render.ReadPixel(math.floor(w * point[1]), math.floor(h * point[2]))
        total = total + ((tonumber(r) or 0) + (tonumber(g) or 0) + (tonumber(b) or 0)) / 3
    end

    return math.Clamp(math.floor(total / #points), 0, 255)
end

net.Receive("tbsg_screengrab_capture", function()
    local token = net.ReadString()
    local quality = net.ReadUInt(7)
    local maxBytes = net.ReadUInt(32)
    local chunkSize = net.ReadUInt(16)
    local notifyTarget = net.ReadBool()

    if notifyTarget then
        notification.AddLegacy("Anti-cheat screen grab requested.", NOTIFY_GENERIC, 3)
    end

    local hookID = "TBSG_ScreenGrabCapture_" .. token
    local frames = 0

    hook.Add("PostRender", hookID, function()
        frames = frames + 1
        if frames < 2 then return end

        hook.Remove("PostRender", hookID)

        local brightness = sampleBrightness()
        local data = render.Capture({
            format = "jpeg",
            quality = quality,
            alpha = false,
            x = 0,
            y = 0,
            w = ScrW(),
            h = ScrH()
        }) or ""

        if #data > maxBytes then
            data = render.Capture({
                format = "jpeg",
                quality = math.max(35, quality - 25),
                alpha = false,
                x = 0,
                y = 0,
                w = ScrW(),
                h = ScrH()
            }) or ""
        end

        if data == "" or #data > maxBytes then
            net.Start("tbsg_screengrab_chunk")
                net.WriteString(token)
                net.WriteBool(true)
                net.WriteString("capture too large or empty")
            net.SendToServer()
            return
        end

        chunkSize = math.Clamp(chunkSize, 8000, 60000)
        local count = math.ceil(#data / chunkSize)

        for i = 1, count do
            local startPos = (i - 1) * chunkSize + 1
            local chunk = string.sub(data, startPos, startPos + chunkSize - 1)

            net.Start("tbsg_screengrab_chunk")
                net.WriteString(token)
                net.WriteBool(false)
                net.WriteUInt(i, 16)
                net.WriteUInt(count, 16)
                net.WriteUInt(#data, 32)
                net.WriteUInt(#chunk, 16)
                net.WriteUInt(brightness, 8)
                net.WriteData(chunk, #chunk)
            net.SendToServer()
        end
    end)
end)
