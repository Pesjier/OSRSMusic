local addon = CreateFrame("Frame")
local zoneMusic = AzerothZones.zones
local taverns = AzerothZones.taverns
local tavernMusic = AzerothZones.tavernMusic

-- Use for converting mp3s to ogg
-- for %f in (*.mp3) do ffmpeg -i "%f" -c:a libvorbis -q:a 5 "%~nf.ogg"

local playedSub = false

local function Contains(table, value)
    for _, v in ipairs(table) do
        if v == value then
            return true
        end
    end
    return false
end

function UpdateZoneMusic()
    -- Skip if music not enabled
    if not C_CVar.GetCVarBool("Sound_EnableMusic") or not C_CVar.GetCVarBool("Sound_EnableAllSound") then
        return
    end

    local zone = GetZoneText()
    local subZone = GetSubZoneText()

    -- Doing this because some zones have both '' and 'zoneName' as subzones, which we dont want
    if subZone == zone then
        subZone = false
    end

    local sameZone = false

    Print_Debug("OSRSMusic: Zone entered: " .. tostring(zone) .. " Subzone: " .. tostring(subZone))

    if Contains(taverns, zone) or Contains(taverns, subZone) then
        PlayMusicInternal(tavernMusic)
        currentZone = nil
        currentSubZone = nil
        Print_Debug("OSRSMusic: Tavern or inn or whatever! Playing " .. tostring(tavernMusic))
        return
    end

    if zone == currentZone then
        if subZone == currentSubZone then
            Print_Debug("OSRSMusic: Same zone.")
            return
        end
        sameZone = true
        Print_Debug("OSRSMusic: New subzone!")
    else 
        Print_Debug("OSRSMusic: New zone!")
    end
    currentZone = zone
    currentSubZone = subZone

    local track = zoneMusic[zone] 
    local subTrack = zoneMusic[subZone]  

    if subTrack then
        PlayMusicInternal(subTrack)
        playedSub = true
        Print_Debug("OSRSMusic: Playing track: " .. tostring(subTrack))
    elseif track then
        if sameZone == false or playedSub == true then
            PlayMusicInternal(track)
            playedSub = false
            Print_Debug("OSRSMusic: Playing track: " .. tostring(track))
        else
            Print_Debug("OSRSMusic: Didn't find a track, Continuing previous")
        end
    else
        Print_Debug("OSRSMusic: Didn't find a track.")
    end
end

addon:RegisterEvent("PLAYER_ENTERING_WORLD")
addon:RegisterEvent("ZONE_CHANGED_NEW_AREA")
addon:RegisterEvent("ZONE_CHANGED")
addon:RegisterEvent("ZONE_CHANGED_INDOORS")
addon:RegisterEvent("CVAR_UPDATE")

-- Need the timer.after because the ingame music override too, and we need to do it after that
addon:SetScript("OnEvent", function(self, event, arg1, arg2)
    if not (currentMusicState == "Zone") then
        return
    end
    if event == "CVAR_UPDATE" then
        -- When players enables music, wow automatically plays normal music
        -- Here, we try to get around that
        if (arg1 == "Sound_EnableMusic" or arg1 == "Sound_EnableAllSound") and arg2 == "1" then
            ResetMusicStuff()
            C_Timer.After(0, UpdateZoneMusic)
        end
    else
        if event == "PLAYER_ENTERING_WORLD" then -- This is important when like taking the boat and both the songs are the same
            ResetMusicStuff() -- Making sure we always play by doing this
        end
        C_Timer.After(0, UpdateZoneMusic)
    end
end)

-- Also check how to save variables locally, to keep debug activated and the random stuff underneath etc
-- Random music to zone everytime this is loaded?
-- Random songs all the time or something


-- Change zone data to be lists of songs, that we choose from randomly
-- Same with tavern + encounter music etc