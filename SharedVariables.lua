SharedVariables = SharedVariables or {}
SharedVariables.debugEnabled = SharedVariables.debugEnabled or false
SharedVariables.randomizeSongs = SharedVariables.randomizeSongs or false
SharedVariables.randomizeOnStart = SharedVariables.randomizeOnStart or false

currentMusicState = "Zone"

local songPlaying = nil
currentZone = nil
currentSubZone = nil

function PlayMusicInternal(songName)
     -- Skip if music not enabled
    if not C_CVar.GetCVarBool("Sound_EnableMusic") or not C_CVar.GetCVarBool("Sound_EnableAllSound") then
        return
    end
    UpdatePlayingLabel(true, "Currently in " .. currentMusicState:lower()) -- Update label, this is shit but idc it works
    if not (songPlaying == songName) then
        PlayMusic("Interface\\AddOns\\OSRSMusic\\Music\\" .. songName)
        songPlaying = songName
        SetMusicText(songName)
        -- Potentially add fading
        -- Potentially add like, short swap protection.
        -- If we fly, we will often move in and out of the same tracks
        -- By adding something that waits to swap, we can avoid that maybe?
    end
end

function Print_Debug(message)
    if SharedVariables.debugEnabled then
        print(message)
    end
end

function ResetMusicStuff()
    songPlaying = nil
    currentZone = nil
    currentSubZone = nil
end