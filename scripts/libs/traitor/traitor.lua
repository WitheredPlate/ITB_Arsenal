--////////////////////////////////--
--//            Title           //--
--////////////////////////////////--

--      Hybrid Trait Library      --

--##      By WitheredPlate      ##--

--////////////////////////////////--





--////////////////////////////////--
--//         Information        //--
--////////////////////////////////--


-----------------
-- Description --
-----------------

local VERSION = "1.0.0"

--## A library with a collection of functions for applying the visuals for modded traits to pawns.


-----------------------
-- Table of Contents --
-----------------------

--## Function
-- ( perameter [Type] )
--


--////////////////////////////////--





--////////////////////////////////--
--//           Assets           //--
--////////////////////////////////--


modApi:copyAsset("img/combat/icons/icon_shield_heal.png","img/combat/icons/ffrg_Traitor_icon_shield_heal.png")
modApi:appendAsset("img/combat/icons/icon_shield_heal.png", GetParentPath(...).."img/icons/ffrg_Traitor_null_1.png")
modApi:copyAsset("img/advanced/combat/icons/icon_tempunit.png","img/advanced/combat/icons/ffrg_Traitor_icon_tempunit.png")
modApi:appendAsset("img/advanced/combat/icons/icon_tempunit.png", GetParentPath(...).."img/icons/ffrg_Traitor_null_2.png")


--////////////////////////////////--





--////////////////////////////////--
--//            Tools           //--
--////////////////////////////////--

local Traits = ( ffrg_Traitor and ffrg_Traitor.Traits ) or {}
local DisabledTraits = ( ffrg_Traitor and ffrg_Traitor.DisabledTraits ) or {}
local Replaced = {}

local function GetReplacement(pawn)
    local pawnType = _G[pawn:GetType()]
    if pawnType then

        if not pawnType.SelfHeal then return "SelfHeal" end
            -- A dummy trait used by one unit in vanilla. No practical effect, consequence-free.

        if not pawnType.TempUnit then return "TempUnit" end
            -- Has to be handled carefully by removing it before the end of the enemy turn. Might be edge cases where it is tested for for some reason.

    end
    return ""
end

local function getFocusedPawn()
    if not Board then return end
    local pawn = Board:GetSelectedPawn()
    if not pawn and Board:IsPawnSpace(Board:GetHighlighted()) and not Board:IsBusy() then pawn = Board:GetPawn(Board:GetHighlighted()) end
    if pawn then return pawn end
    return nil
end

local TraitTextStorage = {
    SelfHeal = {
        titleId = "Status_shield_heal_Title",
        title = "Self-Repairing",
        descriptionId = "Status_shield_heal_Text",
        description = "If damaged, this unit will Shield itself and prepare to heal.",
        surface = sdlext.surface(GetParentPath(...).."img/icons/ffrg_Traitor_null_1.png")
    },
    TempUnit = {
        titleId = "Status_tempunit_Title",
        title = "Temporary Unit",
        descriptionId = "Status_tempunit_Text",
        description = "This unit will die at the end of the Enemy Turn.",
        surface = sdlext.surface(GetParentPath(...).."img/icons/ffrg_Traitor_null_2.png")
    }
}

local function GetTraits(pawn)
    local indexes = {}
    for index, Trait in ipairs(Traits) do
        if Trait.condition(pawn) then
            table.insert(indexes,index)
        end
    end
    return indexes
end

local function ReplaceTrait(pawn, pawnType, trait, title, description, icon)
    pawnType[trait] = true
    local storage = TraitTextStorage[trait]
    modApi:setText(storage.titleId, title)
    modApi:setText(storage.descriptionId, description)
end

local function ReplaceAllTraits(pawn)
    local replaced = {}
    local pawnType = _G[pawn:GetType()]
    if pawnType then
        local indexes = GetTraits(pawn)
        for _, index in ipairs(indexes) do
            local Trait = Traits[index]
            local base = GetReplacement(pawn)
            if base ~= "" then
                ReplaceTrait(pawn, pawnType, base, Trait.title, Trait.description, Trait.icon)
                table.insert(replaced,{base,index})
            end
        end
        if #replaced > 0 then
            Replaced[pawn:GetId()] = replaced
        end
    end
