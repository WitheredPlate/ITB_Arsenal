--////////////////////////////////--
--//   (Arsenal) Drop Weapons   //--
--////////////////////////////////--

--== Prime ==--
-- Palm of Saturn

--== Science ==--
-- Force Rake

--////////////////////////////////--





--////////////////////////////////--
--//           Assets           //--
--////////////////////////////////--

local path = mod_loader.mods[modApi.currentMod].resourcePath

local imagePath = path .."img/"

local files = {
    "weapons/ffrg_prime_TC_doublefist.png",
    "weapons/ffrg_prime_heavyshove.png",
    "weapons/ffrg_prime_overdriveleap.png",
    "weapons/ffrg_brute_overdrivecharge.png",
    "weapons/ffrg_ranged_TC_net.png",
    "weapons/ffrg_science_TC_multishove.png",
    "weapons/ffrg_support_overdrivemove.png",
    "weapons/ffrg_support_overdrivebash.png",
    "weapons/ffrg_passive_momentum.png",
    "weapons/ffrg_passive_burnamp.png",
    "effects/ffrg_explo_palmswipe_U.png",
    "effects/ffrg_explo_palmswipe_D.png",
    "effects/ffrg_explo_palmswipe_L.png",
    "effects/ffrg_explo_palmswipe_R.png",
    "effects/ffrg_explo_saturn_U.png",
    "effects/ffrg_explo_saturn_D.png",
    "effects/ffrg_explo_saturn_L.png",
    "effects/ffrg_explo_saturn_R.png",
    "effects/ffrg_explo_rake_U_1.png",
    "effects/ffrg_explo_rake_U_2.png",
    "effects/ffrg_explo_rake_D_1.png",
    "effects/ffrg_explo_rake_D_2.png",
    "effects/ffrg_explo_rake_L_1.png",
    "effects/ffrg_explo_rake_L_2.png",
    "effects/ffrg_explo_rake_R_1.png",
    "effects/ffrg_explo_rake_R_2.png",
    "effects/ffrg_explo_net_0.png",
    "effects/ffrg_explo_net_1.png",
    "effects/ffrg_shotup_net_0.png",
    "effects/ffrg_shotup_net_1.png",
    "effects/ffrg_shadup_net_0.png",
    "effects/ffrg_shadup_net_1.png",
    "combat/ffrg_burn_alert.png"
}

for _, file in ipairs(files) do
    modApi:appendAsset("img/".. file, imagePath .. file)
end

ANIMS.ffrg_Burn_alert = Animation:new{
    Image = "combat/ffrg_burn_alert.png",
    NumFrames = 5,
    Frames = {0,1,2,3,4},
    Lengths = {0.9,0.025,0.025,0.025,0.025},
    Loop = false,
    PosX = 3,
    PosY = -39
}

-- Unused (Probably for Pneumatic Pincers?) --
ANIMS.ffrg_Explo_PalmSwipe_0 = Animation:new{
    Image = "effects/ffrg_explo_palmswipe_U.png",
    NumFrames = 9,
    Time = 0.04,
    PosX = -13,
    PosY = -17
}
ANIMS.ffrg_Explo_PalmSwipe_1 = ANIMS.ffrg_Explo_PalmSwipe_0:new{
    Image = "effects/ffrg_explo_palmswipe_R.png",
    PosY = 3
}
ANIMS.ffrg_Explo_PalmSwipe_2 = ANIMS.ffrg_Explo_PalmSwipe_0:new{
    Image = "effects/ffrg_explo_palmswipe_D.png",
    PosX = -40,
    PosY = 3
}
ANIMS.ffrg_Explo_PalmSwipe_3 = ANIMS.ffrg_Explo_PalmSwipe_0:new{
    Image = "effects/ffrg_explo_palmswipe_L.png",
    PosX = -40
}

-- Palm of Saturn --
ANIMS.ffrg_Explo_Saturn_0 = Animation:new{
    Image = "effects/ffrg_explo_saturn_U.png",
    NumFrames = 16,
    Lengths = {0.04,0.04,0.04,0.04,0.04,0.04,0.04,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05,0.05},
    PosX = -24,
    PosY = -19
}
ANIMS.ffrg_Explo_Saturn_1 = ANIMS.ffrg_Explo_Saturn_0:new{
    Image = "effects/ffrg_explo_saturn_R.png",
    PosY = -4
}
ANIMS.ffrg_Explo_Saturn_2 = ANIMS.ffrg_Explo_Saturn_0:new{
    Image = "effects/ffrg_explo_saturn_D.png",
    PosX = -48,
    PosY = -4
}
ANIMS.ffrg_Explo_Saturn_3 = ANIMS.ffrg_Explo_Saturn_0:new{
    Image = "effects/ffrg_explo_saturn_L.png",
    PosX = -48
}

