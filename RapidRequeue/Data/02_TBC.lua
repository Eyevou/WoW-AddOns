function RR_02_DungeonList()
    local InstanceName, _, difficultyID, ScenarioType, _, _, _, instanceID = GetInstanceInfo()

    if InstanceName == "Hellfire Citadel: Ramparts" then
        RRDungeonBossCountdown(3)
        return;
    end
    if InstanceName == "Hellfire Citadel: The Blood Furnace" then
        RRDungeonBossCountdown(3)
        return;
    end
    if InstanceName == "Coilfang: The Slave Pens" then
        if ScenarioType == "Event" then
            RRDungeonBossCountdown(1) -- Ahune Event
        else
            RRDungeonBossCountdown(3)
        end
    end

    RR_01_DungeonList()
end

--[[ list
Hellfire Ramparts
Blood Furnace
Slave Pens
Underbog
Mana-Tombs
Auchenai Crypts
Escape from Durnholde Keep
Sethekk Halls
Shadow Labyrinth
Shattered Halls
The Botanica
The Mechanar
The Steamvault
Magisters' Terrace
Opening of the Dark Portal
The Arcatraz

raids:
Karazhan
Gruul's Lair
Magtheridon's Lair
Serpentshrine Cavern
Tempest Keep:
Battle for Mount Hyjal
Black Temple
Sunwell Plateau
Zul'Aman (removed)
]]