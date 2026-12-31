local _, ns = ...

tinsert(ns.onLogin, function()
    local b = CreateFrame("Button", "BagLockerMinimapButton", Minimap)
    b:SetSize(31, 31)
    b:SetFrameStrata("MEDIUM")
    b:SetFrameLevel(8)
    b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local icon = b:CreateTexture(nil, "BACKGROUND")
    icon:SetTexture("Interface\\AddOns\\BagLocker\\assets\\BagLockerIcon.png")
    icon:SetSize(20, 20)
    icon:SetPoint("TOPLEFT", 7, -5)
    local border = b:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(53, 53)
    border:SetPoint("TOPLEFT")

    local function Place()
        local a = BagLockerDB.angle or 3.8
        local r = Minimap:GetWidth() / 2 + 8
        b:ClearAllPoints()
        b:SetPoint("CENTER", Minimap, "CENTER", math.cos(a) * r, math.sin(a) * r)
    end

    local function FollowMouse()
        local mx, my = Minimap:GetCenter()
        local x, y = GetCursorPosition()
        local scale = Minimap:GetEffectiveScale()
        BagLockerDB.angle = math.atan2(y / scale - my, x / scale - mx)
        Place()
    end

    b:RegisterForDrag("LeftButton")
    b:SetScript("OnDragStart", function() b:SetScript("OnUpdate", FollowMouse) end)
    b:SetScript("OnDragStop", function() b:SetScript("OnUpdate", nil) end)
    b:SetScript("OnClick", function() ns.OpenOptions() end)
    b:SetScript("OnEnter", function()
        GameTooltip:SetOwner(b, "ANCHOR_LEFT")
        GameTooltip:SetText("BagLocker")
        GameTooltip:AddLine(ns.T("mini"), 1, 1, 1)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
    Place()
end)
