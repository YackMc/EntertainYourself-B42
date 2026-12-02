require "EntertainYourself/Effects"

local addStat = EntertainYourself.addStat

local function scratch(player, partType)
    local part = player:getBodyDamage():getBodyPart(partType)
    part:SetScratchedWeapon(true)
    if isServer() then
        -- Scratched, scratch time, bleeding and bleeding time.
        syncBodyPart(part, 0x00021048)
    end
end

function EntertainYourself.DoctorOne(data, player)
    if player:getPerkLevel(Perks.Doctor) <= 2 then
        addXp(player, Perks.Doctor, 4);
    else
        addXp(player, Perks.Doctor, 2);
    end

    local SaySomethingDoc = ZombRand(1,22);
    if SaySomethingDoc == 1 then
        EntertainYourself.say(player, "Okay, Done.");
    elseif SaySomethingDoc == 2 then
        EntertainYourself.say(player, "What in the hell I am doing with my life.");
    elseif SaySomethingDoc == 3 then
        EntertainYourself.say(player, "Is this real life.");
    elseif SaySomethingDoc == 4 then
        EntertainYourself.say(player, "Fuuuuuuuu.... my life.");
    elseif SaySomethingDoc == 5 then
        EntertainYourself.say(player, "Done and done!");
    elseif SaySomethingDoc == 6 then
        EntertainYourself.say(player, "Im pretty good at this.");
    elseif SaySomethingDoc == 7 then
        EntertainYourself.say(player, "Hehehehe, yeah, this is my life now.");
    elseif SaySomethingDoc == 8 then
        EntertainYourself.say(player, "Nice");
    elseif SaySomethingDoc == 9 then
        EntertainYourself.say(player, "Someday someone is doing this to me.");
    elseif SaySomethingDoc == 10 then
        EntertainYourself.say(player, "I want to get off this ride!");
    elseif SaySomethingDoc == 11 then
        EntertainYourself.say(player, "I need a drink.");
    elseif SaySomethingDoc == 12 then
        EntertainYourself.say(player, "Guts Guts Guts.");
    elseif SaySomethingDoc == 13 then
        EntertainYourself.say(player, "Like that General used to say : GUTS!");
    elseif SaySomethingDoc == 14 then
        EntertainYourself.say(player, "Glory! Glory! Halleluja!");
    elseif SaySomethingDoc == 15 then
        EntertainYourself.say(player, "Got to be strong.");
    elseif SaySomethingDoc == 16 then
        EntertainYourself.say(player, "Ahh, DONE!");
    elseif SaySomethingDoc == 17 then
        EntertainYourself.say(player, "Wow, that was intense.");
    elseif SaySomethingDoc == 18 then
        EntertainYourself.say(player, "Poor thing.");
    elseif SaySomethingDoc == 19 then
        EntertainYourself.say(player, "Huh, Done.");
    elseif SaySomethingDoc == 20 then
        EntertainYourself.say(player, "Allrighty then.");
    elseif SaySomethingDoc == 21 then
        EntertainYourself.say(player, "I miss my cat.");
    else
        EntertainYourself.say(player, "Finally!");
    end
    addStat(player, "STRESS", 0.1)
    addStat(player, "FATIGUE", 0.1)
    if ZombRand(100) == 0 then
        scratch(player, BodyPartType.Hand_L)
    end
    if ZombRand(100) == 0 then
        scratch(player, BodyPartType.Hand_R)
    end

    local profession = player:getDescriptor():getCharacterProfession();
    if profession == CharacterProfession.DOCTOR then
        addStat(player, "UNHAPPINESS", -15)
    elseif profession == CharacterProfession.NURSE then
        addStat(player, "UNHAPPINESS", -10)
    end

end

