local _, ns = ...
local welcome, options

local function NewWindow(name, width, height)
    local f = CreateFrame("Frame", name, UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(width, height)
    f:SetPoint("CENTER")
    f:SetFrameStrata("DIALOG")
    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOP", 0, -5)
    title:SetText("BagLocker")
    tinsert(UISpecialFrames, name)
    f:Hide()
    return f
end

local function NewButton(parent, width, point, x, y, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(width, 26)
    b:SetPoint(point, x, y)
    b:SetScript("OnClick", onClick)
    return b
end

local function UpdateTexts()
    welcome.text:SetText(ns.T("welcome"))
    welcome.settings:SetText(ns.T("settings"))
    welcome.ok:SetText(ns.T("ok"))
    options.label:SetText(ns.T("language"))
    options.help:SetText(ns.T("help"))
end

local function SetLanguage(lang)
    BagLockerDB.lang = lang
    UpdateTexts()
end

function ns.OpenOptions()
    welcome:Hide()
    options:Show()
end

local function OpenWelcome()
    options:Hide()
    welcome:Show()
end

tinsert(ns.onLogin, function()
    welcome = NewWindow("BagLockerWelcome", 400, 260)
    welcome.text = welcome:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    welcome.text:SetPoint("TOPLEFT", 24, -44)
    welcome.text:SetWidth(352)
    welcome.text:SetJustifyH("LEFT")
    welcome.settings = NewButton(welcome, 150, "BOTTOMLEFT", 24, 18, ns.OpenOptions)
    welcome.ok = NewButton(welcome, 150, "BOTTOMRIGHT", -24, 18, function() welcome:Hide() end)

    options = NewWindow("BagLockerOptions", 300, 180)
    options.label = options:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    options.label:SetPoint("TOP", 0, -44)
    NewButton(options, 120, "TOPLEFT", 24, -68, function() SetLanguage("ptBR") end):SetText("Português")
    NewButton(options, 120, "TOPRIGHT", -24, -68, function() SetLanguage("enUS") end):SetText("English")
    options.help = NewButton(options, 180, "BOTTOM", 0, 20, OpenWelcome)

    UpdateTexts()
    if not BagLockerDB.seen then
        BagLockerDB.seen = true
        welcome:Show()
    end
end)

SLASH_BAGLOCKER1 = "/baglocker"
SlashCmdList["BAGLOCKER"] = function() ns.OpenOptions() end
