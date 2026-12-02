require "EntertainYourself/Effects"
require "EntertainYourself/Quotes"

if not isServer() then return end

local lastQuote = setmetatable({}, { __mode = "k" })

local function receiveClientCommand(module, command, player, args)
    if module ~= "EntertainYourself" or command ~= "Quote" or not player
            or not args or type(args.itemId) ~= "number"
            or args.itemId ~= math.floor(args.itemId)
            or args.itemId < -2147483648 or args.itemId > 2147483647 then return end
    local now = getTimestampMs()
    if lastQuote[player] and now - lastQuote[player] < 2000 then return end

    local item = player:getInventory():getItemWithIDRecursiv(args.itemId)
    if item and item:getFullType() == "SpoonEnYo.SpoonBible" then
        lastQuote[player] = now
        EntertainYourself.quoteScripture(player)
    end
end

Events.OnClientCommand.Add(receiveClientCommand)
