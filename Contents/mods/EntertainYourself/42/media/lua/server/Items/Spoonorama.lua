require "EntertainYourself/Effects"
require "ActionManager"

local addStat = EntertainYourself.addStat

local function giveItem(player, fullType)
    Actions.addOrDropItem(player, instanceItem(fullType))
end

local function deepWound(player, partType)
    local part = player:getBodyDamage():getBodyPart(partType)
    part:generateDeepWound()
    if isServer() then
        -- Bleeding, bleeding time, deep wound and deep wound time.
        syncBodyPart(part, 0x00060108)
    end
end

local dice = { "Base.Dice", "Base.DiceTwo", "Base.DiceThree",
    "Base.DiceFour", "Base.DiceFive", "Base.DiceSix" }

function EntertainYourself.DiceGame(data, player)
    local result = ZombRand(#dice) + 1
    local square = player:getCurrentSquare()
    if square then
        square:AddWorldInventoryItem(dice[result],
            player:getX() - square:getX(), player:getY() - square:getY(), 0)
    else
        giveItem(player, dice[result])
    end
    EntertainYourself.say(player, "*DICE ROLL : " .. result .. "*", true)
end

function EntertainYourself.CutYourselfR(data, player)

        deepWound(player, BodyPartType.Hand_R)
    if player:hasTrait(CharacterTrait.DESENSITIZED) then
        addStat(player, "STRESS", 0.25)
        addStat(player, "UNHAPPINESS", 25)
    else
        addStat(player, "STRESS", 0.5)
        addStat(player, "UNHAPPINESS", 50)
    end

end

function EntertainYourself.CutYourselfL(data, player)

        deepWound(player, BodyPartType.Hand_L)
    if player:hasTrait(CharacterTrait.DESENSITIZED) then
        addStat(player, "STRESS", 0.25)
        addStat(player, "UNHAPPINESS", 25)
    else
        addStat(player, "STRESS", 0.5)
        addStat(player, "UNHAPPINESS", 50)
    end

end

function EntertainYourself.StabYourself(data, player)

        deepWound(player, BodyPartType.Torso_Lower)
    if player:hasTrait(CharacterTrait.DESENSITIZED) then
        addStat(player, "STRESS", 0.5)
        addStat(player, "UNHAPPINESS", 50)
    else
        addStat(player, "STRESS", 0.85)
        addStat(player, "UNHAPPINESS", 85)
    end
end

function EntertainYourself.RussianRoulette(data, player)
    EntertainYourself.say(player, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA!!!!!!!!!!")
    if ZombRand(6) < 5 then
        giveItem(player, "Base.Bullets44")
        addStat(player, "UNHAPPINESS", -50)
        addXp(player, Perks.Aiming, 25)
        addXp(player, Perks.Reloading, 25)
        player:playSound("bulletInRifle")
    else
        local damage = player:getBodyDamage()
        damage:ReduceGeneralHealth(98)
        if isServer() then
            local parts = damage:getBodyParts()
            for index = 0, parts:size() - 1 do
                syncBodyPart(parts:get(index), 0x00000001)
            end
        end
        deepWound(player, BodyPartType.Head)
        player:playSound("MagnumShoot")
        addSound(player, player:getX(), player:getY(), player:getZ(), 75, 75)
    end
    addStat(player, "STRESS", player:hasTrait(CharacterTrait.DESENSITIZED) and 0.5 or 0.85)
end

function EntertainYourself.CubeGame(data, player)
    local rollerinoCG = ZombRand(1,7);
    if rollerinoCG == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoCG == 2 then
        addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoCG == 3 then
       addStat(player, "UNHAPPINESS", -4)
    elseif rollerinoCG == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoCG == 5 then
        addStat(player, "UNHAPPINESS", -6)
    else
        addStat(player, "UNHAPPINESS", -6)
    end
    addStat(player, "FATIGUE", 0.1)
end

function EntertainYourself.CardGame(data, player)
    local rollerinoCard = ZombRand(1,7);
    if rollerinoCard == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoCard == 2 then
        addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoCard == 3 then
       addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoCard == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoCard == 5 then
        addStat(player, "UNHAPPINESS", -6)
    else
        addStat(player, "UNHAPPINESS", -8)
    end
    addStat(player, "FATIGUE", 0.15)
end

function EntertainYourself.YoyoGame(data, player)
    local rollerinoYoyo = ZombRand(1,7);
    if rollerinoYoyo == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoYoyo == 2 then
        addStat(player, "UNHAPPINESS", -2)
    elseif rollerinoYoyo == 3 then
       addStat(player, "UNHAPPINESS", -4)
    elseif rollerinoYoyo == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoYoyo == 5 then
        addStat(player, "UNHAPPINESS", -3)
    else
        addStat(player, "UNHAPPINESS", -3)
    end
    addStat(player, "FATIGUE", 0.05)
end

function EntertainYourself.CheckersGame(data, player)

    local rollerinoCheckers = ZombRand(1,7);
    if rollerinoCheckers == 1 then
        addStat(player, "UNHAPPINESS", -2)
    elseif rollerinoCheckers == 2 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoCheckers == 3 then
       addStat(player, "UNHAPPINESS", -8)
    elseif rollerinoCheckers == 4 then
        addStat(player, "UNHAPPINESS", -10)
    elseif rollerinoCheckers == 5 then
        addStat(player, "UNHAPPINESS", -12)
    else
        addStat(player, "UNHAPPINESS", -14)
    end
    addStat(player, "FATIGUE", 0.2)
end

function EntertainYourself.RandomLearning(data, player)

    local XPRoll = ZombRand(1,50);
    if XPRoll == 1 then
        addXp(player, Perks.Woodwork, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 2 then
        addXp(player, Perks.Doctor, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 3 then
        addXp(player, Perks.Cooking, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 4 then
        addXp(player, Perks.MetalWelding, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 5 then
        addXp(player, Perks.Farming, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 6 then
        addXp(player, Perks.PlantScavenging, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 7 then
        addXp(player, Perks.Electricity, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 8 then
        addXp(player, Perks.Tailoring, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 9 then
        addXp(player, Perks.Mechanics, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 10 then
        addXp(player, Perks.Trapping, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 11 then
        addXp(player, Perks.Fishing, 5);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 12 then
        addXp(player, Perks.Doctor, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 13 then
        addXp(player, Perks.Cooking, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 14 then
        addXp(player, Perks.MetalWelding, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 15 then
        addXp(player, Perks.Farming, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 16 then
        addXp(player, Perks.PlantScavenging, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 17 then
        addXp(player, Perks.Electricity, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 18 then
        addXp(player, Perks.Tailoring, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 19 then
        addXp(player, Perks.Mechanics, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 20 then
        addXp(player, Perks.Trapping, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 21 then
        addXp(player, Perks.Fishing, 25);
        addStat(player, "UNHAPPINESS", -10)
    elseif XPRoll == 22 then
        addXp(player, Perks.Woodwork, 25);
        addStat(player, "UNHAPPINESS", -10)
    else
        addStat(player, "STRESS", 0.15)
        addStat(player, "UNHAPPINESS", 15)
        addStat(player, "FATIGUE", 0.15)
    end

    local SaySomething = ZombRand(1,30);
    if SaySomething == 1 then
        EntertainYourself.say(player, "Be the change that you wish to see in the world.");
    elseif SaySomething == 2 then
        EntertainYourself.say(player, "A man is but the product of his thoughts, what he thinks he becomes.");
    elseif SaySomething == 3 then
        EntertainYourself.say(player, "An eye for an eye will only make the whole world blind.");
    elseif SaySomething == 4 then
        EntertainYourself.say(player, "Freedom is not worth having if it does not include the freedom to make mistakes.");
    elseif SaySomething == 5 then
        EntertainYourself.say(player, "The man of thought who will not act is ineffective; the man of action who will not think is dangerous.");
    elseif SaySomething == 6 then
        EntertainYourself.say(player, "Always give your best. Never get discouraged. Never be petty.");
    elseif SaySomething == 7 then
        EntertainYourself.say(player, "You are remembered for the rules you break.");
    elseif SaySomething == 8 then
        EntertainYourself.say(player, "We are not retreating - we are advancing in another Direction");
    elseif SaySomething == 9 then
        EntertainYourself.say(player, "There is no security on this earth; there is only opportunity.");
    elseif SaySomething == 10 then
        EntertainYourself.say(player, "The glory of the carpenter is the tables and chairs he manufactures; the glory of God is you and me because He manufactured us!");
    elseif SaySomething == 11 then
        EntertainYourself.say(player, "There is a fine line between fishing and just standing on the shore like an idiot.");
    elseif SaySomething == 12 then
        EntertainYourself.say(player, "In the end, it is impossible not to become what others believe you are.");
    elseif SaySomething == 13 then
        EntertainYourself.say(player, "No one is so brave that he is not disturbed by something unexpected.");
    elseif SaySomething == 14 then
        EntertainYourself.say(player, "Men are nearly always willing to believe what they wish.");
    elseif SaySomething == 15 then
        EntertainYourself.say(player, "If you must break the law, do it to seize power: in all other cases observe it.");
    elseif SaySomething == 16 then
        EntertainYourself.say(player, "It is better to create than to learn! Creating is the essence of life.");
    elseif SaySomething == 17 then
        EntertainYourself.say(player, "If the Pharaoh had been truly a god, he would not be shaken by the so-called magic of Moses.");
    elseif SaySomething == 18 then
        EntertainYourself.say(player, "Suffering is a gift. In it is hidden mercy.");
    elseif SaySomething == 19 then
        EntertainYourself.say(player, "When you see a person who has been given more than you in money and beauty, then look to those who have been given less.");
    elseif SaySomething == 20 then
        EntertainYourself.say(player, "Reflection is the lamp of the heart. If it departs, the heart will have no light.");
    elseif SaySomething == 21 then
        EntertainYourself.say(player, "In prayer it is better to have a heart without words than words without a heart.");
    elseif SaySomething == 22 then
        EntertainYourself.say(player, "Is prayer your steering wheel or your spare tire?");
    elseif SaySomething == 23 then
        EntertainYourself.say(player, "One does not have to be a philosopher to be a successful artist, but he does have to be an artist to be a successful philosopher.");
    elseif SaySomething == 24 then
        EntertainYourself.say(player, "I never let practical considerations clutter my youthful dreams.");
    elseif SaySomething == 25 then
        EntertainYourself.say(player, "No principle ever filled anybody's milk bottle.");
    elseif SaySomething == 26 then
        EntertainYourself.say(player, "To the well-organized mind, death is but the next great adventure.");
    elseif SaySomething == 27 then
        EntertainYourself.say(player, "When diplomacy ends, War begins.");
    elseif SaySomething == 28 then
        EntertainYourself.say(player, "Anyone can deal with victory. Only the mighty can bear defeat.");
    elseif SaySomething == 29 then
        EntertainYourself.say(player, "Do not compare yourself to others. If you do so, you are insulting yourself.");
    else
        EntertainYourself.say(player, "If you win, you need not have to explain...If you lose, you should not be there to explain!");
    end

    addStat(player, "STRESS", 0.1)
    addStat(player, "FATIGUE", 0.1)

end

function EntertainYourself.StudyScripture(data, player)

    local rollerinoBible = ZombRand(1,7);
    if rollerinoBible == 1 then
        addStat(player, "UNHAPPINESS", -15)
        addStat(player, "FATIGUE", 0.1)
    elseif rollerinoBible == 2 then
        addStat(player, "UNHAPPINESS", -10)
        addStat(player, "FATIGUE", 0.1)
    elseif rollerinoBible == 3 then
       addStat(player, "UNHAPPINESS", -4)
       addStat(player, "FATIGUE", 0.1)
    elseif rollerinoBible == 4 then
        addStat(player, "UNHAPPINESS", -2)
        addStat(player, "FATIGUE", 0.1)
    elseif rollerinoBible == 5 then
        addStat(player, "STRESS", 0.1)
        addStat(player, "FATIGUE", 0.2)
    else
        addStat(player, "STRESS", 0.3)
        addStat(player, "FATIGUE", 0.3)
    end
end