function EntertainYourself.DoctorTwo(data, player)
    if player:getPerkLevel(Perks.Doctor) <= 3 then
        addXp(player, Perks.Doctor, 4);
    else
        addXp(player, Perks.Doctor, 2);
    end

    local SaySomethingDoc = ZombRand(1,22);
    if SaySomethingDoc == 1 then
        EntertainYourself.say(player, "Okay, Done.");
    elseif SaySomethingDoc == 2 then
        EntertainYourself.say(player, "What in the hell I am doing with my life.");
    elseif SaySomethingDoc == 3 then
        EntertainYourself.say(player, "Is this real life.");
    elseif SaySomethingDoc == 4 then
        EntertainYourself.say(player, "Fuuuuuuuu.... my life.");
    elseif SaySomethingDoc == 5 then
        EntertainYourself.say(player, "Done and done!");
    elseif SaySomethingDoc == 6 then
        EntertainYourself.say(player, "Im pretty good at this.");
    elseif SaySomethingDoc == 7 then
        EntertainYourself.say(player, "Hehehehe, yeah, this is my life now.");
    elseif SaySomethingDoc == 8 then
        EntertainYourself.say(player, "Nice");
    elseif SaySomethingDoc == 9 then
        EntertainYourself.say(player, "Someday someone is doing this to me.");
    elseif SaySomethingDoc == 10 then
        EntertainYourself.say(player, "I want to get off this ride!");
    elseif SaySomethingDoc == 11 then
        EntertainYourself.say(player, "I need a drink.");
    elseif SaySomethingDoc == 12 then
        EntertainYourself.say(player, "Guts Guts Guts.");
    elseif SaySomethingDoc == 13 then
        EntertainYourself.say(player, "Like that General used to say : GUTS!");
    elseif SaySomethingDoc == 14 then
        EntertainYourself.say(player, "Glory! Glory! Halleluja!");
    elseif SaySomethingDoc == 15 then
        EntertainYourself.say(player, "Got to be strong.");
    elseif SaySomethingDoc == 16 then
        EntertainYourself.say(player, "Ahh, DONE!");
    elseif SaySomethingDoc == 17 then
        EntertainYourself.say(player, "Wow, that was intense.");
    elseif SaySomethingDoc == 18 then
        EntertainYourself.say(player, "Poor thing.");
    elseif SaySomethingDoc == 19 then
        EntertainYourself.say(player, "Huh, Done.");
    elseif SaySomethingDoc == 20 then
        EntertainYourself.say(player, "Allrighty then.");
    elseif SaySomethingDoc == 21 then
        EntertainYourself.say(player, "I miss my cat.");
    else
        EntertainYourself.say(player, "Finally!");
    end
    addStat(player, "STRESS", 0.2)
    addStat(player, "FATIGUE", 0.15)
    if ZombRand(100) == 0 then
        scratch(player, BodyPartType.Hand_L)
    end
    if ZombRand(100) == 0 then
        scratch(player, BodyPartType.Hand_R)
    end

    local profession = player:getDescriptor():getCharacterProfession();
    if profession == CharacterProfession.DOCTOR then
        addStat(player, "UNHAPPINESS", -15)
    elseif profession == CharacterProfession.NURSE then
        addStat(player, "UNHAPPINESS", -10)
    end

end

