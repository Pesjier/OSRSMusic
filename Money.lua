local frame = CreateFrame("Frame")
local previousMoney = GetMoney()

frame:RegisterEvent("PLAYER_MONEY")

frame:SetScript("OnEvent", function(self, event)
    local currentMoney = GetMoney()

    if currentMoney > previousMoney then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Coins.wav", "Master")
    end

    previousMoney = currentMoney
end)