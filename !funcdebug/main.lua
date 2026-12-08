local f = CreateFrame("Frame", "funcdebug_Frame", UIParent)

f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("RAID_ROSTER_UPDATE")
f:RegisterEvent("GROUP_FORMED")
f:RegisterEvent("GROUP_LEFT")
--f:RegisterEvent("PLAYER_LOSES_VEHICLE_DATA")
--f:RegisterEvent("PLAYER_GAINS_VEHICLE_DATA")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("PET_BATTLE_OPENING_START")
f:RegisterEvent("PET_BATTLE_OVER")
f:RegisterEvent("PLAYER_IN_COMBAT_CHANGED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
--f:RegisterEvent("VEHICLE_UPDATE")

if select(4, GetBuildInfo()) > 120000 then
	IsRetail = true
elseif select(4, GetBuildInfo()) > 16000 and select(4, GetBuildInfo()) < 20000 then
	IsWoWForever = true
else
	IsClassic = true
end

local function funcdebug_Frame_OnEvent(self, event, ...)		
	if event == "ADDON_LOADED" then
		if funcdebug_ToggleOnce == nil then
			funcdebug_Frame:Show()
			if not UnitIsGroupLeader("player") then
				funcdebug_LeavePartyX:Hide()
			end
			funcdebug_ToggleOnce = 1
		end
		if IsClassic then
			funcdebug_DisplayLUA:Hide()
		end
		MainMenuMicroButton.NotificationOverlay:Hide()
	end
	if event == "GROUP_FORMED" then
		if UnitIsGroupLeader("player") and IsRetail then
	--		funcdebug_ConvertToRaidButton:Show()
		end
		funcdebug_LeavePartyX:Show()
	end
	if event == "RAID_ROSTER_UPDATE" then
		if IsRetail then
	--		funcdebug_ConvertToRaidButton:Hide()
		end
	end
	if event == "GROUP_LEFT" then
		funcdebug_LeavePartyX:Hide()
		if IsRetail then
	--		funcdebug_ConvertToRaidButton:Hide()
		end
	end
	if event == "PET_BATTLE_OVER" then
		funcdebug_Frame:Show()
	end
	if event == "PET_BATTLE_OPENING_START" then
		funcdebug_Frame:Hide()
	end

	if event == "PLAYER_ENTERING_WORLD" then
		if IsClassic then
			LFGListingFrame:HookScript("OnShow", function(self) LFGListingActivityView_OnPlayStyleSelectedInternal(LFGListingFrameActivityView, 2) end)
		end
	end

end

function funcdebug(arg1)
	ChatFrame6:AddMessage(arg1)
end

function funcdebug_Frame_OnUpdate()
	if funcdebug_Frame:IsShown() then
		if OverrideActionBar:IsShown() and OverrideActionBarTrigger == nil then
			funcdebug_Frame:Hide()
			OverrideActionBarTrigger = true
		end
	else
		if not OverrideActionBar:IsShown() and OverrideActionBarTrigger == true then
			funcdebug_Frame:Show()
			OverrideActionBarTrigger = nil
		end
	end
end

function funcdebug_LeavePartyCheck()
	if IsClassic then
		LeaveParty()
	else
		C_PartyInfo.LeaveParty()
	end
end

f:SetScript("OnEvent", funcdebug_Frame_OnEvent)
f:SetScript("OnUpdate", funcdebug_Frame_OnUpdate)