function EntertainYourself.DoctorThree(data, player)
   if player:getPerkLevel(Perks.Doctor) <= 4 then
        addXp(player, Perks.Doctor, 4);
    else
        addXp(player, Perks.Doctor, 2);
    end

    local SaySomethingDoc = ZombRand(1,22);
    if SaySomethingDoc == 1 then
        EntertainYourself.say(player, "This used to be a human.");
    elseif SaySomethingDoc == 2 then
        EntertainYourself.say(player, "What in the hell I am doing with my life.");
    elseif SaySomethingDoc == 3 then
        EntertainYourself.say(player, "Is this real life.");
    elseif SaySomethingDoc == 4 then
        EntertainYourself.say(player, "Fuuuuuuuu.... my life.");
    elseif SaySomethingDoc == 5 then
        EntertainYourself.say(player, "Done and done!");
    elseif SaySomethingDoc == 6 then
        EntertainYourself.say(player, "Im pretty good at this.");
    elseif SaySomethingDoc == 7 then
        EntertainYourself.say(player, "Hehehehe, yeah, this is my life now.");
    elseif SaySomethingDoc == 8 then
        EntertainYourself.say(player, "Why GOD, Why?");
    elseif SaySomethingDoc == 9 then
        EntertainYourself.say(player, "Someday someone is doing this to me.");
    elseif SaySomethingDoc == 10 then
        EntertainYourself.say(player, "I want to get off this ride!");
    elseif SaySomethingDoc == 11 then
        EntertainYourself.say(player, "I need a drink.");
    elseif SaySomethingDoc == 12 then
        EntertainYourself.say(player, "Guts Guts Guts.");
    elseif SaySomethingDoc == 13 then
        EntertainYourself.say(player, "Like that General used to say : GUTS!");
    elseif SaySomethingDoc == 14 then
        EntertainYourself.say(player, "Glory! Glory! Halleluja!");
    elseif SaySomethingDoc == 15 then
        EntertainYourself.say(player, "Got to be strong.");
    elseif SaySomethingDoc == 16 then
        EntertainYourself.say(player, "Ahh, DONE!");
    elseif SaySomethingDoc == 17 then
        EntertainYourself.say(player, "GOD IS NOT REAL!.");
    elseif SaySomethingDoc == 18 then
        EntertainYourself.say(player, "I don't wanna live anymore.");
    elseif SaySomethingDoc == 19 then
        EntertainYourself.say(player, "Huh, Done.");
    elseif SaySomethingDoc == 20 then
        EntertainYourself.say(player, "Allrighty then.");
    elseif SaySomethingDoc == 21 then
        EntertainYourself.say(player, "I miss my cat.");
    else
        EntertainYourself.say(player, "Finally!");
    end

    if ZombRand(100) == 0 then
        scratch(player, BodyPartType.Hand_L)
    end
    if ZombRand(100) == 0 then
        scratch(player, BodyPartType.Hand_R)
    end

    local DisectFoodPoison = player:getBodyDamage():getFoodSicknessLevel();
    local DisectSickRoll = ZombRand(1,10);
    if DisectSickRoll == 2 and player:HasTrait("SSick1") then
        player:getBodyDamage():setFoodSicknessLevel(DisectFoodPoison + 65);
        addStat(player, "STRESS", 0.25)
        addStat(player, "FATIGUE", 0.15)
    elseif DisectSickRoll == 4 and player:HasTrait("SSick5") then
        player:getBodyDamage():setFoodSicknessLevel(DisectFoodPoison + 45);
        addStat(player, "STRESS", 0.3)
        addStat(player, "FATIGUE", 0.2)
    elseif DisectSickRoll == 6 and player:HasTrait("SSick5") then
        player:getBodyDamage():setFoodSicknessLevel(DisectFoodPoison + 25);
        addStat(player, "STRESS", 0.35)
        addStat(player, "FATIGUE", 0.25)
    elseif DisectSickRoll == 8 and player:HasTrait("SSick5") then
        player:getBodyDamage():setFoodSicknessLevel(DisectFoodPoison + 15);
        addStat(player, "STRESS", 0.4)
        addStat(player, "FATIGUE", 0.3)
    else
        player:getBodyDamage():setFoodSicknessLevel(DisectFoodPoison + 15);
        addStat(player, "STRESS", 0.2)
        addStat(player, "FATIGUE", 0.1)
    end

    local profession = player:getDescriptor():getCharacterProfession();
    if profession == CharacterProfession.DOCTOR then
        addStat(player, "UNHAPPINESS", -15)
    elseif profession == CharacterProfession.NURSE then
        addStat(player, "UNHAPPINESS", -10)
    end

end
