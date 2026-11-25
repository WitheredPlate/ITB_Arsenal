--////////////////////////////////--
--//  (Arsenal) Weapon Balance  //--
--////////////////////////////////--

--== Brute ==--
-- Ramming Engines (++-)
-- Reverse Thrusters (+++-)

--== Science ==--
-- Attraction Pulse (+++)
-- Gravity Well (++)


--////////////////////////////////--

--////////////////////////////////--
--//           Assets           //--
--////////////////////////////////--

local path = mod_loader.mods[modApi.currentMod].resourcePath

local imagePath = path .."img/"

local files = {
    "effects/ffrg_explo_pull_U.png",
    "effects/ffrg_explo_pull_R.png",
    "effects/ffrg_explo_pull_D.png",
    "effects/ffrg_explo_pull_L.png"
}

for _, file in ipairs(files) do
    modApi:appendAsset("img/".. file, imagePath .. file)
end

--== Attraction Pulse & Gravity Well ==--
ANIMS.ffrg_Explo_Pull_1_0 = Animation:new{
    Image = "effects/ffrg_explo_pull_U.png",
    NumFrames = 5,
    Time = 0.08,
    PosX = -22,
    PosY = -1
}
ANIMS.ffrg_Explo_Pull_1_1 = ANIMS.ffrg_Explo_Pull_1_0:new{
    Image = "effects/ffrg_explo_pull_R.png",
    PosY = -5
}
ANIMS.ffrg_Explo_Pull_1_2 = ANIMS.ffrg_Explo_Pull_1_0:new{
    Image = "effects/ffrg_explo_pull_D.png",
    PosX = -16,
    PosY = -5
}
ANIMS.ffrg_Explo_Pull_1_3 = ANIMS.ffrg_Explo_Pull_1_0:new{
    Image = "effects/ffrg_explo_pull_L.png",
    PosX = -16
}
ANIMS.ffrg_Explo_Pull_2_0 = ANIMS.ffrg_Explo_Pull_1_0:new{
    Time = 0.05
}
ANIMS.ffrg_Explo_Pull_2_1 = ANIMS.ffrg_Explo_Pull_1_1:new{
    Time = 0.05
}
ANIMS.ffrg_Explo_Pull_2_2 = ANIMS.ffrg_Explo_Pull_1_2:new{
    Time = 0.05
}
ANIMS.ffrg_Explo_Pull_2_3 = ANIMS.ffrg_Explo_Pull_1_3:new{
    Time = 0.05
}

--////////////////////////////////--


----------------------
-- Attraction Pulse --
----------------------

Science_Pullmech.Upgrades = 1
Science_Pullmech.UpgradeCost = {3}
Science_Pullmech.Force = 1
Science_Pullmech.PullAnimation = "ffrg_Explo_Pull_1_"
Science_Pullmech.TwoClick = true
Science_Pullmech.TipImage = {
    Unit = Point(2,2),
    Enemy = Point(2,0),
    Enemy2 = Point(4,2),
    Target = Point(2,0),
    Second_Click = Point(4,2)
}

Science_Pullmech_A = Science_Pullmech:new{
    Force = 2,
    PullAnimation = "ffrg_Explo_Pull_2_",
    TipImage = {
        Unit = Point(1,2),
        Enemy = Point(1,0),
        Enemy2 = Point(4,2),
        Target = Point(1,0),
        Second_Click = Point(4,2)
    }
}

modApi:setText("Science_Pullmech_Description", "Fire two pulling projectiles in different directions.")
modApi:setText("Science_Pullmech_A_UpgradeDescription", "Increases force of pull by 1.")
modApi:setText("Science_Pullmech_Upgrade1", "+1 Force")