-- Net Caster --
ANIMS.ffrg_Explo_Net_0 = Animation:new{
    Image = "effects/ffrg_explo_net_0.png",
    NumFrames = 5,
    Time = 0.08,
    PosX = -35,
    PosY = -16
}
ANIMS.ffrg_Explo_Net_1 = ANIMS.ffrg_Explo_Net_0:new{
    Image = "effects/ffrg_explo_net_1.png",
    PosX = -37,
}
ANIMS.ffrg_ShotUp_Net_0 = Animation:new{
    Image = "effects/ffrg_shotup_net_0.png",
    NumFrames = 12,
    Frames = {0,1,2,3,0,1,2,3,0,1,2,3,0,1,2,3,0,1,2,3,0,1,2,3,4,5,6,7,8,9,10,11,8,9,10,11,8},
    Lengths = {0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.02,0.04,0.06,0.07,0.07,0.07,0.07,0.08,0.08,0.09,0.09,0.09,0.1,1},
    PosX = -47,
    PosY = -14,
    Loop = false
}
ANIMS.ffrg_ShotUp_Net_1 = ANIMS.ffrg_ShotUp_Net_0:new{
    Image = "effects/ffrg_shotup_net_1.png",
}
ANIMS.ffrg_ShadUp_Net_1 = Animation:new{
    Image = "effects/ffrg_shadup_net_1.png",
    NumFrames = 9,
    Frames = {0,1,2,3,4,5,6,7,8,5,6,7,8,5},
    Lengths = {0.48,0.04,0.06,0.07,0.07,0.07,0.07,0.08,0.08,0.09,0.09,0.09,0.1,1},
    PosX = -38,
    PosY = -7,
    Loop = false
}
ANIMS.ffrg_ShadUp_Net_0 = ANIMS.ffrg_ShadUp_Net_1:new{
    Image = "effects/ffrg_shadup_net_0.png",
}

-- Force Rake --
ANIMS.ffrg_Explo_Rake_0_1 = Animation:new{
    Image = "effects/ffrg_explo_rake_U_1.png",
    NumFrames = 15,
    Time = 0.025,
    PosX = -27,
    PosY = -17
}
ANIMS.ffrg_Explo_Rake_0_3 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_U_2.png",
    PosY = -16
}
ANIMS.ffrg_Explo_Rake_1_0 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_R_2.png",
    PosY = -16
}
ANIMS.ffrg_Explo_Rake_1_2 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_R_1.png"
}
ANIMS.ffrg_Explo_Rake_2_1 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_D_2.png"
}
ANIMS.ffrg_Explo_Rake_2_3 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_D_1.png",
    PosY = -16
}
ANIMS.ffrg_Explo_Rake_3_0 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_L_1.png",
    PosY = -16
}
ANIMS.ffrg_Explo_Rake_3_2 = ANIMS.ffrg_Explo_Rake_0_1:new{
    Image = "effects/ffrg_explo_rake_L_2.png"
}


--////////////////////////////////--





--////////////////////////////////--
--//           Weapons          //--
--////////////////////////////////--


-----------------
-- Ceres Fists --
-----------------

ffrg_Prime_TC_DoubleFist = Skill:new{
    Name = "Ceres Fists",
    Description = "Strike two adjacent tiles, rotating them in opposite directions.",
    Class = "Prime",
    Icon = "weapons/ffrg_prime_TC_doublefist.png",
    StrikeSound = "",
    Animation = "",
    PathSize = 1,
    TwoClick = true,
    Damage = 1,
    Upgrades = 2,
    UpgradeCost = {2,2},
    TipImage = {
        Unit = Point(2,2),
        Enemy1 = Point(2,1),
        Queued1 = Point(2,2),
        Enemy2 = Point(3,2),
        Target = Point(2,1),
        Second_Click = Point(3,2)
    }
}

ffrg_Prime_TC_DoubleFist_A = ffrg_Prime_TC_DoubleFist:new{
    UpgradeDescription = "Increase damage by 1.",
    Damage = 2
}

ffrg_Prime_TC_DoubleFist_B = ffrg_Prime_TC_DoubleFist:new{
    UpgradeDescription = "Increase damage by 1.",
    Damage = 2
}

