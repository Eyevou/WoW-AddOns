--[[Special thanks:
	Treesus-Anetheron, Beta Tester!
	Allcoast for Bug reporting!
]]--

-- IsInLFGDungeon()
-- IsPartyLFG()
-- IsLFGComplete()
-- GetNumGroupMembers()
-- QueueStatusButton

local RRQ_PopOnlyAfterDungeon = true
local rrq_pvp_test = false
local running = false

if GetUnitName("player") == "Metsik"
	or GetUnitName("player") == "Lanfor"
	or GetUnitName("player") == "Urath"
	or GetUnitName("player") == "Eyevou" then
	REQUEUE_SAYTHANKS_CUSTOM = "Search on curseforge for 'Rapid Requeue'. It's an addon I made for dungeoneering. Thanks guys! ;)"
end

-- Appears w/LFGDungeonReadyDialog providing a countdown
local timerFrame = CreateFrame("Frame", "LFGTimerFrame", LFGDungeonReadyDialog)
timerFrame:SetSize(20, 20)
timerFrame:SetPoint("TOP", LFGDungeonReadyDialog, "TOPLEFT", 23, -12)
timerFrame.bg = timerFrame:CreateTexture(nil, "BACKGROUND")
timerFrame.bg:SetAllPoints(true)
timerFrame.bg:SetColorTexture(0, 0, 0, 0.5)
timerFrame.text = timerFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
timerFrame.text:SetPoint("CENTER", timerFrame, "CENTER", 0, 0)
timerFrame.text:SetText("")

local timerFrame1 = CreateFrame("Frame", "LFGTimerFrame1", LFGDungeonReadyStatus)
timerFrame1:SetSize(20, 20)
timerFrame1:SetPoint("TOP", LFGDungeonReadyStatus, "TOPLEFT", 23, -12)
timerFrame1.bg = timerFrame1:CreateTexture(nil, "BACKGROUND")
timerFrame1.bg:SetAllPoints(true)
timerFrame1.bg:SetColorTexture(0, 0, 0, 0.5)
timerFrame1.text = timerFrame1:CreateFontString(nil, "OVERLAY", "GameFontNormal")
timerFrame1.text:SetPoint("CENTER", timerFrame1, "CENTER", 0, 0)
timerFrame1.text:SetText("")

-- Checkbox inside the PVEFrame window / C_PlayerInfo.IsPlayerInChromieTime() 
if C_PlayerInfo.IsPlayerInChromieTime()  then 
	local LFD_RR_checkbox = CreateFrame("CheckButton", "LFDStaticPopupbutton", LFDQueueFrame, "ChatConfigCheckButtonTemplate")
	LFD_RR_checkbox:SetPoint("TOP", LFDQueueFrame, "TOPLEFT", 260, -402)
	LFD_RR_checkbox:SetScript("OnClick", function(self)
   		if self:GetChecked() then
       		LFD_RR_checkboxChecked = true
   		else
       		LFD_RR_checkboxChecked = nil
   		end
	end)
	LFD_RR_checkbox:SetScript("OnEnter", function(self)
   		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
   		GameTooltip:SetText(""..REQUEUE_ExpandDesc1, 1, 1, 1)
   		GameTooltip:AddLine(""..REQUEUE_ExpandDesc2, nil, nil, nil, true)
   		GameTooltip:Show()
	end)
	LFD_RR_checkbox:SetScript("OnLeave", function(self)
    	GameTooltip:Hide()
	end)
end

local f = CreateFrame("Frame", "ReQueueFrame", UIParent)
-- PvE
f:RegisterEvent("UPDATE_INSTANCE_INFO")
f:RegisterEvent("GROUP_LEFT")
f:RegisterEvent("LFG_COMPLETION_REWARD")
f:RegisterEvent("LFG_QUEUE_STATUS_UPDATE")
-- PvP
f:RegisterEvent("PLAYER_DEAD")
-- Trial of Style
f:RegisterEvent("CHAT_MSG_LOOT")
f:RegisterEvent("GROUP_ROSTER_UPDATE")
-- Pet Battles
f:RegisterEvent("PET_BATTLE_CLOSE")
f:RegisterEvent("PET_BATTLE_QUEUE_STATUS")
f:RegisterEvent("PET_BATTLE_QUEUE_PROPOSAL_ACCEPTED")
-- LFG related events
f:RegisterEvent("LFG_PROPOSAL_SHOW")
f:RegisterEvent("LFG_OFFER_CONTINUE")
f:RegisterEvent("LFG_PROPOSAL_DONE") -- success
f:RegisterEvent("LFG_PROPOSAL_FAILED")
f:RegisterEvent("LFG_PROPOSAL_SUCCEEDED")
f:RegisterEvent("SHOW_LFG_EXPAND_SEARCH_PROMPT")
-- Follower/Specific Dungeon Events
f:RegisterEvent("BOSS_KILL")

