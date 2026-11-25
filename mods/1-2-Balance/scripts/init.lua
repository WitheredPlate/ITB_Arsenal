local mod = {
	id = "ffrg_arsenal_balance",
	name = "",
	description = "-- Balance --\n\nBalances Equipment, Pilots, Enemies, et cetera to better align with the content from or use features from Impact.\n\nEquipment:\n [Buff]\n  - Reverse Thrusters\n  - Attraction Pulse\n  - Gravity Well\n [Mixed]\n  - Titan Fist\n  - Ramming Engines\n",
	modApiVersion = "2.8.3",
	version = ffrg_arsenal_version,
	gameVersion = "1.2.83",
	icon = "img/icons/mod.png",
	load = function() end
}

function mod:init()
	require(self.scriptPath .."weapons")
end

return mod