ffrg_Prime_TC_DoubleFist_AB = ffrg_Prime_TC_DoubleFist:new{
    Damage = 3
}

Weapon_Texts.ffrg_Prime_TC_DoubleFist_Upgrade1 = "+1 Damage"
Weapon_Texts.ffrg_Prime_TC_DoubleFist_Upgrade2 = "+1 Damage"

function ffrg_Prime_TC_DoubleFist:GetSkillEffect(p1, p2)
    local ret = SkillEffect()
    local damage = ffrg_Rotate.RotateDamage(p2,0,{damage = self.Damage})
    ret:AddDamage(damage)
    return ret
end

function ffrg_Prime_TC_DoubleFist:GetSecondTargetArea(p1, p2)
    local ret = PointList()
    for i = 0, 3 do
        local curr = p1+DIR_VECTORS[i]
        if Board:IsValid(curr) and curr ~= p2 then ret:push_back(curr) end
    end
    return ret
end

function ffrg_Prime_TC_DoubleFist:GetFinalEffect(p1, p2, p3)
    local ret = SkillEffect()
    local damage1 = ffrg_Rotate.RotateDamage(p2,0,{damage = self.Damage})
    local damage2 = ffrg_Rotate.RotateDamage(p3,1,{damage = self.Damage})
    damage1.sAnimation = self.Animation.."0"
    damage1.sSound = self.StrikeSound
    damage2.sAnimation = self.Animation.."1"
    damage2.sSound = self.StrikeSound
    ret:AddMelee(p1,damage1,FULL_DELAY)
    ret:AddDelay(0.05)
    ret:AddMelee(p1,damage2,FULL_DELAY)
    return ret
end

--------------------
-- Palm of Saturn --
--------------------

ffrg_Prime_HeavyShove = Skill:new{
    Name = "Palm of Saturn",
    Description = "Shove an adjacent tile away with incredible force.",
    Class = "Prime",
    Icon = "weapons/ffrg_prime_heavyshove.png",
    HitSound = "impact/generic/general",
    HitSound2 = "mech/brute/needle_mech/death",
    Animation = "ffrg_Explo_Saturn_",
    LaunchSound = "props/smoke_flood",
    PathSize = 1,
    Limited = 2,
    Force = 4,
    PowerCost = 2,
    Upgrades = 2,
    UpgradeCost = {1,3},
    TipImage = {
        Unit = Point(2,4),
        Enemy = Point(2,3),
        Target = Point(2,3),
        Mountain = Point(2,0),
        Length = 5
    }
}

ffrg_Prime_HeavyShove_A = ffrg_Prime_HeavyShove:new{
    UpgradeDescription = "Increases uses per battle by 1.",
    Limited = 3
}
ffrg_Prime_HeavyShove_B = ffrg_Prime_HeavyShove:new{
    UpgradeDescription = "Increase force to infinite.\nKill on impact.",
    Force = ffrg_Shove.FORCE_DEATH
}
ffrg_Prime_HeavyShove_AB = ffrg_Prime_HeavyShove:new{
    Limited = 3,
    Force = ffrg_Shove.FORCE_DEATH
}

Weapon_Texts.ffrg_Prime_HeavyShove_Upgrade1 = "+1 Use"
Weapon_Texts.ffrg_Prime_HeavyShove_Upgrade2 = "Singularity"

function ffrg_Prime_HeavyShove:GetSkillEffect(p1, p2)
    local ret = SkillEffect()
    local direction = GetDirection(p2 - p1)
    local melee = SpaceDamage(p2,0)
    melee.bHide = true
    ffrg_Shove.Shove(p2, direction, self.Force, {ret = ret, mode = "simple", delay = 0.27, origin = p1, bounce_data = {{bounce_type = "single", bounce = -3},{bounce_type = "trail_2", bounce = -2}}})
    ret:AddScript("Board:AddAnimation("..p2:GetString()..",\""..self.Animation..direction.."\",1)")
    ret:AddDelay(0.2)
    ret:AddDamage(SoundEffect(Point(-1,-1),self.HitSound))
    ret:AddDamage(SoundEffect(Point(-1,-1),self.HitSound2))
    ret:AddDelay(0.05)
    ret:AddMelee(p1, melee, NO_DELAY)
    ret:AddDelay(0.39)
    return ret
end


----------------
-- Net Caster --
----------------

