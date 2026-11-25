--////////////////////////////////--
--//            Title           //--
--////////////////////////////////--

--       Postmortal Library       --

--##      By WitheredPlate      ##--

--////////////////////////////////--





--////////////////////////////////--
--//         Information        //--
--////////////////////////////////--


-----------------
-- Description --
-----------------

local VERSION = "1.0.0"

--## A library for functions that implement postmortal, an enemy trait that causes units to create other units upon death.


-----------------------
-- Table of Contents --
-----------------------

--## Function
-- ( perameter [Type] )
--


--////////////////////////////////--





--////////////////////////////////--
--//            Tools           //--
--////////////////////////////////--


local ttrg_NumberStrings = {
    "",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten"
}

local function ttrg_NumberToString(number)
    if type(number) ~= "number" then return "" end
    if number > 10 then return "" end
    return ttrg_NumberStrings[number]
end

local function ttrg_IsTerrainSafe(pawnTable, terrain)
    local flying = pawnTable.Flying
    local massive = pawnTable.Massive
    if terrain == TERRAIN_MOUNTAIN or terrain == TERRAIN_BUILDING then return false end
    if not flying then
        if terrain == TERRAIN_HOLE then return false end
        if not massive and ( terrain == TERRAIN_WATER or terrain == TERRAIN_LAVA) then return false end
    end
    return true
end


--////////////////////////////////--





--////////////////////////////////--
--//            Code            //--
--////////////////////////////////--


local BaseIconPath = GetParentPath(...).."img/combat/icons/ffrg_icon_postmortal.png"