end

local function ResetTrait(pawn, pawnType, trait)
    pawnType[trait] = false
    local storage = TraitTextStorage[trait]
    modApi:setText(storage.titleId, storage.title)
    modApi:setText(storage.descriptionId, storage.description)
end

local function ResetAllTraits(pawn, pawnType)
    local id
    if type(pawn) == "number" then
        id = pawn
    else
        id = pawn:GetId()
    end
    if Replaced[id] then
        if not pawnType and pawn.GetType then pawnType = _G[pawn:GetType()] end
        if pawnType then
            for _, replaced in ipairs(Replaced[id]) do
                ResetTrait(pawn, pawnType, replaced[1])
            end
            Replaced[id] = nil
        end
    end
end

local colorblind = 0
local function ffrg_onSettingsInitialized(settings)
    colorblind = settings.colorblind or 0
end
local function ffrg_onSettingsChanged(oldSettings,settings)
    colorblind = settings.colorblind or 0
    if colorblind == 1 then LOG("Colorblind") end
end

local AppliedGlowIcons = {} -- Cleared every frame, only used for a short stretch of code

local function getGlowIcons(pawn)
    local glows = 0
    if pawn:IsArmor() or pawn:IsBoosted() or pawn:IsInfected() then glows = 1 end
    if pawn:IsMutation() then
        if glows == 1 then return 2 else glows = 1 end
    end
    local pType = _G[pawn:GetType()]
    if pType and pType.Tier then
        if pType.Tier == TIER_BOSS then return 2 and glows == 1 or 1 end
        if pType.Tier == TIER_ALPHA then return 2 and ( glows == 1 and colorblind == 1 ) or 1 end
    end
    glows = math.min( 2, glows + AppliedGlowIcons[pawn:GetId()] or 0 )
    return glows
end


--////////////////////////////////--





--////////////////////////////////--
--//       User Interface       //--
--////////////////////////////////--


-- Widget size constants
local SMALL_ICON_W, SMALL_ICON_H = 25, 21
local LARGE_ICON_W, LARGE_ICON_H = 50, 42

-- Inline clip functionality
local clipRect = {
    l = sdl.rect(0,0,0,0),
    t = sdl.rect(0,0,0,0),
    r = sdl.rect(0,0,0,0),
    b = sdl.rect(0,0,0,0)
}

local function clip(base, widget, screen)
	local menu = sdlext.CurrentWindowRect
	clipRect.l.w = math.max(0, menu.x)
	clipRect.l.h = screen:h()
	clipRect.t.w = screen:w()
	clipRect.t.h = math.max(0, menu.y)
	clipRect.r.x = math.min(menu.x + menu.w, screen:w())
	clipRect.r.w = screen:w() - clipRect.r.x
	clipRect.r.h = screen:h()
	clipRect.b.y = math.min(menu.y + menu.h, screen:h())
	clipRect.b.w = screen:w()
	clipRect.b.h = screen:h() - clipRect.r.y

	local tmp = modApi.msDeltaTime
	local updated

	for _, r in pairs(clipRect) do
		screen:clip(r)
		if updated then
			modApi.msDeltaTime = 0
		end
		updated = true
		base.draw(widget, screen)
		screen:unclip()
	end

	modApi.msDeltaTime = tmp
end

local function updateWidgetPosition(widget, x, y, w, h)
	widget.x = x
	widget.y = y
	widget.screenx = x
	widget.screeny = y
	widget.rect.x = x
	widget.rect.y = y
	widget.rect.w = w
	widget.rect.h = h
end

local function updateChildPosition(child, parent, w, h)
	if child and child.root then
		child.x = 0
		child.y = 0
		child.w = w
		child.h = h
		child.screenx = parent.screenx
		child.screeny = parent.screeny
		child.rect.x = parent.screenx
		child.rect.y = parent.screeny
		child.rect.w = w
		child.rect.h = h
		child.visible = true
	end