function Science_Pullmech:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
    local direction = GetDirection(p2 - p1)
    local backDirection = GetDirection(p1 - p2)
	local target = GetProjectileEnd(p1,p2)
    local damage = SpaceDamage(target, self.Damage, backDirection)
    damage.sAnimation = self.PullAnimation..direction
    if self.Force > 1 then
        damage.iPush = 5
        ffrg_Shove.Shove(target, backDirection, self.Force, {ret = ret, mode = "simple", delay = 0.05*(p1:Manhattan(p2)), origin = p1})
    end
	if Board:IsPawnTeam(target, TEAM_PLAYER) then
		damage.iShield = self.Shield
	elseif Board:IsPawnTeam(target, TEAM_ENEMY) then
		damage.iAcid = self.Acid
	end
	ret:AddProjectile(damage,"effects/shot_pull", NO_DELAY)
    local temp = p1 + DIR_VECTORS[direction]
    ret:AddDelay(0.05)
	while temp ~= target do
        ret:AddDelay(0.05)
        ret:AddBounce(temp,-1)
        temp = temp + DIR_VECTORS[direction]
	end
	return ret
end

function Science_Pullmech:GetSecondTargetArea(p1,p2)
	local dir = GetDirection(p2-p1)
	local ret = PointList()

	for i = 1, 3 do
		for j = 1, 8 do
			local curr = Point(p1 + DIR_VECTORS[(dir+i)%4] * j)
			if not Board:IsValid(curr) then
				break
			end
			ret:push_back(curr)

			if Board:IsBlocked(curr, PATH_PROJECTILE) then
				break
			end
		end
	end
	return ret
end

function Science_Pullmech:GetFinalEffect(p1,p2,p3)
	local ret = SkillEffect()
    local direction = GetDirection(p2 - p1)
    local direction2 = GetDirection(p3 - p1)
    local backDirection = GetDirection(p1 - p2)
    local backDirection2 = GetDirection(p1 - p3)
    local target = GetProjectileEnd(p1,p2)
    local target2 = GetProjectileEnd(p1,p3)
    local damage = SpaceDamage(target, self.Damage, backDirection)
    local damage2 = SpaceDamage(target2, self.Damage, backDirection2)
    damage.sAnimation = self.PullAnimation..direction
    damage2.sAnimation = self.PullAnimation..direction2
    if self.Force > 1 then
        damage.iPush = 5
        damage2.iPush = 5
        ffrg_Shove.Shove(target, backDirection, self.Force, {ret = ret, mode = "simple", delay = (0.05*(p1:Manhattan(target))+0.05), origin = p1})
        ffrg_Shove.Shove(target2, backDirection2, self.Force, {ret = ret, mode = "simple", delay = (0.05*(p1:Manhattan(target2))+0.05), origin = p1})
    end
    ret:AddDelay(0.05)
	ret:AddProjectile(damage,"effects/shot_pull", NO_DELAY)
    ret:AddProjectile(damage2,"effects/shot_pull", NO_DELAY)

    local temp = p1 + DIR_VECTORS[direction]
    local temp2 = p1 + DIR_VECTORS[direction2]
    ret:AddDelay(0.05)
	while temp ~= target or temp2 ~= target2 do
        ret:AddDelay(0.05)
        if temp ~= target then
            ret:AddBounce(temp,-1)
            temp = temp + DIR_VECTORS[direction]
        end
        if temp2 ~= target2 then
            ret:AddBounce(temp2,-1)
            temp2 = temp2 + DIR_VECTORS[direction2]
        end
	end

	return ret
end

Deploy_PullTankShot.TwoClick = false
Deploy_PullTankShot.Upgrades = 0

------------------
-- Gravity Well --
------------------

Science_Gravwell.Upgrades = 1
Science_Gravwell.UpgradeCost = {2}
Science_Gravwell.PullAnimation = "ffrg_Explo_Pull_2_"
Science_Gravwell.Force = 2
Science_Gravwell.TipImage.Length = 4.5

modApi:setText("Science_Gravwell_Description", "Fire an artillery shot that shoves its target towards you.")
modApi:setText("Science_Gravwell_A_UpgradeDescription", "Increases force of shove by 1.")
modApi:setText("Science_Gravwell_Upgrade1", "+1 Force")

Science_Gravwell_A = Science_Gravwell:new{
    Force = 3,
    TipImage = {
        Unit = Point(2,4),
        Enemy = Point(2,0),
        Target = Point(2,0),
        Length = 5
    }
}

