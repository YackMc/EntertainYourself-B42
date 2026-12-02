require "EntertainYourself/Effects"
require "ActionManager"

local addStat = EntertainYourself.addStat

local function hasMusicalHearing(player)
    return player:hasTrait(CharacterTrait.get(ResourceLocation.of("spoonenyo:spoonmusic")))
end

local function giveItem(player, fullType)
    Actions.addOrDropItem(player, instanceItem(fullType))
end

function EntertainYourself.LearnFlute(data, player)
    local rollerinoLF = ZombRand(1,120);
    if rollerinoLF == 11 then
       player:learnRecipe("EYOPlayWhyAreWeHere");
    elseif rollerinoLF == 22 then
       player:learnRecipe("EYOPlayDearMama");
    elseif rollerinoLF == 33 then
       player:learnRecipe("EYOPlayComeBackPaul");
    elseif rollerinoLF == 44 then
       player:learnRecipe("EYOPlayOhJohnny");
    elseif rollerinoLF == 55 then
       player:learnRecipe("EYOPlayWaterCaveMelody");
    elseif rollerinoLF == 66 then
       player:learnRecipe("EYOPlaySongOfTheBirds");
    elseif rollerinoLF == 77 then
       player:learnRecipe("EYOPlayPettyLove");
    elseif rollerinoLF == 88 then
       player:learnRecipe("EYOPlayWolfWontCry");
    elseif rollerinoLF == 90 then
       player:learnRecipe("EYOPlayMountainRiver");
    elseif rollerinoLF == 91 then
       player:learnRecipe("EYOPlayWinterAgony");
    elseif rollerinoLF == 92 then
       player:learnRecipe("EYOPlaySilentNight");
    elseif rollerinoLF == 93 then
       player:learnRecipe("EYOPlayFavoriteSon");
    elseif rollerinoLF == 101 then
       player:learnRecipe("EYOPlayGoodToBeAlive");
    elseif rollerinoLF == 102 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlayMelodyOfTheSun");
    elseif rollerinoLF == 103 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlayDaysGone");
    elseif rollerinoLF == 104 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlayHappySummerTimes");
    elseif rollerinoLF == 105 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlayIndianDream");
    end
    local rollerinoFluteLearn = ZombRand(1,7);
    if rollerinoFluteLearn == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoFluteLearn == 2 then
        addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoFluteLearn == 3 then
       addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoFluteLearn == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoFluteLearn == 5 then
        addStat(player, "UNHAPPINESS", -6)
    else
        addStat(player, "UNHAPPINESS", -8)
    end
    addStat(player, "FATIGUE", 0.15)
end

function EntertainYourself.FluteStuff(data, player)
    local rollerinoFluteSong = ZombRand(1,7);
    if rollerinoFluteSong == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoFluteSong == 2 then
        addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoFluteSong == 3 then
       addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoFluteSong == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoFluteSong == 5 then
        addStat(player, "UNHAPPINESS", -6)
    else
        addStat(player, "UNHAPPINESS", -8)
    end
    addStat(player, "FATIGUE", 0.15)
end

function EntertainYourself.LearnBanjo(data, player)
    local rollerinoBBB = ZombRand(1,150);
    if rollerinoBBB == 111 then
       giveItem(player, "SpoonEnYo.BanjoBroken")
    else
        giveItem(player, "Base.Banjo")
    end
    local rollerinoLB = ZombRand(1,120);
    if rollerinoLB == 11 then
       player:learnRecipe("EYOPlayErwinsRumble");
    elseif rollerinoLB == 22 then
       player:learnRecipe("EYOPlaySluttyDog");
    elseif rollerinoLB == 33 then
       player:learnRecipe("EYOPlayMoonCreek");
    elseif rollerinoLB == 44 then
       player:learnRecipe("EYOPlayAlphaRiders");
    elseif rollerinoLB == 55 then
       player:learnRecipe("EYOPlayAngryBlacksmith");
    elseif rollerinoLB == 66 then
       player:learnRecipe("EYOPlayBadOmen");
    elseif rollerinoLB == 77 then
       player:learnRecipe("EYOPlayHayHayHay");
    elseif rollerinoLB == 88 then
       player:learnRecipe("EYOPlayAppletreesAndCorn");
    elseif rollerinoLB == 90 then
       player:learnRecipe("EYOPlayRoadToHeaven");
    elseif rollerinoLB == 100 then
       player:learnRecipe("EYOPlayOhCarlos");
    elseif rollerinoLB == 101 then
       player:learnRecipe("EYOPlayNewRome");
    elseif rollerinoLB == 102 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlayMelodyOfTheNight");
    elseif rollerinoLB == 103 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlayWindyBarn");
    elseif rollerinoLB == 104 and hasMusicalHearing(player) then
       player:learnRecipe("EYOPlaySouthernFuneral");
    end
    local rollerinoBanjoLearn = ZombRand(1,7);
    if rollerinoBanjoLearn == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoBanjoLearn == 2 then
        addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoBanjoLearn == 3 then
       addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoBanjoLearn == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoBanjoLearn == 5 then
        addStat(player, "UNHAPPINESS", -6)
    else
        addStat(player, "UNHAPPINESS", -8)
    end
    addStat(player, "FATIGUE", 0.1)
end

function EntertainYourself.BanjoStuff(data, player)
    local rollerinoBB = ZombRand(1,150);
    if rollerinoBB == 111 then
       giveItem(player, "SpoonEnYo.BanjoBroken")
    else
        giveItem(player, "Base.Banjo")
    end
    local rollerinoBanjoSong = ZombRand(1,7);
    if rollerinoBanjoSong == 1 then
        addStat(player, "UNHAPPINESS", -1)
    elseif rollerinoBanjoSong == 2 then
        addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoBanjoSong == 3 then
       addStat(player, "UNHAPPINESS", -3)
    elseif rollerinoBanjoSong == 4 then
        addStat(player, "UNHAPPINESS", -6)
    elseif rollerinoBanjoSong == 5 then
        addStat(player, "UNHAPPINESS", -6)
    else
        addStat(player, "UNHAPPINESS", -8)
    end
    addStat(player, "FATIGUE", 0.1)
end
