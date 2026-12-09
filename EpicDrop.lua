local frame = CreateFrame("Frame")

frame:RegisterEvent("CHAT_MSG_LOOT")

frame:SetScript("OnEvent", function(self, event, msg)
    local itemLink = msg:match("|c%x+|Hitem:.-|h%[.-%]|h|r")

    if not itemLink then return end

    local _, _, quality = GetItemInfo(itemLink)

    if quality == 4 then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Found_gem.wav", "Master")
    end
end)