ffrg_Ranged_TC_Net = LineArtillery:new{
    Name = "Net Caster",
    Description = "Fire an artillery that rotates an area in either direction.",
    Class = "Ranged",
    Icon = "weapons/ffrg_ranged_TC_net.png",
    LaunchSound = "weapons/ranged_arachnoid",
    WhooshSound = "impact/generic/grapple",
    HitSound = "impact/generic/general",
    ArtilleryAnimation = "ffrg_ShotUp_Net_",
    ShadowAnimation = "ffrg_ShadUp_Net_",
    Explosion = "",
    Animation = "ffrg_Explo_Net_",
    AccelerateAlly = false,
    TwoClick = true,
    Limited = 2,
    Upgrades = 2,
    UpgradeCost = {2,2},
    TipImage = {
        Unit = Point(2,4),
        Enemy1 = Point(2,1),
        Queued1 = Point(1,1),
        Enemy2 = Point(3,1),
        Enemy3 = Point(2,0),
        Target = Point(2,1),
        Mountain = Point(2,3),
        Second_Click = Point(1,3),
        CustomEnemy = "Burnbug2",
        Length = 5
    }
}

ffrg_Ranged_TC_Net_A = ffrg_Ranged_TC_Net:new{
    UpgradeDescription = "Removes use restriction in battles.",
    Limited = 0
}
ffrg_Ranged_TC_Net_B = ffrg_Ranged_TC_Net:new{
    UpgradeDescription = "Applies Acceleration when targeting allies.",
    AccelerateAlly = true,
    TipImage = {
        Unit = Point(2,4),
        Enemy1 = Point(2,1),
        Queued1 = Point(1,1),
        Enemy2 = Point(2,0),
        Friendly = Point(3,1),
        Target = Point(2,1),
        Mountain = Point(2,3),
        Second_Click = Point(1,3),
        CustomEnemy = "Burnbug2",
        Length = 5
    }
}
ffrg_Ranged_TC_Net_AB = ffrg_Ranged_TC_Net:new{
    Limited = 0,
    AccelerateAlly = true,
    TipImage = {
        Unit = Point(2,4),
        Enemy1 = Point(2,1),
        Queued1 = Point(1,1),
        Enemy2 = Point(2,0),
        Friendly = Point(3,1),
        Target = Point(2,1),
        Mountain = Point(2,3),
        Second_Click = Point(1,3),
        CustomEnemy = "Burnbug2",
        Length = 5
    }
}

Weapon_Texts.ffrg_Ranged_TC_Net_Upgrade1 = "Unlimited Uses"
Weapon_Texts.ffrg_Ranged_TC_Net_Upgrade2 = "Accelerate Ally"

function ffrg_Ranged_TC_Net:GetSkillEffect(p1, p2)
    local ret = SkillEffect()
    for i = DIR_START, DIR_END do
        local curr = p2+DIR_VECTORS[i]
        local damage
        if self.AccelerateAlly and Board:IsPawnTeam(curr,TEAM_PLAYER) then
            damage = ffrg_ActionsPlus.AccelerateDamage(curr)
        else
            damage = ffrg_Rotate.RotateDamage(curr, 1, {icon = false})
        end
        ret:AddDamage(damage)
    end
    local damage
    if self.AccelerateAlly and Board:IsPawnTeam(p2,TEAM_PLAYER) then
        damage = ffrg_ActionsPlus.AccelerateDamage(p2)
    else
        damage = ffrg_Rotate.RotateDamage(p2, 1, {icon = false})
    end
    ret:AddDamage(damage)
    return ret
end

function ffrg_Ranged_TC_Net:GetSecondTargetArea(p1, p2)
    local ret = PointList()

    for _, i in ipairs({Point(1,2), Point(1,-2), Point(-1,2), Point(-1,-2), Point(2,1), Point(2,-1), Point(-2,1), Point(-2,-1)}) do
        local curr = p2 + i
        if Board:IsValid(curr) then
            ret:push_back(curr)
        end
    end

    return ret
end

function ffrg_CustomProjectile_NetCastHeightMap(portion)
    return (1-(((2*portion)-1)^2))*72
end