local function AddPostmortal(pawn, spawned_pawn, config)
    config = config or {}
    config.spawned_quantity = config.spawned_quantity or 1
    config.icon = config.icon or BaseIconPath
    config.artillery_art = config.artillery_art or ""

    local pTable = _G[pawn]
    if pTable == nil then LOG("ERROR: Postmortal pawn target not found") return end
    local sPTable = _G[spawned_pawn]
    if sPTable == nil then LOG("ERROR: Postmortal spawned pawn not found") return end
    if pTable.IsDeathEffect and pTable.GetDeathEffect ~= nil then LOG("ERROR: Postmortal addition attempted for pawn type with existing death effect.") return end

    pTable.ffrg_Effigy = true
    pTable.Corpse = true

    local description
    if not config.desc_override then
        description = "When this unit dies, "
        if config.spawned_quantity == 1 then
            local spawnedName = sPTable.Name
            local spawnedFC = string.lower(string.sub(spawnedName, 1, 1))
            if spawnedFC == "a" or spawnedFC == "e" or spawnedFC == "i" or spawnedFC == "o" or spawnedFC == "u" then
                description = description.."an "
            else
                description = description.."a "
            end
            description = description..sPTable.Name.." will be spawned from the corpse."
        else
            description = description..ttrg_NumberToString(config.spawned_quantity)
            description = description..sPTable.Name.."s will be dispersed to nearby tiles."
        end
    else
        description = config.desc_override
    end

    local safePath = PATH_GROUND
    if sPTable.Flying then safePath = PATH_FLYER
    elseif sPTable.Flying then safePath = PATH_MASSIVE end

    pTable.IsDeathEffect = true
    if config.spawned_quantity == 1 then
        function pTable:GetDeathEffect(point)
            local ret = SkillEffect()
            local script = [[
                local point = ]]..point:GetString()..[[
                if Board:IsPawnSpace(point) then
                    local corpse = Board:GetPawn(point)
                    if corpse:ffrg_IsEffigy() and corpse:IsDead() then
                        Board:RemovePawn(point)
                    end
                end
            ]]
            ret:AddScript(script)
            local damage = SpaceDamage(point,0)
            local stacked = false
            if Board:IsPawnSpace(point) then
                local firstId = Board:GetPawn(point):GetId()
                local pawnp = Board:GetPawn(point)
                pawnp:SetSpace(pawnp:GetSpace())
                if Board:GetPawn(point):GetId() ~= firstId then
                    stacked = true
                    Board:GetPawn(firstId):MoveToBottom()
                end
            end
            if not stacked and ttrg_IsTerrainSafe(sPTable,Board:GetTerrain(point)) then
                damage.sPawn = spawned_pawn
                if config.spawn_sound then ret:AddSound(config.spawn_sound) end
                ret:AddDamage(damage)
            else
                damage.sPawn = config.artillery_pawn or spawned_pawn
                if config.split_sound then ret:AddSound(config.split_sound) end
                local vicinity = extract_table(general_DiamondTarget(point,2))
                local spawnPoints = {}
                local backup = {}
                local backup2 = {}
                for i,v in ipairs(vicinity) do
                    if not Board:IsBlocked(v,safePath) and v ~= point then
                        if point:Manhattan(v) > 2 then
                            backup2[#backup2 + 1] = v
                        elseif point:Manhattan(v) > 1 then
                            backup[#backup + 1] = v
                        else
                            spawnPoints[#spawnPoints + 1] = v
                        end
                    end
                end
                if #spawnPoints ~= 0 then
                    damage.loc = random_removal(spawnPoints)
                elseif #backup ~= 0 then
                    damage.loc = random_removal(backup)
                elseif #backup2 ~= 0 then
                    damage.loc = random_removal(backup2)
                else return ret end
                if config.spawn_sound then damage.sSound = config.spawn_sound end
                ret:AddArtillery(damage,config.artillery_art,NO_DELAY)
                if config.artillery_bounce then
                    ret:AddDelay(0.75)
                    ret:AddBounce(damage.loc,config.artillery_bounce)
                end
            end
            return ret
        end
    else
        function pTable:GetDeathEffect(point)
            local ret = SkillEffect()
            local script = [[
                local point = ]]..point:GetString()..[[
                if Board:IsPawnSpace(point) then
                    local corpse = Board:GetPawn(point)
                    if corpse:ffrg_IsEffigy() and corpse:IsDead() then
                        Board:RemovePawn(point)
                    end
                end
            ]]
            ret:AddScript(script)
            if config.split_sound then ret:AddSound(config.split_sound) end
            local vicinity = extract_table(general_DiamondTarget(point,4))
            local spawnPoints = {}
            local backup = {}
            local backup2 = {}
            local bounces = {}
            for i,v in ipairs(vicinity) do
                if not Board:IsBlocked(v,safePath) and v ~= point then
                    if point:Manhattan(v) > 2 then
                        backup2[#backup2 + 1] = v
                    elseif point:Manhattan(v) > 1 then
                        backup[#backup + 1] = v
                    else
                        spawnPoints[#spawnPoints + 1] = v
                    end
                end
            end
            for i = 1, spawn_amount do
                local damage = SpaceDamage(0)
                if #spawnPoints ~= 0 then
                    damage.loc = random_removal(spawnPoints)
                elseif #backup ~= 0 then
                    damage.loc = random_removal(backup)
                elseif #backup2 ~= 0 then
                    damage.loc = random_removal(backup2)
                else break end
                damage.sPawn = config.artillery_pawn or spawned_pawn
                if config.spawn_sound then damage.sSound = config.spawn_sound end
                ret:AddArtillery(damage,config.artillery_art,NO_DELAY)
                if config.artillery_bounce then
                    table.insert(bounces,damage.loc)
                end
            end
            for _, point2 in bounces do
                ret:AddBounce(point2,config.artillery_bounce)
            end
            return ret
        end
    end

    if config.alt_pawns then
        local registered = {}
        registered[pawn] = true
        for _, pawn2 in ipairs(config.alt_pawns) do
            registered[pawn2] = true
        end
        ffrg_Traitor.AddTrait{
            conditionType = "function",
            condition = function(pawn)
                local pType = pawn:GetType()
                if registered[pType] then return true end
                return false
            end,
            title = "Postmortal",
            description = description,
            icon = config.icon,
            identifier = config.trait_identifier
        }
    else
        ffrg_Traitor.AddTrait{
            conditionType = "pawn_type",
            condition = pawn,
            title = "Postmortal",
            description = description,
            icon = config.icon,
            identifier = config.trait_identifier
        }
    end
end

local function ffrg_onPawnClassInitialized(pawnClass, pawnInstance)
    pawnClass.ffrg_IsEffigy = function(self)
        if _G[self:GetType()] and _G[self:GetType()].ffrg_Effigy then return true end
        return false
    end
end

local function ffrg_onMissionEnd(mission)
    local ids = Board:GetPawns(TEAM_ANY)
    for i = 1, ids:size() do
        local id = ids:index(i)
        local pawn = Board:GetPawn(id)
        if pawn and pawn:ffrg_IsEffigy() then
            pawn:SetCorpse(false)
        end
    end
end


--////////////////////////////////--





--////////////////////////////////--
--//       Initialization       //--
--////////////////////////////////--


if not ffrg_Postmortal or ( modApi:isVersion(ffrg_Postmortal.version, VERSION) and ffrg_Postmortal.version ~= VERSION ) then

 --[[     Library    ]] ffrg_Postmortal = ffrg_Postmortal or {}
 --[[     Version    ]] ffrg_Postmortal.version = VERSION
 --[[ Initialization ]] ffrg_Postmortal.initialized = false

 --[[     Global     ]] ffrg_Postmortal.AddPostmortal = AddPostmortal

end
local function ffrg_onModsInitialized()
if ffrg_Postmortal.version == VERSION and not ffrg_Postmortal.initialized then

 --[[ Initialization ]] ffrg_Postmortal.initialized = true

 --[[  Subscription  ]] modApi.events.onPawnClassInitialized:subscribe(ffrg_onPawnClassInitialized)
 --[[  Subscription  ]] modApi.events.onMissionEnd:subscribe(ffrg_onMissionEnd)

end end
modApi.events.onModsInitialized:subscribe(ffrg_onModsInitialized)
return ffrg_Postmortal


--////////////////////////////////--