end

-- Create the Small Icon widget (that shows up bottom left when a pawn is focused but not inspected).
local function smallIcon(Trait)
	if Trait.smallWidgetIcon then
		Trait.smallWidgetIcon:detach()
	end

	Trait.smallWidgetIcon = Ui()
		:widthpx(SMALL_ICON_W):heightpx(SMALL_ICON_H)
		:decorate({ DecoSurfaceOutlined(Trait.surface, 1, deco.colors.buttonborder, deco.colors.focus, 1) })
		:addTo(Trait.smallWidget)
	Trait.smallWidgetIcon.translucent = true

	-- Override decoration draw to show highlighted surface when tooltip is open
	local decoration = Trait.smallWidgetIcon.decorations[1]
	if decoration then
		decoration.draw = function(self, screen, widget)
			-- Check if tooltip is visible
			local tooltipVisible = sdlext:isStatusTooltipWindowVisible()

			-- Use highlighted surface when tooltip is visible, normal otherwise
			local surfaceToUse = tooltipVisible and self.surfacehl or self.surfacenormal
			if surfaceToUse then
				screen:blit(surfaceToUse, nil, widget.rect.x, widget.rect.y)
			end
		end
	end
end

-- Create the Large Icon widget (that shows up with the trait title and description when a pawn is inspected).
local function largeIcon(Trait)
	if Trait.largeWidgetIcon then
		Trait.largeWidgetIcon:detach()
	end

	Trait.largeWidgetIcon = Ui()
		:widthpx(LARGE_ICON_W):heightpx(LARGE_ICON_H)
		:decorate({ DecoSurfaceOutlined(Trait.surface, 1, deco.colors.buttonborder, deco.colors.buttonborder, 2) })
		:addTo(Trait.largeWidget)
	Trait.largeWidgetIcon.translucent = true
end

