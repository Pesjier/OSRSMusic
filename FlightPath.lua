local taxiClickedTime = 0

hooksecurefunc("TakeTaxiNode", function()
    taxiClickedTime = GetTime()
end)

local flightFrame = CreateFrame("Frame")
flightFrame:RegisterEvent("PLAYER_CONTROL_LOST")
flightFrame:RegisterEvent("PLAYER_CONTROL_GAINED")
flightFrame:RegisterEvent("PLAYER_ENTERING_WORLD")

local function StartFlightMusic()
    PlayMusicInternal(AzerothZones.flightMusic)
end

local function StartFlight()
    Print_Debug("OSRSMusic: Entered flight path.")
    currentMusicState = "FlightPath"
    C_Timer.After(0, StartFlightMusic)
end

flightFrame:SetScript("OnEvent", function(self, event)
    if event == "PLAYER_CONTROL_LOST" then
        -- Confirm the control loss happened right after clicking a flight node
        if (GetTime() - taxiClickedTime) < 1 or UnitOnTaxi("player") then
            StartFlight()
        end
    elseif event == "PLAYER_CONTROL_GAINED" and currentMusicState == "FlightPath" then
        currentMusicState = "Zone"
        ResetMusicStuff() -- Resets zone stuff only really
        C_Timer.After(0, UpdateZoneMusic)
    elseif event == "PLAYER_ENTERING_WORLD" then
        -- Handles logging in or reloading UI mid-flight
        if UnitOnTaxi("player") then
            StartFlight()
        end
    end
end)