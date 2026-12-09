local frame = CreateFrame("Frame")

local profToSFX = {
    ["Alchemy"] = "Herblore_Level_Up!.ogg",
    ["Blacksmithing"] = "Smithing_Level_Up!.ogg",
    ["Enchanting"] = "Runecraft_Level_Up!.ogg",
    ["Engineering"] = "Firemaking_Level_Up!.ogg",
    ["Herbalism"] = "Woodcutting_Level_Up!.ogg",
    ["Leatherworking"] = "Fletching_Level_Up!.ogg",
    ["Mining"] = "Mining_Level_Up!.ogg",
    ["Skinning"] = "Slayer_Level_Up!.ogg",
    ["Tailoring"] = "Crafting_Level_Up!.ogg",
    ["Cooking"] = "Cooking_Level_Up!.ogg",
    ["First Aid"] = "Hitpoints_Level_Up!_(2-49).ogg",
    ["Fishing"] = "Fishing_Level_Up!.ogg",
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
}

local weaponSkills = {
    "Axes",
    "Two-Handed Axes",
    "Bows",
    "Crossbows",
    "Daggers",
    "Fist Weapons",
    "Guns",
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

frame:RegisterEvent("CHAT_MSG_SKILL")

frame:SetScript("OnEvent", function(self, event, msg)
    if not msg then 
        return 
    end

    for _, wepSkill in ipairs(weaponSkills) do
        if msg:find(wepSkill, 1, true) then
            if SharedVariables.debugEnabled then
                print("OSRSMusic: " .. wepSkill .. " is a weapon skill.")
            end
            PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\Attack_Level_Up!.ogg", "Master")
            return
        end
    end

    for _, profession in ipairs(professions) do
        if msg:find(profession, 1, true) then
            if SharedVariables.debugEnabled then
                print("OSRSMusic: " .. profession .. " is a profession.")
            end
            PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\" .. profToSFX[profession], "Master")
            break
        end
    end
end)

local lvlUp = CreateFrame("Frame")

lvlUp:RegisterEvent("PLAYER_LEVEL_UP")

lvlUp:SetScript("OnEvent", function(self, event, lvl)
    PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Skills\\Combat_Level_Up!.ogg", "Master")
end)