local function widgetSetup(uiRoot, traitIndex)
    local Trait = Traits[traitIndex]
    if not Trait then return end

	Trait.largeWidget = Ui()
		:widthpx(LARGE_ICON_W):heightpx(LARGE_ICON_H)
		:addTo(uiRoot)
	Trait.largeWidget.translucent = true
	Trait.largeWidget.visible = false
	largeIcon(Trait)

	Trait.smallWidget = Ui()
        :widthpx(SMALL_ICON_W):heightpx(SMALL_ICON_H)
        :addTo(uiRoot)
    Trait.smallWidget.translucent = true
    Trait.smallWidget.visible = false
    smallIcon(Trait)

    local lastSmallPawnId = nil  -- Track pawn changes
    local lastSmallTooltipVisible = false  -- Track tooltip state
    local lastSmallTargetX, lastSmallTargetY = nil, nil  -- Track target icon position

    Trait.smallWidget.draw = function(self, screen)
		local wasVisible = self.visible
		self.visible = false
		local pawn = getFocusedPawn()
        local id = pawn and pawn:GetId()
        local basePlaced = id and Replaced[id]

        if basePlaced then
            for _, replaced in pairs(basePlaced) do
                if replaced[2] == traitIndex then
                    local replaceId = replaced[1]
                    local targetSurface = TraitTextStorage[replaceId].surface
                    if targetSurface:wasDrawn() then
                        local id = pawn:GetId()
                        local tooltipVisible = sdlext:isStatusTooltipWindowVisible()
                        local posChanged = (targetSurface.x ~= lastSmallTargetX or targetSurface.y ~= lastSmallTargetY)
                        local update = false

                        if id ~= lastSmallPawnId then
                            lastSmallPawnId = id
                            update = true
                        end

                        if (tooltipVisible ~= lastSmallTooltipVisible or posChanged) and not tooltipVisible then
                            updateWidgetPosition(self, targetSurface.x, targetSurface.y, SMALL_ICON_W, SMALL_ICON_H)
                            lastSmallTargetX = targetSurface.x
                            lastSmallTargetY = targetSurface.y
                            update = true
                        end

                        lastSmallTooltipVisible = tooltipVisible

                        if update then
                            updateChildPosition(Trait.smallWidgetIcon, self, SMALL_ICON_W, SMALL_ICON_H)
                        end
                        self.visible = true
                    end
                end
            end
        end

		-- Only call expensive clip operation when visible or visibility changed
		if self.visible or (wasVisible ~= self.visible) then
			clip(Ui, self, screen)
		end
    end

    local lastLargePawnId = nil  -- Track pawn changes
    local lastLargeTargetX, lastLargeTargetY = nil, nil  -- Track target icon position
    local lastLargeVisible = false  -- Track visibility state

    Trait.largeWidget.draw = function(self, screen)
		self.visible = false
		local pawn = getFocusedPawn()
        local id = pawn and pawn:GetId()
        local basePlaced = id and Replaced[id]

        if basePlaced then
            for _, replaced in pairs(basePlaced) do
                if replaced[2] == traitIndex then
                    local replaceId = replaced[1]
                    local targetSurface = TraitTextStorage[replaceId].surface
                    if targetSurface:wasDrawn() then

                        local tooltipVisible = sdlext:isStatusTooltipWindowVisible()
                        local escapeVisible = sdlext:isEscapeMenuWindowVisible()
                        local hoveringSmallIcon = Trait.smallWidget.visible and Trait.smallWidget.containsMouse
                        local shouldBeVisible = (tooltipVisible or hoveringSmallIcon) and not escapeVisible
                        local update = false

                        if id ~= lastLargePawnId then
                            lastLargePawnId = id
                            update = true
                        end

                        if shouldBeVisible then
                            local atSmallIconPosition = (Trait.smallWidget.x == targetSurface.x and Trait.smallWidget.y == targetSurface.y)

                            if not atSmallIconPosition then

                                if shouldBeVisible ~= lastLargeVisible then
                                    update = true
                                    lastLargeVisible = shouldBeVisible
                                end

                                local posChanged = (targetSurface.x ~= lastLargeTargetX or targetSurface.y ~= lastLargeTargetY)
                                if posChanged then
                                    update = true
                                    lastLargeTargetX = targetSurface.x
                                    lastLargeTargetY = targetSurface.y
                                end

                                if update then
                                    updateWidgetPosition(self, targetSurface.x, targetSurface.y, LARGE_ICON_W, LARGE_ICON_H)
                                    updateChildPosition(Trait.largeWidgetIcon, self, LARGE_ICON_W, LARGE_ICON_H)
                                end

                                self.visible = true
                            end
                        else
                            if lastLargeVisible then
                                lastLargeVisible = false
                                update = true
                            end
                        end
                    end
                end
            end
        end

		-- Only call Ui.draw (base class) when visible - no need for expensive operations when hidden
		if self.visible then
			Ui.draw(self, screen)
		end
    end
end

local function ffrg_onUiRootCreated(screen, uiRoot)
    for index = 1, #Traits do
        widgetSetup(uiRoot, index)
    end
end


--////////////////////////////////--





--////////////////////////////////--
--//            Code            //--
--////////////////////////////////--


local function AddTrait(trait)
    trait.conditionType = trait.conditionType or "pawn_type"
    trait.condition = trait.condition or "nil"
    trait.title = trait.title or "nil"
    trait.description = trait.description or "nil"
    trait.icon = trait.icon or "nil"
    trait.identifier = trait.identifier or "unknown"
    local conditionTemp
    if trait.conditionType == "function" and type(trait.condition) == "function" then conditionTemp = trait.condition
    elseif trait.conditionType == "pawn_type" and _G[trait.condition] then conditionTemp = function(pawn) return pawn:GetType() == trait.condition end
    elseif trait.conditionType == "pilot_ability" and _G[trait.condition] then conditionTemp = function(pawn) return pawn:IsAbility(trait.condition) end
    end
    local surface = sdlext.getSurface({ path = trait.icon })
    if not surface or surface:w() == 0 or surface:h() == 0 then
		LOG("Error - ffrg_Traitor surface not properly loaded")
        return
	end
    if conditionTemp then
        table.insert(Traits, {

            condition = conditionTemp,
            title = trait.title,
            description = trait.description,
            icon = trait.icon,
            icon_glow = trait.icon_glow,
            surface = surface,
            identifier = trait.identifier,

            smallWidget = nil,
            smallWidgetIcon = nil,
            largeWidget = nil,
            largeWidgetIcon = nil

        })
    end
