function RR_12_DungeonList()
	local InstanceName, _, difficultyID, ScenarioType, _, _, _, instanceID = GetInstanceInfo()

	-- Midnight Dungeons
	if InstanceName == "Windrunner Spire" then
		RRDungeonBossCountdown(4)
	end
	if InstanceName == "Murder Row" then
		RRDungeonBossCountdown(4)
	end
	if InstanceName == "Den of Nalorakk" then
		RRDungeonBossCountdown(3)
	end
	if InstanceName == "Maisara Caverns" then
		RRDungeonBossCountdown(3)
	end
	if InstanceName == "The Blinding Vale" then
		RRDungeonBossCountdown(4)
	end
	if InstanceName == "Magisters' Terrace" then
		RRDungeonBossCountdown(4)
	end
	if InstanceName == "Nexus-Point Xenas" then
		RRDungeonBossCountdown(3)
	end
	if InstanceName == "Voidscar Arena" then
		RRDungeonBossCountdown(3)
	end
	-- 12.1.0
	if InstanceName == "Altar of Fangs" then
		RRDungeonBossCountdown(3)
	end

	RR_11_DungeonList()
end

--[[ List:
Magisters' Terrace
Murder Row
Windrunner Spire
Den of Nalorakk
Maisara Caverns
Blinding Vale
Nexus-Point Xenas
Voidscar Arena

Raids
Voidspire
The Dreamrift
March on Quel'Danas]]