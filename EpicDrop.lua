local frame = CreateFrame("Frame")

frame:RegisterEvent("CHAT_MSG_LOOT")
frame:RegisterEvent("CHAT_MSG_SYSTEM")

frame:SetScript("OnEvent", function(self, event, msg)

    if not canaccessvalue(msg) then
        return
    end

    local itemLink = msg:match("|Hitem:.-|h%[.-%]|h")

    -- Ignore Need/Greed selection announcements
    if msg:find("selected Need") or
       msg:find("selected Greed") or
       msg:find("selected Pass") or
       msg:find("passed on") then
        return
    end

    if itemLink then
        local itemID = C_Item.GetItemInfoInstant(itemLink)
        local quality = itemID and C_Item.GetItemQualityByID(itemID)

        if quality then
            if quality == 4 then
                PlaySoundFile("Interface\\AddOns\\OSRSMusic\\SFX\\Found_gem.ogg", "SFX")   
            end
        end
    end
end)