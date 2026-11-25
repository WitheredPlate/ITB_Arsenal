ffrg_arsenal_version = "0.2.2 Beta"

local mod = {
    id = "ffrg_arsenal",
    name = "",
    description = "-- Arsenal --\n\nA content pack that implements multi-tile Shoving, Rotating, and action-altering Statuses.\n\nBy WitheredPlate\n",
    version = ffrg_arsenal_version,
    modApiVersion = "2.9.7",
    gameVersion = "1.2.83",
    icon = "img/icons/mod_version.png",
    dependencies = {
        memedit = "1.2.3",
        modApiExt = "1.25",
    },
    submodFolders = {"mods/"},
    load = function() end
}
local libs = {

    -- Other's Technicals
    "globals",
    "trait",
    "worldConstants",
    "weaponPreview",
    "effectBurst",

    -- My Technicals
    "tipTracker",
    "traitor/traitor",
    "queuedPreview",
    "customPsion",
    "seriousDamage/seriousDamage",
    "customProjectile/customProjectile",
    "spawnController",

    -- My Features
    "actions+/actions+",
    "shove/shove",
    "rotate/rotate",
    "postmortal/postmortal",

    -- My Helpers
    "pilotFactory",
    "platedAssets/platedAssets",
}
-- local templates = {
--     "",
-- }

function mod:init(options)
	local path = self.scriptPath
	self.libs = {}
-- 	self.templates = {}
	for _, libId in ipairs(libs) do
		self.libs[libId] = require(path.."libs/"..libId)
	end
-- 	for _, templateId in ipairs(templates) do
-- 		self.templates[templateId] = require(path.."templates/"..templateId)
-- 	end
-- 	require(self.scriptPath .."weapons")
    require(self.scriptPath .."pawns")
    require(self.scriptPath .."tutorials")
end

return mod