end

local function DisableTrait(identifier)
    for index, Trait in ipairs(Traits) do
        if Trait.identifier == identifier then
            table.insert(DisabledTraits,table.remove(Traits,index))
        end
    end
end

local function EnableTrait(identifier)
    for index, Trait in ipairs(DisabledTraits) do
        if Trait.identifier == identifier then
            table.insert(Traits,table.remove(DisabledTraits,index))
        end
    end
end

local FocusedId = -1
local LastFocusedId = -1
local LastFocusedType = nil

local function ffrg_onMissionUpdate(mission)
    local pawn = getFocusedPawn()
    if pawn and pawn.GetId then -- Infobox of the given pawn is showing.
        FocusedId = pawn:GetId()
    else
        FocusedId = -1
    end
    if LastFocusedId ~= FocusedId then
        if LastFocusedId ~= -1 then
            local pawn = Board:GetPawn(LastFocusedId)
            if pawn then
                ResetAllTraits(pawn)
            elseif LastFocusedType then
                ResetAllTraits(LastFocusedId, LastFocusedType) -- Allowing units to be reset even after being removed from the board.
            end
        end
        if FocusedId ~= -1 and Board:GetPawn(FocusedId) then
            ReplaceAllTraits(Board:GetPawn(FocusedId))
        end
        LastFocusedId = FocusedId
        if pawn then
            LastFocusedType = _G[pawn:GetType()]
        else
            LastFocusedType = nil
        end
    end
end


--////////////////////////////////--





--////////////////////////////////--
--//       Initialization       //--
--////////////////////////////////--


if not ffrg_Traitor or ( modApi:isVersion(ffrg_Traitor.version, VERSION) and ffrg_Traitor.version ~= VERSION ) then

 --[[     Library    ]] ffrg_Traitor = ffrg_Traitor or {}
 --[[     Version    ]] ffrg_Traitor.version = VERSION
 --[[ Initialization ]] ffrg_Traitor.initialized = false

 --[[     Global     ]] ffrg_Traitor.Traits = Traits
 --[[     Global     ]] ffrg_Traitor.DisabledTraits = DisabledTraits
 --[[     Global     ]] ffrg_Traitor.AddTrait = AddTrait
 --[[     Global     ]] ffrg_Traitor.DisableTrait = DisableTrait
 --[[     Global     ]] ffrg_Traitor.EnableTrait = EnableTrait

end
local function ffrg_onModsInitialized()
if ffrg_Traitor.version == VERSION and not ffrg_Traitor.initialized then

 --[[     Library    ]] ttrg_Traitor = ttrg_Traitor or {}
 --[[ Initialization ]] ffrg_Traitor.initialized = true

 --[[  Subscription  ]] modApi.events.onMissionUpdate:subscribe(ffrg_onMissionUpdate)
 --[[  Subscription  ]] modApi.events.onUiRootCreated:subscribe(ffrg_onUiRootCreated)
 --[[  Subscription  ]] modApi.events.onSettingsInitialized:subscribe(ffrg_onSettingsInitialized)
 --[[  Subscription  ]] modApi.events.onSettingsChanged:subscribe(ffrg_onSettingsChanged)

end end
modApi.events.onModsInitialized:subscribe(ffrg_onModsInitialized)
return ffrg_Traitor


--////////////////////////////////--