function ffrg_Ranged_TC_Net:GetFinalEffect(p1, p2, p3)
    local ret = SkillEffect()
    local rot = 0
    if p3 - p2 == Point(1,2) or p3 - p2 == Point(-1,-2) or p3 - p2 == Point(2,-1) or p3 - p2 == Point(-2,1) then
        rot = 1
    end
    ret:AddBounce(p1,2)
    ffrg_CustomProjectile.AddCustomArtillery(p1,p2,self.ArtilleryAnimation..rot,{duration = 1.43, ret = ret, path = true, directional = false, height_map = "ffrg_CustomProjectile_NetCastHeightMap", shadow = false, custom_shadow = self.ShadowAnimation..rot})
    ret:AddDelay(0.48)
    ret:AddDamage(SoundEffect(Point(-1,-1),self.WhooshSound))
    ret:AddDelay(0.95)
    for i = DIR_START, DIR_END do
        local curr = p2+DIR_VECTORS[i]
        local damage
        if self.AccelerateAlly and Board:IsPawnTeam(curr,TEAM_PLAYER) then
            damage = ffrg_ActionsPlus.AccelerateDamage(curr)
        else
            damage = ffrg_Rotate.RotateDamage(curr, rot)
        end
        damage.sSound = self.HitSound
        ret:AddDamage(damage)
        ret:AddBounce(curr,1)
    end
    local damage
    if self.AccelerateAlly and Board:IsPawnTeam(p2,TEAM_PLAYER) then
        damage = ffrg_ActionsPlus.AccelerateDamage(p2)
    else
        damage = ffrg_Rotate.RotateDamage(p2, rot)
    end
    damage.sSound = self.HitSound
    damage.sAnimation = self.Animation..rot
    ret:AddDamage(damage)
    ret:AddBounce(p2,1)
    return ret
end


--------------------
-- Helios Bombard --
--------------------

function ffrg_CustomProjectile_HeliosHeightMap(portion)
    return (1-((2.5*portion-1)^2)+((1.75*portion)^4.2))*54
end


----------------
-- Force Comb --
----------------

ffrg_Science_TC_MultiShove = Skill:new{
    Name = "Force Rake",
    Description = "Target multiple tiles, shoving them to either side.",
    Class = "Science",
    Icon = "weapons/ffrg_science_TC_multishove.png",
    LaunchSound = "weapons/mass_shift",
    RakeSound = "impact/generic/arachnoid",
    Animation = "ffrg_Explo_Rake_",
    TwoClick = true,
    Range = 2,
    Force = 2,
    PowerCost = 1,
    Upgrades = 2,
    UpgradeCost = {1,2},
    TipImage = {
        Unit = Point(1,3),
        Enemy = Point(1,2),
        Enemy2 = Point(1,1),
        Mountain = Point(3,2),
        Target = Point(1,1),
        Second_Click = Point(2,1),
        Length = 5
    }
}

ffrg_Science_TC_MultiShove_A = ffrg_Science_TC_MultiShove:new{
    UpgradeDescription = "Extend the reach of the attack by 1 tile.",
    Range = 3,
    TipImage = {
        Unit = Point(1,3),
        Enemy = Point(1,2),
        Enemy2 = Point(1,1),
        Enemy3 = Point(1,0),
        Mountain = Point(3,1),
        Target = Point(1,0),
        Second_Click = Point(2,0),
        Length = 5
    }
}
ffrg_Science_TC_MultiShove_B = ffrg_Science_TC_MultiShove:new{
    UpgradeDescription = "Increases force of shove by 1.",
    Force = 3
}
ffrg_Science_TC_MultiShove_AB = ffrg_Science_TC_MultiShove:new{
    Force = 3,
    Range = 3,
    TipImage = {
        Unit = Point(1,3),
        Enemy = Point(1,2),
        Enemy2 = Point(1,1),
        Enemy3 = Point(1,0),
        Mountain = Point(3,1),
        Target = Point(1,0),
        Second_Click = Point(2,0),
        Length = 5
    }
}

Weapon_Texts.ffrg_Science_TC_MultiShove_Upgrade1 = "+1 Range"
Weapon_Texts.ffrg_Science_TC_MultiShove_Upgrade2 = "+1 Force"

local function DirSplit(dir)
    if dir == 0 or dir == 2 then return { 1, 3 }
    else return { 0, 2 } end
    return ""
end

local function direction_rotate(dir, rev)
    if rev then
        if dir ~= 3 then return dir + 1
        else return 0
        end
    else
        if dir ~= 0 then return dir - 1
        else return 3
        end
    end
end

function ffrg_Science_TC_MultiShove:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for k = 1, self.Range do
			local curr = DIR_VECTORS[i]*k + point
			ret:push_back(curr)
			if not Board:IsValid(curr) then
				break
			end
		end
	end

	return ret
end

function ffrg_Science_TC_MultiShove:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
    local distance = p1:Manhattan(p2)
    local direction = GetDirection(p2-p1)

    for i = 1, distance do
        local curr = p1+DIR_VECTORS[direction]*i
        local prevdam = SpaceDamage(curr,0,5)
        ret:AddDamage(prevdam)
    end

	return ret
