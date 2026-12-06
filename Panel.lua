local panel = CreateFrame("Frame", "Music Preview", UIParent, "BackdropTemplate")

panel:SetSize(215, 65)
panel:SetPoint("CENTER")
panel:SetBackdrop({
    bgFile = "Interface/Buttons/WHITE8X8",
    edgeFile = "Interface/Buttons/WHITE8X8",
    edgeSize = 1,
    insets = {left = 1, right = 1, top = 1, bottom = 1}
})
panel:SetBackdropColor(0.08,0.08,0.08,0.98)
panel:SetBackdropBorderColor(0.2,0.2,0.22,1)

local header = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
header:SetPoint("TOPLEFT", 15, -12)
header:SetText("|cff22c55eOSRS: NOW PLAYING|r")

panel.musicText = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
panel.musicText:SetPoint("TOPLEFT", 15, -35)
panel.musicText:SetWidth(250)
panel.musicText:SetJustifyH("LEFT")
panel.musicText:SetText("No song playing")

local debugButton = CreateFrame("Button", nil, panel)
debugButton:SetSize(14, 14)
debugButton:SetPoint("BOTTOMRIGHT", -15, 9)

local debugBackground = debugButton:CreateTexture(nil, "BACKGROUND")
debugBackground:SetAllPoints()
debugButton.background = debugBackground

local function UpdateDebugButton()
    if SharedVariables.debugEnabled then
        debugBackground:SetColorTexture(0.1, 0.8, 0.3, 1)
    else
        debugBackground:SetColorTexture(0.85, 0.15, 0.15, 1)
    end
end

debugButton:SetScript("OnClick", function()
    SharedVariables.debugEnabled = not SharedVariables.debugEnabled
    UpdateDebugButton()
end)

local onStart = CreateFrame("Frame")
onStart:RegisterEvent("ADDON_LOADED")

onStart:SetScript("OnEvent", function(self, event, addonName)
    if addonName == "OSRSMusic" then
        UpdateDebugButton()
        UpdatePlayingLabel(C_CVar.GetCVarBool("Sound_EnableMusic") and C_CVar.GetCVarBool("Sound_EnableAllSound"), "TEMP")
    end
end)

-- Draggable
panel:SetClampedToScreen(true)
panel:SetMovable(true)
panel:EnableMouse(true)
panel:RegisterForDrag("LeftButton")

panel:SetScript("OnDragStart", function(self)
    self:StartMoving()
end)

panel:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
end)

function SetMusicText(songName)
    songName = songName:gsub("%.ogg$", "") -- Removes .ogg
    songName = songName:gsub("_", " ")

    panel.musicText:SetWidth(panel:GetWidth() * 0.8)
    panel.musicText:SetWordWrap(false)
    panel.musicText:SetText(songName)
end

function UpdatePlayingLabel(val, text)
    if val then
        header:SetText("|cff22c55eOSRS: ".. text ..  "|r")
    else
        header:SetText("|cffff0000OSRS: DISABLED|r")
    end
end