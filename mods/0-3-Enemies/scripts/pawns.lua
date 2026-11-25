--////////////////////////////////--
--//    (Impact) Enemy Units    //--
--////////////////////////////////--

--== Vek ==--
-- Snail
-- Haste Psion

--////////////////////////////////--





--////////////////////////////////--
--//           Assets           //--
--////////////////////////////////--

local path = mod_loader.mods[modApi.currentMod].resourcePath

local imagePath = path .."img/"

local files = {
    "units/aliens/ffrg_snail1.png",
    "units/aliens/ffrg_snail2.png",
    "units/aliens/ffrg_snailB.png",
    "units/aliens/ffrg_snail1a.png",
    "units/aliens/ffrg_snail2a.png",
    "units/aliens/ffrg_snailBa.png",
    "units/aliens/ffrg_snail1_effigy.png",
    "units/aliens/ffrg_snail2_effigy.png",
    "units/aliens/ffrg_snailB_effigy.png",
    "units/aliens/ffrg_snail1_emerge.png",
    "units/aliens/ffrg_snail2_emerge.png",
    "units/aliens/ffrg_snailB_emerge.png",
    "units/aliens/ffrg_snail1_revive.png",
    "units/aliens/ffrg_snail2_revive.png",
    "units/aliens/ffrg_snailB_revive.png",
    "units/aliens/ffrg_snailBw.png",
    "units/aliens/ffrg_snailB_effigyw.png",
    "units/aliens/ffrg_shell.png",
    "units/aliens/ffrg_shell_emerge.png",
    "units/aliens/ffrg_shell_death.png",
    "units/aliens/ffrg_shell_Bw.png",
    "portraits/enemy/ffrg_Snail1.png",
    "portraits/enemy/ffrg_Snail2.png",
    "portraits/enemy/ffrg_SnailB.png",
    "units/aliens/ffrg_jelly_speed.png",
    "units/aliens/ffrg_jelly_speeda.png",
    "units/aliens/ffrg_jelly_speed_ns.png",
    "units/aliens/ffrg_jelly_speed_emerge.png",
    "units/aliens/ffrg_jelly_speed_death.png",
    "units/aliens/ffrg_jelly_speed_icon.png",
    "portraits/enemy/ffrg_Jelly_Speed1.png",
    "combat/icons/ffrg_icon_postmortal_2_1.png",
    "combat/icons/ffrg_icon_postmortal_2_2.png",
    "combat/icons/ffrg_icon_postmortal_2_B.png",
    "effects/ffrg_shotup_shell1.png",
    "effects/ffrg_shotup_shell2.png",
    "effects/ffrg_shotup_shellB.png"
}

for _, file in ipairs(files) do
    modApi:appendAsset("img/".. file, imagePath .. file)
end

--== Snail ==--
ANIMS.ffrg_snail1 = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_snail1.png",
    PosX = -19,
    PosY = -1
}
ANIMS.ffrg_snail2 = ANIMS.ffrg_snail1:new{Image = "units/aliens/ffrg_snail2.png"}
ANIMS.ffrg_snailB = ANIMS.ffrg_snail1:new{Image = "units/aliens/ffrg_snailB.png"}
ANIMS.ffrg_snail1a = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_snail1a.png",
    NumFrames = 4,
    PosX = -19,
    PosY = -1
}
ANIMS.ffrg_snail2a = ANIMS.ffrg_snail1a:new{Image = "units/aliens/ffrg_snail2a.png"}
ANIMS.ffrg_snailBa = ANIMS.ffrg_snail1a:new{Image = "units/aliens/ffrg_snailBa.png"}
ANIMS.ffrg_snail1_broken = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_snail1_effigy.png",
    Height = 1,
    PosX = -19,
    PosY = -1
}
ANIMS.ffrg_snail2_broken = ANIMS.ffrg_snail1_broken:new{Image = "units/aliens/ffrg_snail2_effigy.png"}
ANIMS.ffrg_snailB_broken = ANIMS.ffrg_snail1_broken:new{Image = "units/aliens/ffrg_snailB_effigy.png"}
ANIMS.ffrg_snail1e = ANIMS.BaseEmerge:new{
    Image = "units/aliens/ffrg_snail1_emerge.png",
    Height = 1,
    PosX = -23,
    PosY = -9
}
ANIMS.ffrg_snail2e = ANIMS.ffrg_snail1e:new{Image = "units/aliens/ffrg_snail2_emerge.png"}
ANIMS.ffrg_snailBe = ANIMS.ffrg_snail1e:new{Image = "units/aliens/ffrg_snailB_emerge.png"}
ANIMS.ffrg_snailBw = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_snailBw.png",
    PosX = -19,
    PosY = 10
}
ANIMS.ffrg_snailBw_broken = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_snailB_effigyw.png",
    PosX = -19,
    PosY = -1
}
ANIMS.ffrg_snailrevive1 = ANIMS.ffrg_snail1:new{}
ANIMS.ffrg_snailrevive2 = ANIMS.ffrg_snail2:new{}
ANIMS.ffrg_snailreviveB = ANIMS.ffrg_snailB:new{}
ANIMS.ffrg_snailrevive1a = ANIMS.ffrg_snail1a:new{}
ANIMS.ffrg_snailrevive2a = ANIMS.ffrg_snail2a:new{}
ANIMS.ffrg_snailreviveBa = ANIMS.ffrg_snailBa:new{}
ANIMS.ffrg_snailrevive1_broken = ANIMS.ffrg_snail1_broken:new{}
ANIMS.ffrg_snailrevive2_broken = ANIMS.ffrg_snail2_broken:new{}
ANIMS.ffrg_snailreviveB_broken = ANIMS.ffrg_snailB_broken:new{}
ANIMS.ffrg_snailreviveBw = ANIMS.ffrg_snailBw:new{}
ANIMS.ffrg_snailreviveBw_broken = ANIMS.ffrg_snailBw_broken:new{}
ANIMS.ffrg_snailrevive1e = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_snail1_revive.png",
    NumFrames = 8,
    PosX = -19,
    PosY = -1,
    Time = 0.09,
    Loop = false
}
ANIMS.ffrg_snailrevive2e = ANIMS.ffrg_snailrevive1e:new{Image = "units/aliens/ffrg_snail2_revive.png"}
ANIMS.ffrg_snailreviveBe = ANIMS.ffrg_snailrevive1e:new{Image = "units/aliens/ffrg_snailB_revive.png"}

