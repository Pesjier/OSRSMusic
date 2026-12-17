local frame = CreateFrame("Frame")

local profToSFX = {
    ["Alchemy"] = "Herblore_Level_Up!.ogg",
    ["Blacksmithing"] = "Smithing_Level_Up!.ogg",
    ["Enchanting"] = "Runecraft_Level_Up!.ogg",
    ["Engineering"] = "Firemaking_Level_Up!.ogg",
    ["Herbalism"] = "Farming_Level_Up!.ogg",
    ["Leatherworking"] = "Fletching_Level_Up!.ogg",
    ["Mining"] = "Mining_Level_Up!.ogg",
    ["Skinning"] = "Slayer_Level_Up!.ogg",
    ["Tailoring"] = "Crafting_Level_Up!.ogg",
    ["Cooking"] = "Cooking_Level_Up!.ogg",
    ["First Aid"] = "Woodcutting_Level_Up!.ogg",
    ["Fishing"] = "Fishing_Level_Up!.ogg",
    ["Comprehension"] = "Magic_Level_Up!.ogg",
}

local professions = {
    "Alchemy",
    "Blacksmithing",
    "Enchanting",
    "Engineering",
    "Herbalism",
    "Leatherworking",
    "Mining",
    "Skinning",
    "Tailoring",
    "Cooking",
    "First Aid",
    "Fishing",
    "Comprehension",
}

local meleeWeaponSkills = {
    "Axes",
    "Two-Handed Axes",
    "Daggers",
    "Fist Weapons",
    "Maces",
    "Two-Handed Maces",
    "Polearms",
    "Staves",
    "Swords",
    "Two-Handed Swords",
    "Thrown",
    "Wands",
    "Unarmed",
}

local rangedWeaponSkills = {
    "Bows",
    "Guns",
    "Crossbows",
}

frame:RegisterEvent("CHAT_MSG_SKILL")

frame:SetScript("OnEvent", function(self, event, msg)
    if msg == nil or not canaccessvalue(msg) then 
        return 
    end

    -- Always play fireworks
    PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Level_up_fireworks.ogg", "SFX")

    if msg:find("Defense", 1, true) then
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\Defence_Level_Up!!.ogg", "SFX")
        return
    end

    for _, wepSkill in ipairs(meleeWeaponSkills) do
        if msg:find(wepSkill, 1, true) then
            if SharedVariables.debugEnabled then
                print("OSRSMusic: " .. wepSkill .. " is a weapon skill.")
            end
            PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\Attack_Level_Up!.ogg", "SFX")
            return
        end
    end

    for _, wepSkill in ipairs(rangedWeaponSkills) do
        if msg:find(wepSkill, 1, true) then
            if SharedVariables.debugEnabled then
                print("OSRSMusic: " .. wepSkill .. " is a weapon skill.")
            end
            PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\Ranged_Level_Up!.ogg", "SFX")
            return
        end
    end

    for _, profession in ipairs(professions) do
        if msg:find(profession, 1, true) then
            if SharedVariables.debugEnabled then
                print("OSRSMusic: " .. profession .. " is a profession.")
            end
            PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\" .. profToSFX[profession], "SFX")
            break
        end
    end
end)

local lvlUp = CreateFrame("Frame")

lvlUp:RegisterEvent("PLAYER_LEVEL_UP")

lvlUp:SetScript("OnEvent", function(self, event, lvl)
    PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\Combat_Level_Up!.ogg", "SFX")
end)