end

function ffrg_Science_TC_MultiShove:GetSecondTargetArea(p1, p2)
	local ret = PointList()
    local distance = p1:Manhattan(p2)
    local direction = GetDirection(p2-p1)
    local split = DirSplit(direction)

    for i = 1, distance do
        local curr = DIR_VECTORS[direction]*i + p1
        for _, j in ipairs(split) do
            curr2 = curr + DIR_VECTORS[j]
            if Board:IsValid(curr2) then
                ret:push_back(curr2)
            end
        end
    end

	return ret
end

local ffrg_Science_TC_MultiShove_delays = {
    0.15,
    0.41,
    0.68
}

function ffrg_Science_TC_MultiShove:GetFinalEffect(p1, p2, p3)
	local ret = SkillEffect()
    local distance = p1:Manhattan(p2)
    local direction = GetDirection(p2-p1)
    local rotated

    local sidevec = DIR_VECTORS[direction_rotate(direction)]
    for i = 1, distance do
        local curr = DIR_VECTORS[direction]*i + p1
        if curr + sidevec == p3 or curr - sidevec == p3 then
            rotated = GetDirection(p3 - curr)
            break
        end
    end
    for i = 1, distance do
        local curr = p1+DIR_VECTORS[direction]*i
        ffrg_Shove.Shove(curr, rotated, self.Force, {standard_anim = "air", ret = ret, mode = "simple", delay = ffrg_Science_TC_MultiShove_delays[i], origin = p1})
    end
    ret:AddDelay(0.1)
    for i = 1, distance do
        local curr = p1+DIR_VECTORS[direction]*i
        if i ~= 1 then
            ret:AddDelay(0.26)
        end
        local anim = SpaceDamage(curr,0)
        anim.bHide = true
        anim.sSound = self.RakeSound
        anim.sAnimation = self.Animation..direction.."_"..rotated
        ret:AddDamage(anim)
    end

	return ret
end


--------------------
-- Overdrive Line --
--------------------

ffrg_Prime_OverdriveLeap = Skill:new{
    Name = "Overdrive Leap",
    Description = "Leap to a tile within range. Overclock self.",
    Class = "Prime",
    Icon = "weapons/ffrg_prime_overdriveleap.png",
    LaunchSound = "weapons/leap",
    LandSound = "impact/generic/mech",
    Range = 3,
    Limited = 1,
    Upgrades = 2,
    UpgradeCost = {1,2},
    TipImage = {
        Unit = Point(2,3),
        Target = Point(2,1),
        Length = 5
    }
}
ffrg_Prime_OverdriveLeap_A = ffrg_Prime_OverdriveLeap:new{
    UpgradeDescription = "Remove the restriction on range.",
    Range = 7,
    TipImage = {
        Unit = Point(2,4),
        Target = Point(2,0),
        Length = 5
    }
}
ffrg_Prime_OverdriveLeap_B = ffrg_Prime_OverdriveLeap:new{
    UpgradeDescription = "Increases uses per battle by 1.",
    Limited = 2
}
ffrg_Prime_OverdriveLeap_AB = ffrg_Prime_OverdriveLeap:new{
    Range = 7,
    Limited = 2,
    TipImage = {
        Unit = Point(2,4),
        Target = Point(2,0),
        Length = 5
    }
}
Weapon_Texts.ffrg_Prime_OverdriveLeap_Upgrade1 = "Unlimited Range"
Weapon_Texts.ffrg_Prime_OverdriveLeap_Upgrade2 = "+1 Use"
function ffrg_Prime_OverdriveLeap:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for k = 1, self.Range do
			local curr = DIR_VECTORS[i]*k + point
			if not Board:IsValid(curr) then
				break
			end
			if not Board:IsBlocked(curr,Pawn:GetPathProf()) then
                ret:push_back(curr)
            end
		end
	end

	return ret
end
function ffrg_Prime_OverdriveLeap:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local leap = PointList()
    leap:push_back(p1)
    leap:push_back(p2)
    local overclock = ffrg_ActionsPlus.OverclockDamage(p1,{self_force = true})
    overclock.loc = p2
    ret:AddBounce(p1,-2)
    ret:AddBurst(p1,"Emitter_Burst_$tile",DIR_NONE)
    ret:AddLeap(leap,FULL_DELAY)
    ret:AddBounce(p2,2)
    ret:AddDamage(SoundEffect(Point(-1,-1),self.LandSound))
    ret:AddDelay(0.1)
    ret:AddDamage(overclock)
	return ret
end

