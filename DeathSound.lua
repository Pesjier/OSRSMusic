local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_DEAD")

frame:SetScript("OnEvent", function(self, event)
    PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\RuneScape Music You Are Dead.ogg", "Master")
end)

local releaseHandle = CreateFrame("Frame")
releaseHandle:RegisterEvent("PLAYER_ALIVE")

releaseHandle:SetScript("OnEvent", function(self, event)   
    if event == "PLAYER_ALIVE" and UnitIsGhost("player") then
        print("Dead")
        ResetMusicStuff()
        C_Timer.After(3, UpdateZoneMusic)
    end
end)