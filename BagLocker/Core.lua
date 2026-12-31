local _, ns = ...

local atMerchant = false
local hookedButtons, hookedFrames, coverDone = {}, {}, false
local RefreshAll

local function Say(msg) print("|cff33ff99BagLocker:|r " .. msg) end

local function IsLocked(itemID)
    return itemID ~= nil and BagLockerDB.items[itemID] == true
end

local function Toggle(button)
    local info = C_Container.GetContainerItemInfo(button:GetBagID(), button:GetID())
    if not info then return end
    local id = info.itemID
    BagLockerDB.items[id] = not IsLocked(id) or nil
    Say(info.hyperlink .. " " .. (IsLocked(id) and ns.T("locked") or ns.T("unlocked")))
    RefreshAll()
end

local function OnAltClick(button, mouse)
    if mouse == "LeftButton" and IsAltKeyDown() then Toggle(button) end
end

local function GetOverlay(button)
    if button.BagLockerOverlay then return button.BagLockerOverlay end
    local o = CreateFrame("Button", nil, button)
    o:SetAllPoints()
    o:SetFrameLevel(button:GetFrameLevel() + 5)
    o:RegisterForClicks("AnyUp")

    local icon = o:CreateTexture(nil, "OVERLAY")
    icon:SetTexture("Interface\\Buttons\\LockButton-Locked-Up")
    icon:SetSize(18, 18)
    icon:SetPoint("TOPRIGHT", 2, 2)

    o:SetScript("OnClick", function(_, mouse) OnAltClick(button, mouse) end)
    o:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetBagItem(button:GetBagID(), button:GetID())
        GameTooltip:AddLine(ns.T("tip"), 1, 0.82, 0)
        GameTooltip:Show()
    end)
    o:SetScript("OnLeave", function() GameTooltip:Hide() end)

    button.BagLockerOverlay = o
    return o
end

local function RefreshFrame(frame)
    if not frame:IsShown() then return end
    for _, button in frame:EnumerateValidItems() do
        if not hookedButtons[button] then
            hookedButtons[button] = true
            button:HookScript("OnClick", OnAltClick)
        end
        local id = C_Container.GetContainerItemID(button:GetBagID(), button:GetID())
        local o = GetOverlay(button)
        o:SetShown(IsLocked(id))
        o:EnableMouse(atMerchant)
    end
end

function RefreshAll()
    for frame in pairs(hookedFrames) do RefreshFrame(frame) end
end

local function HookBags()
    local frames = { ContainerFrameCombinedBags }
    for i = 1, 13 do frames[#frames + 1] = _G["ContainerFrame" .. i] end
    for _, frame in pairs(frames) do
        hookedFrames[frame] = true
        hooksecurefunc(frame, "UpdateItems", RefreshFrame)
    end
end

local function BagIgnored(bag)
    if bag == 0 then
        return C_Container.GetBackpackSellJunkDisabled and C_Container.GetBackpackSellJunkDisabled()
    end
    local flag = Enum.BagSlotFlags and Enum.BagSlotFlags.ExcludeJunkSell
    return flag and C_Container.GetBagSlotFlag(bag, flag)
end

local function SellJunk()
    local sold = 0
    for bag = 0, 4 do
        if not BagIgnored(bag) then
            for slot = 1, C_Container.GetContainerNumSlots(bag) do
                local info = C_Container.GetContainerItemInfo(bag, slot)
                if info and info.quality == 0 and not info.hasNoValue
                    and not info.isLocked and not IsLocked(info.itemID) then
                    C_Container.UseContainerItem(bag, slot)
                    sold = sold + 1
                    if sold == 12 then return end
                end
            end
        end
    end
end

local function CoverJunkButton()
    if coverDone or not MerchantSellAllJunkButton then return end
    coverDone = true
    local b = CreateFrame("Button", nil, MerchantSellAllJunkButton)
    b:SetAllPoints()
    b:SetFrameLevel(MerchantSellAllJunkButton:GetFrameLevel() + 5)
    b:SetScript("OnClick", SellJunk)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(ns.T("junk"))
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

local function BuyBackLocked()
    if not atMerchant then return end
    for i = GetNumBuybackItems(), 1, -1 do
        local link = GetBuybackItemLink(i)
        if link and IsLocked(C_Item.GetItemInfoInstant(link)) then BuybackItem(i) end
    end
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("MERCHANT_SHOW")
events:RegisterEvent("MERCHANT_CLOSED")
events:RegisterEvent("DELETE_ITEM_CONFIRM")
events:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then
        BagLockerDB = BagLockerDB or {}
        BagLockerDB.items = BagLockerDB.items or {}
        HookBags()
        for _, init in ipairs(ns.onLogin) do init() end
        if C_MerchantFrame and C_MerchantFrame.SellAllJunkItems then
            hooksecurefunc(C_MerchantFrame, "SellAllJunkItems", function()
                C_Timer.After(0.5, BuyBackLocked)
            end)
        end
events:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then
        BagLockerDB = BagLockerDB or {}
        BagLockerDB.items = BagLockerDB.items or {}
        HookBags()
        for _, init in ipairs(ns.onLogin) do init() end
        if C_MerchantFrame and C_MerchantFrame.SellAllJunkItems then
            hooksecurefunc(C_MerchantFrame, "SellAllJunkItems", function()
                C_Timer.After(0.5, BuyBackLocked)
            end)
        end
    elseif event == "DELETE_ITEM_CONFIRM" then
        local kind, id = GetCursorInfo()
        if kind == "item" and IsLocked(id) then
            ClearCursor()
            C_Timer.After(0, function()
                StaticPopup_Hide("DELETE_ITEM")
                StaticPopup_Hide("DELETE_GOOD_ITEM")
                StaticPopup_Hide("DELETE_QUEST_ITEM")
                StaticPopup_Hide("DELETE_GOOD_QUEST_ITEM")
            end)
            Say(ns.T("nodelete"))
        end
    else
        atMerchant = event == "MERCHANT_SHOW"
        if atMerchant then CoverJunkButton() end
        C_Timer.After(0, RefreshAll)
    end
end)
    else
        atMerchant = event == "MERCHANT_SHOW"
        if atMerchant then CoverJunkButton() end
        C_Timer.After(0, RefreshAll)
    end
end)