function Science_Gravwell:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
    ffrg_Shove.Shove(p2, GetDirection(p1 - p2), self.Force, {standard_anim = "air", ret = ret, mode = "simple", delay = (0.8), origin = p1, bounce_data = {{bounce_type = "single", bounce = -2}}})
    ret:AddDelay(0.05)
    ret:AddBounce(p1,-1)
	local damage = SpaceDamage(p2, self.Damage, 5)
    damage.sAnimation = self.PullAnimation..GetDirection(p2 - p1)
    ret:AddArtillery(damage,"effects/shot_pull_U.png")
	return ret
end


----------------
-- Titan Fist --
----------------

Prime_Punchmech.Force = 1
Prime_Punchmech_A.Force = 2
Prime_Punchmech_A.PathSize = 1
Prime_Punchmech_A.TipImage = {
    Unit = Point(2,3),
    Enemy = Point(2,2),
    Target = Point(2,2)
}
Prime_Punchmech_AB.Force = 2
Prime_Punchmech_AB.PathSize = 1
Prime_Punchmech_AB.TipImage = {
    Unit = Point(2,3),
    Enemy = Point(2,2),
    Target = Point(2,2)
}
modApi:setText("Prime_Punchmech_Upgrade1", "+1 Force")
modApi:setText("Prime_Punchmech_A_UpgradeDescription", "Increases force of push by 1.")

local PunchSkillEffectOld = Prime_Punchmech.GetSkillEffect

function Prime_Punchmech:GetSkillEffect(p1,p2)
    if not self.Force or self.Force < 2 then return PunchSkillEffectOld(self,p1,p2) end
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local damage = SpaceDamage(p2, self.Damage, 5)
	damage.sAnimation = "explopunch1_"..direction
	ffrg_Shove.Shove(p2, GetDirection(p2 - p1), self.Force, {ret = ret, mode = "simple", delay = 0.16, origin = p1})
    ret:AddDelay(0.05)
    ret:AddMelee(p1, damage)
	return ret
end


---------------------
-- Ramming Engines --
---------------------

Brute_Beetle.UpgradeCost = {1,2}
Brute_Beetle.Force = 2
Brute_Beetle.Fly = 0
Brute_Beetle.Explosion = ""
Brute_Beetle.SelfAnimation = "ExploAir1"
Brute_Beetle.ffrg_Modified = true
Brute_Beetle.TipImage = {
    Unit = Point(2,4),
    Enemy = Point(2,2),
    Target = Point(2,2)
}

modApi:setText("Brute_Beetle_Description", "Charge in a line and ram into the target, damaging and shoving the target while damaging self.")

Vek_Beetle.SelfAnimation = ""
Vek_Beetle.Force = 1

function Brute_Beetle:GetTargetArea(point)
    local ret = PointList()
    for i = DIR_START, DIR_END do
        for k = 1, 7 do
            local curr = DIR_VECTORS[i]*k + point
            if Board:IsValid(curr) then
                ret:push_back(curr)
            else
                break
            end
            if Board:IsBlocked(curr,Pawn:GetPathProf()) then
                break
            end
        end
    end

    return ret
end

