--------------------------------------------------------------------------------
-- Cys's Guild Recruiter - core
--
-- The standalone copy of Cys's UI's Guild Recruiter, for players who want the recruiter without the UI.
-- Recruiter.lua is the same code as CysUI/Modules/Recruit/CysRecruit.lua; this file gives it what Cys's UI
-- normally provides: saved settings, a settings window, the /ginvite copy box and a minimap button.
--
-- Running both: when Cys's UI is installed with its own Guild Recruiter switched on, this addon stays out of
-- the way (one recruiter is enough) and /cysrecruit opens Cys's UI's recruiter instead. Switch the module off
-- in /cui to use this one. Both talk on the same addon channel ("CysUIRec"), so guildies on either version
-- see each other under "Also recruiting", share who whispered whom and who recruited each new member, and only one
-- of them welcomes each new member.
--------------------------------------------------------------------------------
local ADDON, ns = ...
ns.ADDON = ADDON
local W, T = ns.W, ns.W.T

local GOLD = "|cFFFFD100"
function ns.Print(msg) DEFAULT_CHAT_FRAME:AddMessage(GOLD .. "Cys's Recruiter|r " .. msg) end

local issecret = issecretvalue
function ns.Secret(v) return issecret ~= nil and issecret(v) == true end

local function Version()
    local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    return get and get(ADDON, "Version") or "?"
end

--------------------------------------------------------------------------------
-- What Recruiter.lua expects from Cys's UI
--------------------------------------------------------------------------------
local CUI = { pages = {}, W = W }
ns.CUI = CUI

