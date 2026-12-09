local frame = CreateFrame("Frame")

frame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")

local slots = {
    [1] = "Equip_metal_body.wav",-- "Head",
    [2] = "Equip_magic.ogg",-- "Neck",
    [3] = "Equip_metal_body.wav",-- "Shoulder",
    [4] = "Equip_blunt.wav",-- "Shirt",
    [5] = "Equip_metal_body.wav",-- "Chest",
    [6] = "Equip_blunt.wav",-- "Waist",
    [7] = "Equip_metal_body.wav",-- "Legs",
    [8] = "Equip_metal_body.wav",-- "Feet",
    [9] = "Equip_blunt.wav",-- "Wrist",
    [10] = "Equip_metal_body.wav",-- "Hands",
    [11] = "Equip_beacon_ring.wav",-- "Finger",
    [12] = "Equip_beacon_ring.wav",-- "Finger",
    [13] = "Equip_magic.wav",-- "Trinket",
    [14] = "Equip_magic.wav",-- "Trinket",
    [15] = "Equip_blunt.wav",-- "Back",
    [16] = "Equip_sword.wav",-- "Main Hand",
    [17] = "Equip_sword.wav",-- "Off Hand",
    [18] = "Equip_jack_lantern_mask.wav",-- "Ranged",
}

frame:SetScript("OnEvent", function(self, event, slot, hasItem)
    local slotSFX = slots[slot] or false

    if not slotSFX then
        return
    end

    local itemLink = GetInventoryItemLink("player", slot) 

    -- If true, equipped, otherwise unequipped
    if itemLink then
        -- Get more info for unique types
        -- local name, _, quality, itemLevel, _, itemType, itemSubType = GetItemInfo(itemLink)
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\" .. slotSFX, "Master")
    else
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\" .. slotSFX, "Master")
    end
end)