--== Shell ==--
ANIMS.ffrg_shell = ANIMS.EnemyUnit:new{
    Image = "units/aliens/ffrg_shell.png",
    PosX = -15,
    PosY = 3
}
ANIMS.ffrg_shelld = ANIMS.EnemyUnit:new{
    Image = "units/aliens/ffrg_shell_death.png",
    NumFrames = 8,
    Time = 0.14,
    Loop = false,
    PosX = -23,
    PosY = 1
}
ANIMS.ffrg_shelle = ANIMS.EnemyUnit:new{
    Image = "units/aliens/ffrg_shell_emerge.png",
    NumFrames = 8,
    PosX = -19,
    PosY = -1,
    Time = 0.09,
    Loop = false,
}
ANIMS.ffrg_shellw = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_shell_Bw.png",
    PosX = -16,
    PosY = 13
}
ANIMS.ffrg_shellart = ANIMS.ffrg_shell:new{}
ANIMS.ffrg_shellartd = ANIMS.ffrg_shelld:new{}
ANIMS.ffrg_shellartw = ANIMS.ffrg_shellw:new{}

--== Haste Psion ==--
ANIMS.ffrg_jelly_speed = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_jelly_speed.png",
    PosX = -16,
    PosY = -14
}
ANIMS.ffrg_jelly_speeda = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_jelly_speeda.png",
    PosX = -17,
    PosY = -14,
    NumFrames = 4
}
ANIMS.ffrg_jelly_speede = ANIMS.BaseEmerge:new{
    Image = "units/aliens/ffrg_jelly_speed_emerge.png",
    PosX = -23,
    PosY = -21,
    Height = 1
}
ANIMS.ffrg_jelly_speedd = ANIMS.BaseUnit:new{
    Image = "units/aliens/ffrg_jelly_speed_death.png",
    PosX = -18,
    PosY = -14,
    NumFrames = 8,
    Time = 0.14,
    Loop = false
}
ANIMS.ffrg_jelly_speed_ns = ANIMS.MechIcon:new{
    Image = "units/aliens/ffrg_jelly_speed_ns.png",
    Height = 1
}
ANIMS.ffrg_jelly_speed_icon = ANIMS.ffrg_jelly_speed:new{
    Image = "units/aliens/ffrg_jelly_speed_icon.png"
}
ANIMS.ffrg_jelly_speed_icona = ANIMS.ffrg_jelly_speeda:new{
}
ANIMS.ffrg_jelly_speed_icone = ANIMS.ffrg_jelly_speede:new{
}
ANIMS.ffrg_jelly_speed_icond = ANIMS.ffrg_jelly_speedd:new{
}
ANIMS.ffrg_jelly_speed_icon_ns = ANIMS.ffrg_jelly_speed_ns:new{
}


--////////////////////////////////--





--////////////////////////////////--
--//            Units           //--
--////////////////////////////////--


-----------
-- Shell --
-----------