function CUI:RegisterPage(title, build, onShow)
    self.pages[#self.pages + 1] = { title = title, build = build, onShow = onShow }
end

function CUI:OpenConfig() ns.OpenSettings() end

-- Forever lets only the game's own code send guild invites, so Invite shows "/ginvite Name" to copy into chat.
do
    local copy
    local function ShowCopy(text)
        if not copy then
            copy = CreateFrame("Frame", "CysRecruiterInviteCopy", UIParent)
            copy:SetSize(320, 86)
            copy:SetPoint("CENTER", 0, 120)
            copy:SetFrameStrata("DIALOG")
            copy:EnableMouse(true)
            W.Texture(copy, "BACKGROUND", { T.bg[1], T.bg[2], T.bg[3], 0.96 }):SetAllPoints()
            W.Border(copy, 1, T.border, "BORDER")
            local title = W.Text(copy, 12, T.accent)
            title:SetPoint("TOPLEFT", 10, -8)
            title:SetText("Guild invite")
            local tip = W.Text(copy, 11, T.desc)
            tip:SetPoint("TOPLEFT", 10, -26)
            tip:SetText("Ctrl+C, then Enter, Ctrl+V, Enter")
            local holder = CreateFrame("Frame", nil, copy)
            holder:SetPoint("BOTTOMLEFT", 10, 10); holder:SetPoint("BOTTOMRIGHT", -10, 10); holder:SetHeight(24)
            W.Texture(holder, "BACKGROUND", T.field):SetAllPoints()
            W.Border(holder, 1, T.border, "BORDER")
            local eb = CreateFrame("EditBox", nil, holder)
            eb:SetPoint("TOPLEFT", 6, 0); eb:SetPoint("BOTTOMRIGHT", -6, 0)
            eb:SetFontObject(ChatFontNormal)
            eb:SetAutoFocus(false)
            eb:SetScript("OnEscapePressed", function() copy:Hide() end)
            eb:SetScript("OnEnterPressed", function() copy:Hide() end)
            eb:SetScript("OnTextChanged", function(s, user) if user then s:SetText(copy.text or ""); s:HighlightText() end end)
            eb:SetScript("OnKeyUp", function(_, key) if key == "C" and IsControlKeyDown() then copy:Hide() end end)
            copy.eb = eb
            local x = CreateFrame("Button", nil, copy)
            x:SetSize(20, 20); x:SetPoint("TOPRIGHT", -4, -4)
            x.t = W.CloseGlyph(x, { 1, 1, 1 })
            x:SetScript("OnClick", function() copy:Hide() end)
        end
        copy.text = text
        copy:Show()
        copy.eb:SetText(text)
        copy.eb:SetFocus()
        copy.eb:HighlightText()
    end
    function CUI.GuildInviteChat(name)
        if type(name) ~= "string" or name == "" then return end
        ShowCopy("/ginvite " .. name)
    end
end

--------------------------------------------------------------------------------
-- Settings window (/cysrecruit settings, the Settings link in the recruiter window, right-click the minimap button)
--------------------------------------------------------------------------------
local settings
local SET_W, SET_H, HEAD_H = 520, 600, 44

local function BuildSettings()
    local f = CreateFrame("Frame", "CysRecruiterSettings", UIParent)
    settings = f
    f:SetSize(SET_W, SET_H)
    f:SetPoint("CENTER", 0, 40)
    f:SetFrameStrata("HIGH")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:Hide()
    tinsert(UISpecialFrames, "CysRecruiterSettings") -- Escape closes it
    W.Texture(f, "BACKGROUND", { T.bg[1], T.bg[2], T.bg[3], 0.97 }):SetAllPoints()
    W.Border(f, 1, T.border, "BORDER")

    local header = CreateFrame("Frame", nil, f)
    header:SetPoint("TOPLEFT", 1, -1); header:SetPoint("TOPRIGHT", -1, -1)
    header:SetHeight(HEAD_H)
    W.Texture(header, "BACKGROUND", T.header):SetAllPoints()
    local hline = W.Texture(header, "BORDER", T.border)
    hline:SetPoint("BOTTOMLEFT"); hline:SetPoint("BOTTOMRIGHT"); hline:SetHeight(1)
    header:EnableMouse(true)
    header:RegisterForDrag("LeftButton")
    header:SetScript("OnDragStart", function() f:StartMoving() end)
    header:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)
    local icon = header:CreateTexture(nil, "ARTWORK")
    icon:SetSize(30, 30)
    icon:SetPoint("LEFT", 10, 0)
    icon:SetTexture("Interface\\AddOns\\" .. ADDON .. "\\Media\\Logo")
    local title = W.Text(header, 15, T.accent)
    title:SetPoint("LEFT", icon, "RIGHT", 10, 0)
    title:SetText("Cys's Guild Recruiter  |cFF777777" .. Version() .. "|r")
    local close = CreateFrame("Button", nil, header)
    close:SetSize(22, 22)
    close:SetPoint("RIGHT", -10, 0)
    close.text = W.CloseGlyph(close, { 1, 1, 1 })
    close:SetScript("OnEnter", function(s) s.text:SetTextColor(1, 0.3, 0.3) end)
    close:SetScript("OnLeave", function(s) s.text:SetTextColor(1, 1, 1) end)
    close:SetScript("OnClick", function() f:Hide() end)

    -- the page scrolls with the mouse wheel; a thin gold thumb on the right shows where you are
    local scroll = CreateFrame("ScrollFrame", nil, f)
    scroll:SetPoint("TOPLEFT", 12, -(HEAD_H + 10))
    scroll:SetPoint("BOTTOMRIGHT", -16, 10)
    local page = CreateFrame("Frame", nil, scroll)
    page:SetSize(SET_W - 30, 10)
    scroll:SetScrollChild(page)
    local rail = W.Texture(f, "BORDER", T.line)
    rail:SetPoint("TOPRIGHT", -6, -(HEAD_H + 10)); rail:SetPoint("BOTTOMRIGHT", -6, 10); rail:SetWidth(3)
    local thumb = W.Texture(f, "ARTWORK", T.brand)
    thumb:SetWidth(3)
    local function PlaceThumb()
        local range = scroll:GetVerticalScrollRange() or 0
        local viewH = scroll:GetHeight() or 1
        thumb:SetShown(range > 1); rail:SetShown(range > 1)
        if range <= 1 then return end
        local th = math.max(24, viewH * viewH / (viewH + range))
        thumb:SetHeight(th)
        thumb:ClearAllPoints()
        thumb:SetPoint("TOPRIGHT", rail, "TOPRIGHT", 0, -((viewH - th) * scroll:GetVerticalScroll() / range))
    end
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(s, delta)
        local range = s:GetVerticalScrollRange() or 0
        s:SetVerticalScroll(math.min(range, math.max(0, s:GetVerticalScroll() - delta * 40)))
        PlaceThumb()
    end)
    scroll:SetScript("OnScrollRangeChanged", PlaceThumb)

    local def = CUI.pages[1]
    if def then
        def.build(page)
        page:SetHeight(math.max(page.contentHeight or 0, 400))
        f.onShow = def.onShow
    end
    f:SetScript("OnShow", function()
        if f.onShow then pcall(f.onShow) end
        PlaceThumb()
    end)
end

function ns.OpenSettings()
    if ns.deferred then
        if CysUI and CysUI.OpenConfig then CysUI:OpenConfig("Guild Recruiter") end
        return
    end
    if not settings then BuildSettings() end
    settings:Show()
    settings:Raise()
end

-- A small entry in Options > AddOns that points to the window
local function AddBlizzardOptions()
    if not (Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory) then return end
    local panel = CreateFrame("Frame")
    panel.name = "Cys's Guild Recruiter"
    local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText("Cys's Guild Recruiter")
    local sub = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
    sub:SetText("Its settings live in their own window. /cysrecruit opens the recruiter.")
    local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
    b:SetSize(160, 24)
    b:SetPoint("TOPLEFT", sub, "BOTTOMLEFT", 0, -14)
    b:SetText("Open settings")
    b:SetScript("OnClick", function()
        if SettingsPanel and SettingsPanel:IsShown() then HideUIPanel(SettingsPanel) end
        ns.OpenSettings()
    end)
    local cat = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
    Settings.RegisterAddOnCategory(cat)
end

