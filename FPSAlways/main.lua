local f = CreateFrame("Frame", "FPSAlways_Frame", UIParent)
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("CINEMATIC_START")
f:RegisterEvent("CINEMATIC_STOP")

if select(4, GetBuildInfo()) > 120000 then
	IsRetail = true
elseif select(4, GetBuildInfo()) > 16000 and select(4, GetBuildInfo()) < 20000 then
	IsWoWForever = true
else
	IsClassic = true 
end

local function FPSAlways_Frame_OnEvent(self, event, ...)
	if event == "ADDON_LOADED" then
		if IsRetail or IsWoWForever then
			if FPSAlways_ToggleOnce == nil then
				FramerateFrame:Toggle()
				FPSAlways_ToggleOnce = 1
			end
			MainMenuMicroButton.NotificationOverlay:Hide()
		else
			if FPSAlways_ToggleOnce == nil then
				ToggleFramerate()
				FPSAlways_ToggleOnce = 1
			end
		end
	end
	if event == "CINEMATIC_START" then
		if IsClassic then
			if FramerateFrame:IsShown() then
				FramerateFrame:Toggle()
			end
		end
	end

	if event == "CINEMATIC_STOP" then
		if select(4, GetBuildInfo()) > 120000 then
			if not FramerateFrame:IsShown() then
				FramerateFrame:Toggle()
			end
		end
	end
end

f:SetScript("OnEvent", FPSAlways_Frame_OnEvent)