ffrg_Shell1 = Pawn:new{
    Name = "Shell",
    Minor = true,
    IgnoreSmoke = true,
    IsPortrait = false,
    Health = 1,
    Armor = true,
    MoveSpeed = 0,
    Image = "ffrg_shell",
    SkillList = { "ffrg_ShellRevive1" },
    SoundLocation = "/support/bombrock/",
    DefaultTeam = TEAM_ENEMY,
    ImpactMaterial = IMPACT_INSECT,
    ExcludeFromEasyEdit = true
}
ffrg_ShellArt1 = ffrg_Shell1:new{
    Image = "ffrg_shellart"
}
AddPawnName("ffrg_Shell1")
AddPawnName("ffrg_ShellArt1")
modApi:setText("ffrg_Shell1", "Shell")
modApi:setText("ffrg_ShellArt1", "Shell")


-----------------
-- Alpha Shell --
-----------------

ffrg_Shell2 = ffrg_Shell1:new{
    Name = "Alpha Shell",
    Health = 2,
    ImageOffset = 1,
    SkillList = { "ffrg_ShellRevive2" },
    Tier = TIER_ALPHA
}
ffrg_ShellArt2 = ffrg_Shell2:new{
    Image = "ffrg_shellart"
}
AddPawnName("ffrg_Shell2")
AddPawnName("ffrg_ShellArt2")
modApi:setText("ffrg_Shell2", "Alpha Shell")
modApi:setText("ffrg_ShellArt2", "Alpha Shell")


------------------
-- Shell Leader --
------------------

ffrg_ShellBoss = ffrg_Shell1:new{
    Name = "Shell Leader",
    Health = 2,
    Massive = true,
    ImageOffset = 2,
    SkillList = { "ffrg_ShellReviveB" },
    Tier = TIER_BOSS
}
ffrg_ShellArtBoss = ffrg_ShellBoss:new{
    Image = "ffrg_shellart"
}
AddPawnName("ffrg_ShellBoss")
AddPawnName("ffrg_ShellArtBoss")
modApi:setText("ffrg_ShellBoss", "Shell Leader")
modApi:setText("ffrg_ShellArtBoss", "Shell Leader")


-----------
-- Snail --
-----------

ffrg_Snail1 = Pawn:new{
    Name = "Snail",
    Health = 2,
    MoveSpeed = 2,
    Image = "ffrg_snail1",
    SkillList = {  },
    Ranged = 1,
    SoundLocation = "/enemy/burnbug_1/",
    Portrait = "enemy/ffrg_Snail1",
    DefaultTeam = TEAM_ENEMY,
    ImpactMaterial = IMPACT_INSECT,
}
AddPawnName("ffrg_Snail1")
modApi:setText("ffrg_Snail1", "Snail")


-----------------
-- Alpha Snail --
-----------------

ffrg_Snail2 = ffrg_Snail1:new{
    Name = "Alpha Snail",
    Health = 3,
    ImageOffset = 1,
    Image = "ffrg_snail2",
    SkillList = {  },
    SoundLocation = "/enemy/burnbug_2/",
    Portrait = "enemy/ffrg_Snail2",
    Tier = TIER_ALPHA
}
AddPawnName("ffrg_Snail2")
modApi:setText("ffrg_Snail2", "Alpha Snail")


------------------
-- Snail Leader --
------------------

ffrg_SnailBoss = ffrg_Snail1:new{
    Name = "Snail Leader",
    Health = 4,
    Massive = true,
    ImageOffset = 2,
    Image = "ffrg_snailB",
    SkillList = {  },
    Portrait = "enemy/ffrg_SnailB",
    Tier = TIER_BOSS
}
AddPawnName("ffrg_SnailBoss")
modApi:setText("ffrg_SnailBoss", "Snail Leader")


