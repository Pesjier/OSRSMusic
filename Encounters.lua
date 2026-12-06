-- Do this as another lua file probably
-- Encounter start + end event -> Pause music and play encounter music (can have a default)
-- Then run Update event here above to go back to zone music

local encounterMusic = AzerothZones.encounters

local encounterPart = CreateFrame("Frame")

encounterPart:RegisterEvent("ENCOUNTER_START")
encounterPart:RegisterEvent("ENCOUNTER_END")
encounterPart:RegisterEvent("PLAYER_ENTERING_WORLD")

songToPlay = AzerothZones.encounterDefault

local function PlayMusicLikeForRealThisTime()
    PlayMusicInternal(songToPlay)
end

function PlayEncounterMusic(track)
    currentMusicState = "Encounter"
    songToPlay = track -- Can assume this will always be a valid track
    Print_Debug("OSRSMusic: Starting song: " .. track)
    C_Timer.After(0, PlayMusicLikeForRealThisTime)
end

encounterPart:SetScript("OnEvent", function(self, event, arg1, arg2)
    if event == "PLAYER_ENTERING_WORLD" then
        local inEncounter = IsEncounterInProgress()

        if inEncounter then       
            Print_Debug("OSRSMusic: Can't find songs while already in encounter..")
            PlayEncounterMusic(AzerothZones.encounterDefault)         
        end
    end

    if event == "ENCOUNTER_START" then
        -- Entering fight
        local encounter = arg2
        Print_Debug("OSRSMusic: Starting Encounter: " .. encounter)
        
        local track = encounterMusic[encounter]
        if track then
            PlayEncounterMusic(track)
        else
            PlayEncounterMusic(AzerothZones.encounterDefault)
        end
    else
        currentMusicState = "Zone"
        ResetMusicStuff() -- Resets zone stuff only really
        C_Timer.After(0, UpdateZoneMusic)
    end
end)