ffrg_Brute_OverdriveCharge = Skill:new{
    Name = "Overdrive Charge",
    Description = "Charge to a tile. Overclock self.",
    Class = "Brute",
    Icon = "weapons/ffrg_brute_overdrivecharge.png",
    LaunchSound = "/weapons/charge",
    Limited = 1,
    Upgrades = 1,
    UpgradeCost = {2},
    TipImage = {
        Unit = Point(2,3),
        Target = Point(2,1)
    }
}
ffrg_Brute_OverdriveCharge_A = ffrg_Brute_OverdriveCharge:new{
    UpgradeDescription = "Increases uses per battle by 1.",
    Limited = 2
}
Weapon_Texts.ffrg_Brute_OverdriveCharge_Upgrade1 = "+1 Use"
function ffrg_Brute_OverdriveCharge:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
		for k = 1, 7 do
			local curr = DIR_VECTORS[i]*k + point
			if not Board:IsValid(curr) then
				break
			end
			if not Board:IsBlocked(curr,Pawn:GetPathProf()) then
                ret:push_back(curr)
            else
                break
            end
		end
	end

	return ret
end
function ffrg_Brute_OverdriveCharge:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
    local direction = GetDirection(p2-p1)
    local distance = p1:Manhattan(p2)
	local charge = PointList()
    for i = 0, distance do
        local curr = p1 + (DIR_VECTORS[direction]*i)
        charge:push_back(curr)
    end
    local overclock = ffrg_ActionsPlus.OverclockDamage(p1,{self_force = true})
    overclock.loc = p2
    ret:AddCharge(charge,NO_DELAY)
    for i = 1, distance do
        local curr = p1 + (DIR_VECTORS[direction]*(i-1))
        ret:AddBounce(curr,-1)
        ret:AddDelay(0.06)
    end
    ret:AddDelay(0.1)
    ret:AddDamage(overclock)
	return ret
end

ffrg_Support_OverdriveMove = Skill:new{
    Name = "Overdrive Scuttle",
    Description = "Move to a tile within distance. Overclock self.",
    Class = "",
    Icon = "weapons/ffrg_support_overdrivemove.png",
    Limited = 1,
    Movement = 2,
    Upgrades = 2,
    UpgradeCost = {1,2},
    TipImage = {
        Unit = Point(2,3),
        Target = Point(2,1)
    }
}
ffrg_Support_OverdriveMove_A = ffrg_Support_OverdriveMove:new{
    UpgradeDescription = "Increases movement range by 2.",
    Movement = 4,
    TipImage = {
        Unit = Point(3,3),
        Target = Point(1,1)
    }
}
ffrg_Support_OverdriveMove_B = ffrg_Support_OverdriveMove:new{
    UpgradeDescription = "Increases uses per battle by 1.",
    Limited = 2
}
ffrg_Support_OverdriveMove_AB = ffrg_Support_OverdriveMove:new{
    Limited = 2,
    Movement = 4,
    TipImage = {
        Unit = Point(3,3),
        Target = Point(1,1)
    }
}
Weapon_Texts.ffrg_Support_OverdriveMove_Upgrade1 = "+2 Move"
Weapon_Texts.ffrg_Support_OverdriveMove_Upgrade2 = "+1 Use"
function ffrg_Support_OverdriveMove:GetTargetArea(point)
	return Board:GetReachable(point, self.Movement, Pawn:GetPathProf())
end
function ffrg_Support_OverdriveMove:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
    local overclock = ffrg_ActionsPlus.OverclockDamage(p1,{self_force = true})
    overclock.loc = p2
    ret:AddMove(Board:GetPath(p1, p2, Pawn:GetPathProf()), FULL_DELAY)
    ret:AddDelay(0.1)
    ret:AddDamage(overclock)
	return ret
end

ffrg_Support_OverdriveBash = Skill:new{
    Name = "Overdrive Bash",
    Description = "Flip an adjacent tile. Overclock self.",
    Class = "",
    Icon = "weapons/ffrg_support_overdrivebash.png",
    LaunchSound = "/weapons/shield_bash",
    Animation = "SwipeClaw1",
    Limited = 1,
    Upgrades = 1,
    UpgradeCost = {2},
    TipImage = {
        Unit = Point(2,3),
        Enemy1 = Point(2,2),
        Queued1 = Point(2,3),
        Target = Point(2,2),
        CustomEnemy = "Firefly2"
    }
}
ffrg_Support_OverdriveBash_A = ffrg_Support_OverdriveBash:new{
    UpgradeDescription = "Increases uses per battle by 1.",
    Limited = 2
}
Weapon_Texts.ffrg_Support_OverdriveBash_Upgrade1 = "+1 Use"
function ffrg_Support_OverdriveBash:GetTargetArea(point)
	local ret = PointList()
	for i = DIR_START, DIR_END do
        local curr = DIR_VECTORS[i] + point
        if Board:IsValid(curr) then
            ret:push_back(curr)
        end
	end

	return ret