local function ReQueueFrame_OnEvent(self, event, ...)

	if event == "GROUP_LEFT" then
		--This is for only showing after an instance finishes and you leave.
		if RRQ_PopOnlyAfterDungeon then
			Random_ReQueue_OnceRun_Frame_LocVar = 1
			if not delveTimer then
				RRQ_GroupFrameShow()
			else
				RR_OptionsFrame:Hide()
			end
			RRQOnUpdateFilter_Timer = true
		else
			Random_ReQueue_OnceRun_Frame_LocVar = nil
		end
	end
	if event == "UPDATE_INSTANCE_INFO" then
		if not RRQ_PopOnlyAfterDungeon then
			if not IsInInstance() then
				RRQ_GroupFrameShow()
			end
		end
		-- Multi-dungeon and BOSS_KILL var handling. 
		RR_FrameCheckReset()
	end
	if event == "LFG_COMPLETION_REWARD" then
		RR_OptionsFrame:Show()
		RRQ_PVEFrameCloseButton_NoInstanceLock = nil
	end
	if event == "LFG_QUEUE_STATUS_UPDATE" then
		if not IsInInstance() and RRQ_PVEFrameCloseButton_NoInstanceLock == nil and PVEFrame then
			PVEFrameCloseButton:Click()
			RRQ_PVEFrameCloseButton_NoInstanceLock = 1
		end
	end
	--Used in PvP only.
	if event == "PLAYER_DEAD" then
		if rrq_pvp_test then
			RepopMe()
		end
	end
	-- Trial of Style related checks
	if event == "CHAT_MSG_LOOT" or "GROUP_ROSTER_UPDATE" then
	
		local name, instanceType, difficultyID, difficultyName, maxPlayers, dynamicDifficulty, isDynamic, instanceID, instanceGroupSize, LFGDungeonID = GetInstanceInfo()

		if instanceID == 1744 then
			C_Timer.After(1, RRQ_TrialOfStyle_Timer)
		end
		
	end
	-- Pet Battles
	if event == "PET_BATTLE_CLOSE" then
		if RRQ_PVP_PETBATTLE_TRIGGER ~= nil then 
			CollectionsJournal:Show()
			CollectionsJournalTab2:Click()
			RRQ_PetJournalCloseButton_Lock = nil
			RRQ_PVP_PETBATTLE_TRIGGER = nil
		end
	end
	if event == "PET_BATTLE_QUEUE_STATUS" then
		if RRQ_PetJournalCloseButton_Lock == nil and PetJournal then
			CollectionsJournalCloseButton:Click()
			RRQ_PetJournalCloseButton_Lock = 1
		end
	end
	if event == "PET_BATTLE_QUEUE_PROPOSAL_ACCEPTED" then
		RRQ_PVP_PETBATTLE_TRIGGER = 1
	end

	if event == "LFG_PROPOSAL_FAILED" or "LFG_PROPOSAL_SUCCEEDED" then
		countdown = nil
		running = false
	end

	if event == "LFG_PROPOSAL_SHOW" then
		if not IsInInstance() then
			if not LFGDungeonReadyDialog:IsShown() and not LFGDungeonReadyStatus:IsShown() then
				countdown = nil
				running = false
			end
		end
	end
	if event == "SHOW_LFG_EXPAND_SEARCH_PROMPT" then
		-- When in ChromieTime StaticPopup1 appears asking to expand the dungeon pool every 5 mins. 
		-- This function automates the desired behavior with the checkbox in PVEFrame.
		if StaticPopup1:IsShown() then
		
			RRpopupText = StaticPopup1Text:GetText() 
			RRisLFDexpandmsg = string.find(RRpopupText, REQUEUE_DungeonFinderText) ~= nil

			if RRisLFDexpandmsg then
				countdown = nil
				running = false
				if LFD_RR_checkboxChecked then
					StaticPopup1Button1:Click()
				else
					StaticPopup1:Hide()
				end
			end
		end
	end
	if event == "BOSS_KILL" then
		local InstanceName, _, difficultyID, ScenarioType, _, _, _, instanceID = GetInstanceInfo()
		-- 205 = Follower Dungeon; 
		-- 208 = Delves;
		-- 19 = Special Event Dungeons? (It's what Ahune is)
		-- 1 = "Normal"/Just walked in
		if difficultyID == 205 or difficultyID == 1  or difficultyID == 19 then
			if IsInGroup() then
				RR_FollowerStaticDungeonBossKillCheck()
			end
		end
	end
end

function RRQ_TrialOfStyle_Timer()
	if IsInLFGDungeon() and IsLFGComplete() then
		if not RR_OptionsFrame:IsShown() then
			RRQ_SlashCommand()
		end
	end
end

function RRQ_ClickFrame()
	LFDQueueFrameFindGroupButton:Click()
end

function ReQueueFrame_OnUpdate(self, elapsed)
	local _, InstanceType = IsInInstance()

	-- Timer function for LFG Window, triggered after a dungeon.
	if RRQOnUpdateFilter_Timer and not IsInInstance() then
		if LFDParentFrame:IsShown() then
			C_Timer.After(3, RRQOnUpdateFilter_Timer_function)
			RRQOnUpdateFilter_Timer = nil
		end
	end

	--PvP Related, off by default
	if rrq_pvp_test then
		if GetBattlefieldInstanceExpiration() > 0 and GetBattlefieldInstanceExpiration() < 119400 then
			LeaveBattlefield()
			--Screenshot()
		end
	end

	--Delves Stuff
	if delveTimer == nil then
		if InstanceType == "scenario" then
			if C_PartyInfo.IsDelveInProgress() or C_PartyInfo.IsDelveComplete() then
				delveTimer = 1
			end
		elseif InstanceType == "none" then
			RR_OptionsFrame:Hide()
		end
	elseif delveTimer == 1 then
		if InstanceType == "none" then
			RR_OptionsFrame:Hide()
			delveTimer = nil
		end
		if C_PartyInfo.IsDelveComplete() then
			RR_OptionsFrame:Show()
			delveTimer = nil
		end
	end
end

function RRQ_GroupFrameShow()
	if not UnitOnTaxi("player") then
		-- The following allows the frame to inherit the proper frame attributes upon login.
		if Random_ReQueue_OnceRun_Frame_LocVar == nil then
			PVEFrame_ShowFrame("GroupFinderFrame", LFDParentFrame)
			Random_ReQueue_OnceRun_Frame_LocVar = 1
		end
		if IsInInstance() then
			-- This toggles the frame on and back off, to set positioning, then shows a persistent frame. The final line fixes any graphical errors.
			PVEFrame_ShowFrame("GroupFinderFrame", LFDParentFrame)
			PVEFrame_ToggleFrame("GroupFinderFrame", LFDParentFrame)
			PVEFrame:Show()
			PVEFrameTab1:Click()
		end
		-- Adventure Guide is such a pain.
		if EncounterJournal then 
			return nil;
		end
		-- the whole function below is so this addon doesn't step on the toes of other Group Finder addons.
		if not (GroupFinderFrameGroupButton2:IsShown() or GroupFinderFrameGroupButton3:IsShown()) then
			LFDParentFrame:Show()
		end
		RRQ_PVEFrameCloseButton_NoInstanceLock = nil
	end
end

function RRQOnUpdateFilter_Timer_function()
	PVEFrame_ToggleFrame("GroupFinderFrame", LFDParentFrame)
	PVEFrame_ShowFrame("GroupFinderFrame", LFDParentFrame)
end

function RRQ_SlashCommand()
	if RR_OptionsFrame:IsShown() then
		RR_OptionsFrame:Hide()
	else
		RR_OptionsFrame:Show()
	end
end

function RR_LeaveParty_Check()
	if C_PartyInfo.IsDelveInProgress() or C_PartyInfo.IsDelveComplete() then
		C_PartyInfo.DelveTeleportOut()
	else
		C_PartyInfo.LeaveParty()
	end
	if InstanceBossKillCount ~= nil then
		InstanceBossKillCount = nil
	end
end

function RR_FollowerStaticDungeonBossKillCheck()
	RR_12_DungeonList()
end

function RRDungeonBossCountdown(v)
	if InstanceBossKillCount ~= nil then
		InstanceBossKillCount = math.floor(InstanceBossKillCount+1)
	end
	if InstanceBossKillCount == nil then 
		InstanceBossKillCount = 1
	end
	if InstanceBossKillCount >= v then
		RR_OptionsFrame:Show()
		InstanceBossKillCount = nil
	end
end

function RR_FrameCheckReset()
	if InstanceBossKillCount ~= nil then
		InstanceBossKillCount = nil
	end
	if IsInInstance() then
		if RR_OptionsFrame then
			RR_OptionsFrame:Hide()
		end
		if PVEFrame:IsShown() then
			PVEFrame_ToggleFrame("GroupFinderFrame", LFDParentFrame)
		end
	end
end

-- OnUpdate for LFGTimerFrame/LFGTimerFrame1
timerFrame:SetScript("OnUpdate", function(self, elapsed)
    if LFGDungeonReadyDialog and running == false then
        running = true
		if countdown == nil then
	        countdown = 40
		end
    end
    if running then
        countdown = countdown - elapsed
        if countdown <= 0 then
            countdown = 0
            running = false
        end
        self.text:SetText(string.format("%d", math.abs(countdown)))
    end
end)
timerFrame1:SetScript("OnUpdate", function(self, elapsed)
    if running then
        countdown = countdown - elapsed
        if countdown <= 0 then
            countdown = 0
            running = false
        end
        self.text:SetText(string.format("%d", math.abs(countdown)))
    end
end)

SLASH_RR1 = "/rr"
SlashCmdList["RR"] = RRQ_SlashCommand;
SLASH_RR2 = "/rapidrequeue"
SlashCmdList["RAPIDREQUEUE"] = RRQ_SlashCommand;
SLASH_RR3 = "/requeue"
SlashCmdList["REQUEUE"] = RRQ_SlashCommand;

f:SetScript("OnEvent", ReQueueFrame_OnEvent)
f:SetScript("OnUpdate", ReQueueFrame_OnUpdate)