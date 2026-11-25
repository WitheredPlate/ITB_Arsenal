local Tutorials

if modApi:isProfilePath() then
	sdlext.config(
		modApi:getCurrentProfilePath().."modcontent.lua",
		function(obj)
			obj.ffrg_Tutorials = obj.ffrg_Tutorials or {}
			obj.ffrg_Tutorials.Accelerate = obj.ffrg_Tutorials.Accelerate or false
			obj.ffrg_Tutorials.Overclock = obj.ffrg_Tutorials.Overclock or false
			Tutorials = obj.ffrg_Tutorials
		end
	)
end

local function writeData(id, obj)
	sdlext.config(
		modApi:getCurrentProfilePath().."modcontent.lua",
		function(readObj)
			readObj.ffrg_Tutorials[id] = obj
			Tutorials = readObj.ffrg_Tutorials
		end
	)
end

local function ffrg_onPawnIsAccelerated(mission, pawn, isAccelerate)
	if isAccelerate and Tutorials and not Tutorials.Accelerate and mission ~= Mission_Test and not Board:IsTipImage() and pawn then
        local id = pawn:GetId()
		modApi:conditionalHook(
			function()
				return not Board:IsBusy()
			end,
			function()
				if Board:GetPawn(id) then
					Game:AddTip("ffrg_Tutorial_Accelerate",Board:GetPawn(id):GetSpace())
				else
					writeData("Accelerate", false)
				end
			end
		)
		writeData("Accelerate", true)
	end
end
local function ffrg_onPawnIsOverclocked(mission, pawn, isOverclock)
	if isOverclock and Tutorials and not Tutorials.Overclock and mission ~= Mission_Test and not Board:IsTipImage() and pawn then
        local id = pawn:GetId()
		modApi:conditionalHook(
			function()
				return not Board:IsBusy()
			end,
			function()
				if Board:GetPawn(id) then
					Game:AddTip("ffrg_Tutorial_Overclock",Board:GetPawn(id):GetSpace())
				else
					writeData("Overclock", false)
				end
			end
		)
		writeData("Overclock", true)
	end
end

if Tutorials and not Tutorials.Accelerate then
    ffrg_ActionsPlus.events.onPawnIsAccelerated:subscribe(ffrg_onPawnIsAccelerated)
end
if Tutorials and not Tutorials.Overclock then
    ffrg_ActionsPlus.events.onPawnIsOverclocked:subscribe(ffrg_onPawnIsOverclocked)
end

modApi:setText("ffrg_Tutorial_Accelerate_Title", "Acceleration")
modApi:setText("ffrg_Tutorial_Accelerate_Text", "This unit is Accelerated. It may move again after moving or acting normally, but doing so will consume the Acceleration.\nYou can only undo one Move, so moving twice in a row locks the first in.")
modApi:setText("ffrg_Tutorial_Overclock_Title", "Overclocking")
modApi:setText("ffrg_Tutorial_Overclock_Text", "This unit is Overclocked. It may act again after acting normally, but doing so will consume the Overclocking.")
