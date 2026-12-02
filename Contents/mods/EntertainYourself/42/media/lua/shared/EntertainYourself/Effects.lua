EntertainYourself = EntertainYourself or {}

-- The craft completes on the server. Apply its mood changes on the owning client
-- too, since local character stats continue to update during play.
function EntertainYourself.addStat(player, stat, amount)
    player:getStats():add(CharacterStat[stat], amount)
    if isServer() then
        sendServerCommand(player, "EntertainYourself", "Stat", {
            id = player:getOnlineID(), stat = stat, amount = amount,
        })
    end
end

function EntertainYourself.say(player, message, rollEmote)
    if isServer() then
        sendServerCommand("EntertainYourself", "Say", {
            id = player:getOnlineID(), message = message, rollEmote = rollEmote,
        })
    else
        player:Say(message)
        if rollEmote then player:playEmote("EmoteDiceRoll") end
    end
end