-- These MUST be in reverse due to metatable propogation
local SnailBossConfig = {
    icon = GetParentPath(GetParentPath(...)).."img/combat/icons/ffrg_icon_postmortal_2_B.png",
    trait_identifier = "ffrg_postmortal_2_3",
    alt_pawns = {"ffrg_SnailReviveBoss"},
    spawn_sound = "/enemy/dung_1/spawn_rock",
    split_sound = "/enemy/shaman_1/attack_launch",
    artillery_pawn = "ffrg_ShellArtBoss",
    artillery_bounce = 2,
    artillery_art = "effects/ffrg_shotup_shellB.png"
}
local Snail2Config = {
    icon = GetParentPath(GetParentPath(...)).."img/combat/icons/ffrg_icon_postmortal_2_2.png",
    trait_identifier = "ffrg_postmortal_2_2",
    alt_pawns = {"ffrg_SnailRevive2"},
    spawn_sound = "/enemy/dung_2/spawn_rock",
    split_sound = "/enemy/shaman_1/attack_launch",
    artillery_pawn = "ffrg_ShellArt2",
    artillery_bounce = 2,
    artillery_art = "effects/ffrg_shotup_shell2.png"
}
local Snail1Config = {
    icon = GetParentPath(GetParentPath(...)).."img/combat/icons/ffrg_icon_postmortal_2_1.png",
    trait_identifier = "ffrg_postmortal_2_1",
    alt_pawns = {"ffrg_SnailRevive1"},
    spawn_sound = "/enemy/dung_1/spawn_rock",
    split_sound = "/enemy/shaman_1/attack_launch",
    artillery_pawn = "ffrg_ShellArt1",
    artillery_bounce = 2,
    artillery_art = "effects/ffrg_shotup_shell1.png"
}
ffrg_Postmortal.AddPostmortal("ffrg_SnailBoss","ffrg_ShellBoss",SnailBossConfig)
ffrg_Postmortal.AddPostmortal("ffrg_Snail2","ffrg_Shell2",Snail2Config)
ffrg_Postmortal.AddPostmortal("ffrg_Snail1","ffrg_Shell1",Snail1Config)


-- Duplicates done after to inherit death effects
ffrg_SnailReviveBoss = ffrg_SnailBoss:new{
    Name = "Snail Leader",
    Image = "ffrg_snailreviveB",
    ExcludeFromEasyEdit = true
}
AddPawnName("ffrg_SnailReviveBoss")
modApi:setText("ffrg_SnailReviveBoss", "Snail Leader")
ffrg_SnailRevive2 = ffrg_Snail2:new{
    Name = "Alpha Snail",
    Image = "ffrg_snailrevive2",
    ExcludeFromEasyEdit = true
}
AddPawnName("ffrg_SnailRevive2")
modApi:setText("ffrg_SnailRevive2", "Alpha Snail")
ffrg_SnailRevive1 = ffrg_Snail1:new{
    Name = "Snail",
    Image = "ffrg_snailrevive1",
    ExcludeFromEasyEdit = true
}
AddPawnName("ffrg_SnailRevive1")
modApi:setText("ffrg_SnailRevive1", "Snail")




-- ffrg_Traitor.AddTrait{
--     conditionType = "pawn_type",
--     condition = "ffrg_Slug1",
--     title = "Postmortal",
--     description = "When this unit dies, a Slugling will be spawned from the corpse.",
--     icon = GetParentPath(GetParentPath(...)).."img/combat/icons/ffrg_icon_postmortal_1_1.png",
--     identifier = "ffrg_postmortal_1_1"
-- }
-- ffrg_Traitor.AddTrait{
--     conditionType = "pawn_type",
--     condition = "ffrg_Slug2",
--     title = "Postmortal",
--     description = "When this unit dies, an Alpha Slugling will be spawned from the corpse.",
--     icon = GetParentPath(GetParentPath(...)).."img/combat/icons/ffrg_icon_postmortal_1_2.png",
--     identifier = "ffrg_postmortal_1_2"
-- }
-- ffrg_Traitor.AddTrait{
--     conditionType = "pawn_type",
--     condition = "ffrg_SlugBoss",
--     title = "Postmortal",
--     description = "When this unit dies, three Slugling Leaders will be dispersed to nearby tiles.",
--     icon = GetParentPath(GetParentPath(...)).."img/combat/icons/ffrg_icon_postmortal_1_B.png",
--     identifier = "ffrg_postmortal_1_3"
-- }



-----------------
-- Haste Psion --
-----------------

ffrg_Jelly_Speed1 = Pawn:new{
    Name = "Haste Psion",
    Health = 2,
    LargeShield = true,
    Image = "ffrg_jelly_speed",
    VoidShockImmune = true,
    MoveSpeed = 2,
    DefaultTeam = TEAM_ENEMY,
    ImpactMaterial = IMPACT_BLOB,
    SoundLocation = "/enemy/jelly/",
    Flying = true,
    Leader = FFRG_LEADER_HASTE,
    Tooltip = "ffrg_Jelly_Speed_Tooltip"
}
AddPawnName("ffrg_Jelly_Speed1")
modApi:setText("ffrg_Jelly_Speed1", "Haste Psion")

local ffrg_onGameStateChanged = function(newGameState, oldGameState)
	if newGameState == "Map" then
		ffrg_Jelly_Speed1.Image = "ffrg_jelly_speed_icon"
	else
		ffrg_Jelly_Speed1.Image = "ffrg_jelly_speed"
	end
end
modApi.events.onGameStateChanged:subscribe(ffrg_onGameStateChanged)
