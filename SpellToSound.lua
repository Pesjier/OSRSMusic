local frame = CreateFrame("Frame")
frame:RegisterUnitEvent("UNIT_SPELLCAST_SUCCEEDED", "player")
frame:RegisterUnitEvent("UNIT_SPELLCAST_START", "player")
frame:RegisterUnitEvent("UNIT_SPELLCAST_SENT", "player")

local started = ""

frame:SetScript("OnEvent", function(self, event, unitTarget, castGUID, spellID)

    local spellName = C_Spell.GetSpellName(spellID)
    if not spellName then
        return
    end

    local sfx = SpellsToSounds[spellName]

    if SharedVariables.debugEnabled then
        print("OSRSMusic: Cast " .. spellName)
    end

    -- If it exists in list
    local dontChannel = not Contains(DoChannel, spellName)

    if event == "UNIT_SPELLCAST_START" then
        if dontChannel then
            return
        end
        started = spellName
    elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
        if started == spellName then
            started = ""
            return -- Only do spell sound once
        end
        started = ""
    end

    if sfx then
        -- Found audio
        if SharedVariables.debugEnabled then
            print("OSRSMusic: Playing sfx " .. sfx)
        end
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\" .. sfx, "SFX")
    elseif SharedVariables.debugEnabled then
        print("OSRSMusic: No sound found for spell.")
    end
end)

local windfury = CreateFrame("Frame")

windfury:RegisterEvent("UNIT_COMBAT")

windfury:SetScript("OnEvent", function(self, event, arg1, arg2)
    if arg1 == "softinteract" and arg2 == "WOUND" then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Tzhaar_xil_attack_multiblade.ogg", "SFX")
    elseif arg1 == "player" and arg2 == "WOUND" then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Runescape Man Hit Sound Effect.ogg", "SFX")
    elseif arg1 == "target" and arg2 == "WOUND" then
        -- PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Dwarf_hit.ogg", "SFX")
    elseif (arg1 == "target" or arg1 == "player") and (arg2 == "MISS" or arg2 == "PARRY") then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Swordclash4.ogg", "SFX")
    elseif arg1 == "player" and arg2 == "HEAL" then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Prayer_recharge.ogg", "SFX")
    end
end)