TBSG = TBSG or {}

local function L(text)
    if TBSG.Translate then
        return TBSG.Translate(text)
    end

    return tostring(text or "")
end

local function normalizeModel(model)
    model = string.lower(string.Trim(tostring(model or "")))
    model = string.Replace(model, "\\", "/")
    return model
end

local function canEditBlacklist()
    local ply = LocalPlayer()
    if not IsValid(ply) then return false end
    if ply:IsSuperAdmin() then return true end

    return TBSG.Menu and TBSG.Menu.Permissions and TBSG.Menu.Permissions.config == true
end

local function getIconModel(panel)
    if not IsValid(panel) then return "" end

    if panel.GetModelName then
        return normalizeModel(panel:GetModelName())
    end

    if panel.GetModel then
        return normalizeModel(panel:GetModel())
    end

    return ""
end

local function updateBlacklist(model, add)
    net.Start("tbsg_prop_blacklist_update")
        net.WriteString(model)
        net.WriteBool(add == true)
    net.SendToServer()

    surface.PlaySound("buttons/button15.wav")
end

local function isValidModel(model)
    return model ~= "" and string.StartWith(model, "models/") and string.EndsWith(model, ".mdl")
end

local function collectSelectedModels(canvas)
    if not IsValid(canvas) or not canvas.GetSelectedChildren then return {} end

    local seen = {}
    local models = {}

    for _, panel in pairs(canvas:GetSelectedChildren() or {}) do
        local model = getIconModel(panel)
        if isValidModel(model) and not seen[model] then
            seen[model] = true
            models[#models + 1] = model
        end
    end

    table.sort(models)
    return models
end

local function updateBlacklistBatch(models, add)
    if #models <= 0 then return end

    net.Start("tbsg_prop_blacklist_batch_update")
        net.WriteBool(add == true)
        net.WriteUInt(math.min(#models, 256), 9)

        for i = 1, math.min(#models, 256) do
            net.WriteString(models[i])
        end
    net.SendToServer()

    surface.PlaySound("buttons/button15.wav")
end

hook.Add("SpawnmenuIconMenuOpen", "TBSG_PropBlacklistSpawnmenuOptions", function(menu, panel, contentType)
    if contentType ~= "model" then return end
    if not canEditBlacklist() then return end

    local model = getIconModel(panel)
    if not isValidModel(model) then return end

    menu:AddSpacer()
    menu:AddOption(L("Add to TheBoy's Server Guard prop blacklist"), function()
        updateBlacklist(model, true)
    end):SetIcon("icon16/shield_add.png")

    menu:AddOption(L("Remove from TheBoy's Server Guard prop blacklist"), function()
        updateBlacklist(model, false)
    end):SetIcon("icon16/shield_delete.png")
end)

local function addBatchBlacklistOptions(menu, canvas, selected, models)
    if not canEditBlacklist() or #models <= 0 then return end

    menu:AddSpacer()
    menu:AddOption(string.format(L("Add %d models to TheBoy's Server Guard blacklist"), #models), function()
        updateBlacklistBatch(models, true)
    end):SetIcon("icon16/shield_add.png")

    menu:AddOption(string.format(L("Remove %d models from TheBoy's Server Guard blacklist"), #models), function()
        updateBlacklistBatch(models, false)
    end):SetIcon("icon16/shield_delete.png")
end

local function installBatchSelectionMenu()
    hook.Add("SpawnlistOpenGenericMenu", "DragAndDropSelectionMenu", function(canvas)
        if not IsValid(canvas) or canvas:GetReadOnly() then return end

        local selected = canvas:GetSelectedChildren() or {}
        local menu = DermaMenu()

        local spawnicons = 0
        local icon = nil
        for _, panel in pairs(selected) do
            if panel.InternalAddResizeMenu then
                spawnicons = spawnicons + 1
                icon = panel
            end
        end

        if spawnicons > 0 and IsValid(icon) then
            icon:InternalAddResizeMenu(menu, function(w, h)
                for _, panel in pairs(selected) do
                    if panel.InternalAddResizeMenu then
                        panel:SetSize(w, h)
                        panel:InvalidateLayout(true)

                        local parent = panel:GetParent()
                        if IsValid(parent) then
                            if parent.OnModified then parent:OnModified() end
                            parent:Layout()
                        end

                        panel:SetModel(panel:GetModelName(), panel:GetSkinID(), panel:GetBodyGroup())
                    end
                end
            end, language.GetPhrase("spawnmenu.menu.resizex"):format(spawnicons))

            menu:AddOption(language.GetPhrase("spawnmenu.menu.rerenderx"):format(spawnicons), function()
                for _, panel in pairs(selected) do
                    if panel.RebuildSpawnIcon then
                        panel:RebuildSpawnIcon()
                    end
                end
            end):SetIcon("icon16/picture.png")
        end

        addBatchBlacklistOptions(menu, canvas, selected, collectSelectedModels(canvas))

        menu:AddSpacer()
        menu:AddOption(language.GetPhrase("spawnmenu.menu.deletex"):format(#selected), function()
            for _, panel in pairs(selected) do
                panel:Remove()
            end

            hook.Run("SpawnlistContentChanged")
        end):SetIcon("icon16/bin_closed.png")

        menu:Open()
    end)
end

timer.Simple(0, installBatchSelectionMenu)
hook.Add("SpawnMenuOpen", "TBSG_InstallBatchPropBlacklistMenu", installBatchSelectionMenu)
