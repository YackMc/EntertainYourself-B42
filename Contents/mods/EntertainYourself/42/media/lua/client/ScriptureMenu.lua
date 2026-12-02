require "EntertainYourself/Effects"
require "EntertainYourself/Quotes"

local bibleType = "SpoonEnYo.SpoonBible"

local function quoteScripture(player, item)
    if isClient() then
        sendClientCommand(player, "EntertainYourself", "Quote", { itemId = item:getID() })
    else
        EntertainYourself.quoteScripture(player)
    end
end

local function addQuoteOption(playerIndex, context, selections)
    local player = getSpecificPlayer(playerIndex)
    if not player then return end
    for _, selection in ipairs(selections) do
        local item = instanceof(selection, "InventoryItem") and selection or selection.items[1]
        if item and item:getFullType() == bibleType
                and player:getInventory():containsID(item:getID()) then
            context:addOption(getText("ContextMenu_EYOQuoteScripture"), player, quoteScripture, item)
            return
        end
    end
end

local function receiveServerCommand(module, command, args)
    if module ~= "EntertainYourself" or not args then return end
    local player = getPlayerByOnlineID(args.id)
    if not player then return end
    if command == "Say" then
        player:Say(args.message)
        if args.rollEmote and player:isLocalPlayer() then
            player:playEmote("EmoteDiceRoll")
        end
    elseif command == "Stat" and player:isLocalPlayer() then
        player:getStats():add(CharacterStat[args.stat], args.amount)
    end
end

Events.OnFillInventoryObjectContextMenu.Add(addQuoteOption)
if isClient() then Events.OnServerCommand.Add(receiveServerCommand) end
