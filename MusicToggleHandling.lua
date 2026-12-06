local toggle = CreateFrame("Frame")

toggle:RegisterEvent("CVAR_UPDATE")

toggle:SetScript("OnEvent", function(self, event, arg1, arg2)
    if event == "CVAR_UPDATE" then
        -- When players enables music, wow automatically plays normal music
        -- Here, we try to get around that
        if (arg1 == "Sound_EnableMusic" or arg1 == "Sound_EnableAllSound") then
            if  arg2 == "1" then
                ResetMusicStuff()
                if currentMusicState == "Encounter" then
                    PlayEncounterMusic(songToPlay)
                elseif currentMusicState == "FlightPath" then
                    StartFlightMusic()
                else
                    UpdateZoneMusic()
                end
                UpdatePlayingLabel(true, "Currently in " .. currentMusicState:lower())
            else
                -- Should mean disabled
                SetMusicText("Disabled")
                UpdatePlayingLabel(false, "bwabwa")
            end
        end
    end
end)