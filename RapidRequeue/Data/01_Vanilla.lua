function RR_01_DungeonList()
	local InstanceName, _, difficultyID, ScenarioType, _, _, _, instanceID = GetInstanceInfo()

    if InstanceName == "Ragefire Chasm" then
		RRDungeonBossCountdown(3)
		return;
	end
    if InstanceName == "The Deadmines" then
		RRDungeonBossCountdown(5)
		return;
	end
    if InstanceName == "Wailing Caverns" then
		RRDungeonBossCountdown(5)
		return;
	end
    if InstanceName == "Shadowfang keep" then
		RRDungeonBossCountdown(5)
		return;
	end
	if InstanceName == "Blackfathom Deeps" then
		RRDungeonBossCountdown(8)
		return;
	end
	if InstanceName == "Stormwind Stockade" then
		RRDungeonBossCountdown(3)
		return;
	end
	if InstanceName == "Gnomeregan" then
		RRDungeonBossCountdown(3)
		return;
	end
	if InstanceName == "Scarlet Halls" then
		RRDungeonBossCountdown(3)
		return;
	end
	if InstanceName == "Scarlet Monastery" then
		RRDungeonBossCountdown(3)
		return;
	end
	if InstanceName == "Maraudon" then
		RRDungeonBossCountdown(1)
		return;
	end
	if InstanceName == "Razorfen Kraul" then
		RRDungeonBossCountdown(5)
		return;
	end
end

--[[ List:
-Ragefire Chasm
-The Deadmines
-Wailing Caverns
-Shadowfang Keep
-Stormwind Stockade
-Blackfathom Deeps
-Gnomeregan
-Scarlet Halls
-Scarlet Monastery
-Razorfen Kraul
-Maraudon
Earth Song Falls
Razorfen Downs
Dire Maul
Capital Gardens
Scholomance
Uldaman
Stratholme
Service Entrance
Zul'Farrak
Blackrock Depths
Upper City
Sunken Temple
Lower Blackrock Spire

Raids:
Ruins of Ahn'Qiraj
Molten Core
Blackwing Lair
Temple of Ahn'Qiraj
Naxxramas]]