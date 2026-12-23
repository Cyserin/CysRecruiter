-- Cys's Guild Recruiter: minimap button (left-click: recruiter window, right-click: settings, drag to move)
local ADDON, ns = ...

local btn
local LOGO = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Logo"

local function Place()
    local angle = math.rad(CysRecruiterDB.minimapAngle or 215)
    local r = (Minimap:GetWidth() / 2) + 6
    btn:ClearAllPoints()
    btn:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
end

local function OnDragUpdate()
    local mx, my = Minimap:GetCenter()
    local cx, cy = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    CysRecruiterDB.minimapAngle = math.deg(math.atan2(cy / scale - my, cx / scale - mx)) % 360
    Place()
end

local function Build()
    btn = CreateFrame("Button", "CysRecruiterMinimapButton", Minimap)
    -- standard LibDBIcon-style footprint, so it sits right next to other minimap buttons and button collectors
    btn:SetSize(31, 31)
    btn:SetFrameStrata("MEDIUM")
    btn:SetFrameLevel(8)
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:RegisterForDrag("LeftButton")

    local ICON = 20
    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetSize(ICON, ICON)
    icon:SetPoint("CENTER")
    icon:SetTexture(LOGO)
    local hl = btn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetSize(ICON, ICON)
    hl:SetPoint("CENTER")
    hl:SetTexture(LOGO)
    hl:SetBlendMode("ADD")
    hl:SetAlpha(0.35)

    btn:SetScript("OnClick", function(_, button)
        if button == "RightButton" then ns.OpenSettings() elseif ns.R then ns.R.Toggle() end
    end)
    btn:SetScript("OnDragStart", function(self) self:SetScript("OnUpdate", OnDragUpdate) end)
    btn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
    btn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("|cFFFFD100Cys's Guild Recruiter|r")
        if ns.R and ns.R.running then GameTooltip:AddLine("Recruiting", 0.2, 1, 0.4) end
        GameTooltip:AddLine("Left-click: open or close the recruiter", 1, 1, 1)
        GameTooltip:AddLine("Right-click: settings", 1, 1, 1)
        GameTooltip:AddLine("Drag: move around the minimap", 1, 1, 1)
        GameTooltip:AddLine("|cFF777777/cysrecruit minimap hides or shows this button|r")
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    Place()
end

function ns.UpdateMinimapButton()
    if ns.deferred or CysRecruiterDB.minimapHidden then
        if btn then btn:Hide() end
        return
    end
    if not btn then Build() end
    btn:Show()
end

function ns.ToggleMinimapButton()
    CysRecruiterDB.minimapHidden = not CysRecruiterDB.minimapHidden
    ns.UpdateMinimapButton()
    ns.Print(CysRecruiterDB.minimapHidden and "Minimap button hidden. /cysrecruit minimap brings it back." or "Minimap button shown.")
end
