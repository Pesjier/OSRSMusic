local addon = CreateFrame("Frame")
local zoneMusic = AzerothZones.zones
local taverns = AzerothZones.taverns
local tavernMusic = AzerothZones.tavernMusic

-- Use for converting mp3s to ogg
-- for %f in (*.mp3) do ffmpeg -i "%f" -c:a libvorbis -q:a 5 "%~nf.ogg"

local currentZone = nil
local currentSubZone = nil
local playedSub = false
local songPlaying = nil

local function Contains(table, value)
    for _, v in ipairs(table) do
        if v == value then
            return true
        end
    end
    return false
end

local function PlayMusicInternal(songName)
    if not (songPlaying == songName) then
        PlayMusic("Interface\\AddOns\\OSRSMusic\\Music\\" .. songName)
        songPlaying = songName
        -- Potentially add fading
        -- Potentially add like, short swap protection.
        -- If we fly, we will often move in and out of the same tracks
        -- By adding something that waits to swap, we can avoid that maybe?
    end
end

local function UpdateZoneMusic()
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

    -- print("OSRSMusic: Zone entered:", zone, "Subzone:", subZone)

    if Contains(taverns, zone) then
        PlayMusicInternal(tavernMusic)
        currentZone = zone
        -- print("OSRSMusic: Tavern or inn or whatever! Playing", tavernMusic)
        return
    end

    if zone == currentZone then
        if subZone == currentSubZone then
            -- print("OSRSMusic: Same zone.")
            return
        end
        sameZone = true
        -- print("OSRSMusic: New subzone!")
    else 
        -- print("OSRSMusic: New zone!")
    end
    currentZone = zone
    currentSubZone = subZone

    local track = zoneMusic[zone] 
    local subTrack = zoneMusic[subZone]  

    if subTrack then
        PlayMusicInternal(subTrack)
        playedSub = true
        -- print("OSRSMusic: Playing track:", subTrack)
    elseif track then
        if sameZone == false or playedSub == true then
            PlayMusicInternal(track)
            playedSub = false
            -- print("OSRSMusic: Playing track:", track)
        else
            -- print("OSRSMusic: Didn't find a track, Continuing previous")
        end
    else
        -- print("OSRSMusic: Didn't find a track.")
    end
end

addon:RegisterEvent("PLAYER_ENTERING_WORLD")
addon:RegisterEvent("ZONE_CHANGED_NEW_AREA")
addon:RegisterEvent("ZONE_CHANGED")
addon:RegisterEvent("ZONE_CHANGED_INDOORS")
addon:RegisterEvent("CVAR_UPDATE")

-- Need the timer.after because the ingame music override too, and we need to do it after that
addon:SetScript("OnEvent", function(self, event, arg1, arg2)
    if event == "CVAR_UPDATE" then
        -- When players enables music, wow automatically plays normal music
        -- Here, we try to get around that
        if (arg1 == "Sound_EnableMusic" or arg1 == "Sound_EnableAllSound") and arg2 == "1" then
            currentZone = nil -- Making sure we always play by doing this
            currentSubZone = nil -- Making sure we always play by doing this
            songPlaying = nil
            C_Timer.After(0, UpdateZoneMusic)
        end
    else
        if event == "PLAYER_ENTERING_WORLD" then
            songPlaying = nil -- Making sure we always play by doing this
            currentZone = nil -- Making sure we always play by doing this
            currentSubZone = nil -- Making sure we always play by doing this
        end
        C_Timer.After(0, UpdateZoneMusic)
    end
end)

-- Duel start event -> start music
-- Duel End -> Start normal music
-- Also create toggle for prints, so we don't have to comment them out all the time