end
function ffrg_Support_OverdriveBash:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
    local damage = SpaceDamage(p2,0,DIR_FLIP)
    damage.sAnimation = self.Animation
    local overclock = ffrg_ActionsPlus.OverclockDamage(p1,{self_force = true})
    ret:AddMelee(p1,damage,NO_DELAY)
    ret:AddDelay(0.2)
    ret:AddDamage(overclock)
	return ret
end


---------------------
-- Induction Coils --
---------------------

ffrg_Passive_BurnAmp = PassiveSkill:new{
    Name = "Induction Coils",
    Description = "All Vek take +1 damage from Fire.",
    Class = "",
    Icon = "weapons/ffrg_passive_burnamp.png",
    Passive = "ffrg_Passive_BurnAmp",
    PathSize = INT_MAX,
    PowerCost = 2,
    TipImage = {
        Unit = Point(2,3),
        Enemy = Point(2,2),
        Fire = Point(2,2),
        Target = Point(2,2),
    }
}

function ffrg_Passive_BurnAmp:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddScript("Board:GetPawn(Point(2,2)):ModifyHealth(-2,true,0)")
    local anim = SpaceDamage(p2,0)
    anim.sAnimation = "ffrg_Burn_alert"
    ret:AddDamage(anim)
	return ret
end

local last_attack_order = 0
local current_attack_order = 0
local fire_loop_stopper = false

local function ffrg_onMissionUpdate(mission)
    if IsPassiveSkill("ffrg_Passive_BurnAmp") then
        last_attack_order = current_attack_order
        current_attack_order = Board:GetAttackOrder()
    end
end

local function ffrg_onPawnDamaged(mission,pawn,damageTaken)
    if IsPassiveSkill("ffrg_Passive_BurnAmp") and not fire_loop_stopper and last_attack_order == 1 and ( Board:GetBusyState() == 1 or Board:GetBusyState() == 6 ) and pawn:IsFire() and pawn:GetTeam() == TEAM_ENEMY and damageTaken == 1 and pawn:GetHealth() > 0 then
        local pTable = _G[pawn:GetType()]
        if pTable and pTable.DefaultFaction == FACTION_DEFAULT then -- Only damage vek
            fire_loop_stopper = true
            if pawn:GetHealth() == 1 then pawn:Kill(false)
            else pawn:ModifyHealth(-1,true,0) end
            modApi:runLater(function() modApi:runLater(function() fire_loop_stopper = false end) end)
        end
    end
end
modapiext.events.onPawnDamaged:subscribe(ffrg_onPawnDamaged)
modApi.events.onMissionUpdate:subscribe(ffrg_onMissionUpdate)


------------------------
-- Momentum Conserver --
------------------------

ffrg_Passive_Momentum = PassiveSkill:new{
    Name = "Momentum Conserver",
    Description = "Mechs are Accelerated on turns they do not move.",
    Class = "",
    Icon = "weapons/ffrg_passive_momentum.png",
    Passive = "ffrg_Passive_Momentum",
    PathSize = INT_MAX,
    PowerCost = 1,
    TipImage = {
        Unit = Point(3,2),
        Friendly = Point(1,3),
        Target = Point(1,1),
        Length = 3.5
    }
}

function ffrg_Passive_Momentum:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
    ret:AddMove(Board:GetPath(Point(1,3), Point(1,1), PATH_GROUND), FULL_DELAY)
    ret.effect:back().bHide = true
    ret:AddDelay(0.25)
    local accelerate = ffrg_ActionsPlus.AccelerateDamage(Point(3,2))
    accelerate.bHide = true
    ret:AddDamage(accelerate)
	return ret
end

local function ffrg_onPatientTrigger(pawn)
    if IsPassiveSkill("ffrg_Passive_Momentum") then
        ffrg_ActionsPlus.Accelerate(pawn)
    end
end
ffrg_PilotFactory.events.onPatientTrigger:subscribe(ffrg_onPatientTrigger)


--////////////////////////////////--





--////////////////////////////////--
--//        Modifications       //--
--////////////////////////////////--


--////////////////////////////////--