--------------------------------------------------------------------------------
-- What's New popup after an update (shared CysChangelog window, same as the other Cys addons)
--------------------------------------------------------------------------------
local function RegisterChangelog()
    if not CysChangelog then return end
    CysChangelog:Register({
        name = "Cys's Guild Recruiter",
        version = Version(),
        db = function() return CysRecruiterDB end,
        entries = {
            { version = "1.4.1", date = "2026-12-26",
              added = {
                  "Now on CurseForge, so updates can come through the CurseForge app. The addon itself works the same as 1.4.0.",
              },
            },
            { version = "1.4.0", date = "2026-12-26",
              added = {
                  "Joined tab: who joined the guild, with who whispered or invited them, and a count per recruiter on top.",
                  "Shared between recruiters: a player one of you whispered is left alone by the others, whether they use this addon or Cys's UI. After login you get what you missed from a recruiter who is online.",
                  "Members who joined while you were offline show after your next login.",
                  "Joined and other recruiters in the settings: switch sharing off, hide the tab, or pick how many days it goes back.",
              },
            },
            { version = "1.3.0", date = "2026-12-23",
              added = {
                  "Looking for: recruit only healers, tanks or DPS, or only the classes you pick. Each choice has its own classes and its own message, and only those classes get a whisper. Switch in the recruiter window or in the settings.",
                  "{class} in your messages fills in the player's class.",
              },
              fixed = {
                  "Changing the levels while a search was out could add searches for the old levels.",
              },
            },
            { version = "1.2.0", date = "2026-12-23",
              added = {
                  "Chat beside the window: click a player who answered to read the whole conversation and answer there. Messages you type in the normal chat show in it too, and a gold line marks players whose last message you haven't read.",
                  "Ready answers: pick one of your own texts from the list, change it if you like, and press Enter. Five answers and a reminder, under Your answers in the settings.",
                  "The /ginvite line to copy now sits at the bottom of that chat. Invite takes you to it.",
                  "Follow up: players who said yes but aren't in the guild yet get their own list, once they're invited, turned the invite down, or an hour went by. Remind types your reminder for you to send. They leave the list when they join, or after 14 days (you pick).",
                  "The line under Recruiting now says what a search found, for example 55 Warrior: all 50 have a guild. Before, it only said Nobody new.",
                  "The welcome message for new members now goes out by itself a few seconds after they join, also while you're AFK. Before, it waited for your next key press and could show up minutes late.",
              },
              fixed = {
                  "Searches in crowded level ranges no longer spend minutes on level by level and letter by letter when everyone listed already has a guild.",
                  "Whispers failing with \"The game is refusing whispers sent by addons\". The message was over the game's 255 characters once the player's name and your guild were filled in. It now shortens the name to fit, and the settings page shows the length.",
              },
            },
            { version = "1.1.0", date = "2026-12-22",
              added = {
                  "Removed before: the recruiter remembers who was removed from the guild. They are not whispered again, and a red note shows when they answer, leave again or join. It counts removals seen from now on, plus the ones still on the Left the guild list.",
                  "A ? on that note means only the first name matches. Shift-click x on the Left the guild list forgets a removal.",
              },
              fixed = {
                  "Searches in crowded level ranges find more players. The game lists 50 at most and Cys's recruiter didn't notice when a list was full, so it kept seeing the same people. Full ranges are now searched again by class, then by level, then by letters in the name.",
              },
            },
            { version = "1.0.0", date = "2026-12-09",
              added = {
                  "Cys's UI's Guild Recruiter as its own addon, for players who don't use the UI. /cysrecruit opens it.",
                  "Minimap button: left-click opens the recruiter, right-click opens its settings.",
                  "Settings window of its own, also reachable from Options > AddOns.",
              },
            },
        },
    })
end

--------------------------------------------------------------------------------
-- Start-up
--------------------------------------------------------------------------------
-- Cys's UI with its own recruiter switched on: stay out of the way (its files load first, see OptionalDeps).
local function CysUIRecruiterOn()
    local loaded = C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("CysUI")
    if not loaded or not (CysUI and CysUI.IsModuleEnabled) then return false end
    local ok, on = pcall(CysUI.IsModuleEnabled, CysUI, "recruit")
    return ok and on and true or false
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function(self, e, name)
    if e == "ADDON_LOADED" then
        if name ~= ADDON then return end
        self:UnregisterEvent("ADDON_LOADED")
        CysRecruiterDB = CysRecruiterDB or {}
        ns.deferred = CysUIRecruiterOn()
        if not ns.deferred then ns.RecruiterBody() end
        RegisterChangelog()
    elseif e == "PLAYER_LOGIN" then
        pcall(AddBlizzardOptions)
        if ns.deferred then
            ns.Print("is resting: Cys's UI's own Guild Recruiter is on, so /cysrecruit opens that one. "
                .. "Switch Guild Recruiter off in /cui to use this addon instead.")
        elseif ns.UpdateMinimapButton then
            ns.UpdateMinimapButton()
        end
    end
end)

-- while resting, /cysrecruit still works: it hands over to Cys's UI's recruiter
SLASH_CYSRECRUITER1 = "/cysrecruit"
SLASH_CYSRECRUITER2 = "/crecruit"
SlashCmdList.CYSRECRUITER = function(msg)
    if ns.deferred then
        if SlashCmdList.CYSRECRUIT then SlashCmdList.CYSRECRUIT(msg) end
        return
    end
    if ns.Slash then ns.Slash(msg) end
end
