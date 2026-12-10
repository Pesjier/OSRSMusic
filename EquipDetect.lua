local frame = CreateFrame("Frame")

frame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")

local slots = {
    [1] = "Equip_metal_body.ogg",-- "Head",
    [2] = "Equip_magic.ogg",-- "Neck",
    [3] = "Equip_metal_body.ogg",-- "Shoulder",
    [4] = "Equip_blunt.ogg",-- "Shirt",
    [5] = "Equip_metal_body.ogg",-- "Chest",
    [6] = "Equip_blunt.ogg",-- "Waist",
    [7] = "Equip_metal_body.ogg",-- "Legs",
    [8] = "Equip_metal_body.ogg",-- "Feet",
    [9] = "Equip_blunt.ogg",-- "Wrist",
    [10] = "Equip_metal_body.ogg",-- "Hands",
    [11] = "Equip_beacon_ring.ogg",-- "Finger",
    [12] = "Equip_beacon_ring.ogg",-- "Finger",
    [13] = "Equip_magic.ogg",-- "Trinket",
    [14] = "Equip_magic.ogg",-- "Trinket",
    [15] = "Equip_blunt.ogg",-- "Back",
    [16] = "Equip_sword.ogg",-- "Main Hand",
    [17] = "Equip_sword.ogg",-- "Off Hand",
    [18] = "Equip_jack_lantern_mask.ogg",-- "Ranged",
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
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\" .. slotSFX, "SFX")
    else
        PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\" .. slotSFX, "SFX")
    end
end)