function Brute_Beetle:GetSkillEffect(p1,p2)
    local ret = SkillEffect()
    local direction = GetDirection(p2 - p1)

    local pathing = PATH_PROJECTILE
    if self.Fly == 0 then pathing = Pawn:GetPathProf() end

    local doDamage = true
    local target = GetProjectileEnd(p1,p2,pathing)
    local distance = p1:Manhattan(target)

    if not Board:IsBlocked(target,pathing) or ( Board:IsBlocked(target,pathing) and not Board:IsBlocked(target,PATH_FLYER) ) then -- dont attack an empty edge square, just run to the edge
        doDamage = false
        target = target + DIR_VECTORS[direction]
    end

    if self.BackSmoke == 1 then
        local smoke = SpaceDamage(p1 - DIR_VECTORS[direction], 0)
        smoke.iSmoke = 1
        ret:AddDamage(smoke)
    end
    local damage
    if not self.Force or self.Force == 1 then
        damage = SpaceDamage(target, self.Damage, direction)
    else
        damage = SpaceDamage(target, self.Damage, 5)
    end
    damage.sAnimation = "ExploAir2"
    damage.sSound = self.ImpactSound

    local selfDamage = SpaceDamage(target - DIR_VECTORS[direction], self.SelfDamage)
    selfDamage.sAnimation = self.SelfAnimation

    if distance == 1 and doDamage then
        if self.Force and self.Force > 0 then
            ffrg_Shove.Shove(p2, GetDirection(p2 - p1), self.Force, {ret = ret, mode = "simple", delay = 0.16, origin = p1})
            ret:AddDelay(0.05)
        end
        ret:AddMelee(p1,damage, NO_DELAY)
        if doDamage then ret:AddDamage(selfDamage) end
    else
        if self.Force and self.Force > 0 then
            if doDamage then
                ffrg_Shove.Shove(target, GetDirection(p2 - p1), self.Force, {ret = ret, mode = "simple", delay = (0.06*(distance-1)), origin = p1})
            end
            ret:AddDelay(0.05)
        end
        ret:AddCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), NO_DELAY)--FULL_DELAY)

        local temp = p1
        while temp ~= target  do
            ret:AddBounce(temp,-2)
            temp = temp + DIR_VECTORS[direction]
            if temp ~= target then
                ret:AddDelay(0.06)
            end
        end

        if doDamage then
            ret:AddDamage(damage)
            ret:AddDamage(selfDamage)
        end

    end

    return ret
end


-----------------------
-- Reverse Thrusters --
-----------------------

Brute_KickBack.UpgradeCost = {2,3}
Brute_KickBack_A.Range = 4
Brute_KickBack_A.SelfAccelerate = false
modApi:setText("Brute_KickBack_Upgrade1", "+2 Range")
modApi:setText("Brute_KickBack_Upgrade2", "Accelerate Self")
modApi:setText("Brute_KickBack_A_UpgradeDescription", "Increases the max range and damage by 1.")
modApi:setText("Brute_KickBack_B_UpgradeDescription", "Accelerates self when used.")
Brute_KickBack.TipImage = {
    Unit = Point(2,2),
    Enemy1 = Point(2,1),
    Queued1 = Point(2,2),
    Target = Point(2,4),
    CustomEnemy = "Firefly2"
}
Brute_KickBack_A.TipImage = {
    Unit = Point(2,1),
    Enemy1 = Point(2,0),
    Queued1 = Point(2,1),
    Target = Point(2,4),
    CustomEnemy = "Firefly2"
}
Brute_KickBack_B = Brute_KickBack:new{
    SelfAccelerate = true,
    TipImage = {
        Unit = Point(2,2),
        Enemy1 = Point(2,1),
        Queued1 = Point(2,2),
        Target = Point(2,4),
        CustomEnemy = "Firefly2"
    }
}
Brute_KickBack_AB = Brute_KickBack:new{
    SelfAccelerate = true,
    Range = 4,
    TipImage = {
        Unit = Point(2,1),
        Enemy1 = Point(2,0),
        Queued1 = Point(2,1),
        Target = Point(2,4),
        CustomEnemy = "Firefly2"
    }
}
function Brute_KickBack:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local move = PointList()
	local curr = p1
	while curr ~= p2 do
		move:push_back(curr)
		curr = curr + DIR_VECTORS[dir]
	end
	move:push_back(curr)
	local distance = p1:Manhattan(p2)
	ret:AddBounce(p1 - DIR_VECTORS[dir],3)
	local damage = SpaceDamage(p1 - DIR_VECTORS[dir], distance)
	damage.iSmoke = self.Smoke
	damage.sSound = self.BombSound
	ret:AddDamage(damage)
	damage = SpaceDamage(p1,1)
	damage.sAnimation = "explopush2_"..(dir+2)%4
	ret:AddDamage(damage)
	ret:AddCharge(move, NO_DELAY)
	local target = p1
	for i = 0, distance do
		ret:AddBounce(target, 3)
		target = target + DIR_VECTORS[dir]
		ret:AddDelay(0.07)
	end
    if self.SelfAccelerate then
        accelerate = ffrg_ActionsPlus.AccelerateDamage(p1)
        accelerate.loc = p2
        ret:AddDamage(accelerate)
    end
	return ret
end
