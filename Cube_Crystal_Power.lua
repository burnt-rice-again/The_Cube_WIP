
-- power calculations 
-- manifest is -1000 / tick 
--- cube log takes 25 ticks to craft 
--- 25 000 power needed per craft 
--- -- base 500 p/t from cube 
---  
--- Crystal power should be able to handle 1 craft 
--- so 500p/t for 25 s
--- 10000 

--- Red Power 
--- Should be able to take 50 crafts?
--- 500000




-------------------------------------------------------
----- Crystal Power with Cube -----------------------------------

local cc_crystal_power = Comp:RegisterComponent("cc_crystal_power", {
	name = "Crystal Power", --"Crystal Power Extractor",
	texture = "Main/textures/icons/components/component_crystalpower_01_s.png",
	desc = [[Produces a small amount of power with the cube and crystals
		<img width="50" height="50" image="The_Cube_WIP/textures/cube_blue.png"/><img width="50" height="50" image="Main/textures/icons/items/rawcrystal.png"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" image="The_Cube_WIP/textures/cube_blue.png"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
Will Produce constant power for a set duration once the inputs are supplied.
Will Request inputs when battery % below input register (must have battery)
Power output is affected by component effciency boosts.]],
	attachment_size = "Small",
	visual = "v_crystalpower_01_s",
	race = "robot",
	production_recipe = CreateProductionRecipe({ metalplate = 5, crystal = 10 }, { c_assembler = 20 }),
	activation = "OnPowerStoredEmpty|OnComponentRegisterChange",
	--get_ui = battery_get_ui,
	adjust_light_color = true,
	consume_list = {ic_cube_blue = 1, crystal = 1},
	--output_list = {bug_carapace = 1},
	cube_out = "ic_cube_blue",
	consume_item = "crystal", -- only shows up in tooltip
	charge_time = 720*5,--matches def tooltip
	drain_rate = 25,--matches def tooltip
	power = 0,
	rgb = {0,1,1},
	-- battery
	adjust_extra_power = true,
    registers = {{filter = "number", ui_icon = "icon_small_battery" , tip = "Battery Percentage to Request Recharge [ 0 - 100 ]"},
	{ read_only = true, tip = "Power Production" },
	{ read_only = true, tip = "Missing Fuel" }}
}) 
function cc_crystal_power:on_update(comp, cause)
	-- on_update is also called when work has finished, only refill stored power when actually on low power
	if comp.is_working then
		--print(1 - comp.ticker / comp.ticker_target)
		comp.light_color = {self.rgb[1],self.rgb[2],self.rgb[3], (1 - comp.ticker / comp.ticker_target) * 3}
		return comp:SetStateContinueWork()
	end
	comp.light_color = {self.rgb[1],self.rgb[2],self.rgb[3], 0}
    local target = comp:GetRegisterNum(1)
	--print((target or 1) >= comp.owner.battery_percent or 0 , target, comp.owner.battery_percent)
    if (target or 1) >= (comp.owner.battery_percent or 0)  then
        -- Perform Recharge
        local can_make, missing, no_space = comp:PrepareProduceProcess(self.consume_list,self.output_list)
        if not can_make then
			-- wait for materials 
            comp:SetStateSleep(50)
			comp.extra_power = 0
			comp:SetRegisterNum(2,0)
			comp:SetRegister(3,missing)
            comp:FlagRegisterError(3)
			--comp:StopEffects()
            return
        end
		-- recharge now
        comp:FulfillProcess()
		if self.cube_out ~= 0 then
        	AddCubeThroughFixed(comp.owner,self.cube_out)
		end
		comp.extra_power = math.floor(self.drain_rate * (comp.effective_boost/100))
		comp:SetRegister(2, { id = "v_power_production", num = comp.extra_power  * TICKS_PER_SECOND })
		comp:SetRegister(3,nil)
		comp.light_color = {self.rgb[1],self.rgb[2],self.rgb[3], 3}
        comp:SetStateStartWork(self.charge_time,5)
		-- check batteries are on frame // maybe just give it a small battery?
		if comp.owner.battery_total == 0 then 
			comp:FlagRegisterError(1)
		end
		--comp:PlayWorkEffect('fx_power_core')
	else
		-- go to sleep until it needs to charge
        comp:CancelProcess()
		comp:SetRegisterNum(2,0)
		comp:SetRegister(3,nil)
		-- check every 10 seconds if power is below target 
        comp:SetStateSleep(100)
		comp.extra_power = 0

		if comp.owner.battery_total == 0 then 
			comp:FlagRegisterError(1)
		end 
		--comp:StopEffects()
    end
end
function cc_crystal_power:on_add(comp)
    if comp:RegisterIsEmpty(1) == true then 
		comp:SetRegisterNum(1,50) 
		comp:SetRegisterId(2, "v_power_production")
	end
end
function cc_crystal_power:get_reg_error(comp)
	local extra = " "
	if comp.owner.battery_total == 0 then 
		extra = "\nBuilding has no battery storage\nTherefore will not stop producing"
	end
	 
	local missing_id = comp:GetRegisterId(3)
	if missing_id == nil then
		return "Awaiting Refresh (max 20 seconds)" .. extra
	elseif comp.owner:HaveFreeSpace(missing_id) then
		return "No space for fuel" .. extra
	else
		return "Missing Inputs to produce power" .. extra
	end
end
cc_crystal_power:RegisterComponent("cc_crystal_power_red",{
	name = "Fury Cube Power Engine", --"Crystal Power Extractor",
	texture = "Main/textures/icons/components/component_blightcrystalpower_01_m.png",
	desc = [[Requires extreme heat to vaporize crystal powders
<img width="50" height="50" id="ic_cube_red"/><img width="50" height="50" id="crystal_powder"/>x4<img width="50" height="50" id="ic_soul_plasma"/>x8
<img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_empty"/><img width="50" height="50" id="ic_soul_angry"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
Is a more effcient way to produce Soul Pearls.
Will Produce constant power for a set duration once the inputs are supplied.
Will Request inputs when battery % below input register (must have battery)
Power output is affected by component effciency boosts.]],
	visual = 'v_blightcrystalpower_01_m',
	production_recipe = CreateProductionRecipe({reinforced_plate = 20, concreteslab = 20, wire = 6 },{c_assembler = 60}),
	rgb = {1, 0.3, 0},
	consume_list = {crystal_powder = 1,ic_soul_plasma = 1, ic_cube_red = 1},
	output_list = {ic_soul_angry = 1},
	cube_out = "ic_cube_empty",
	drain_rate = 2500,
})
cc_crystal_power:RegisterComponent("cc_power_souls",{
	name = "Soul Consumption", --"Crystal Power Extractor",
	texture = 'Main/textures/icons/components/Component_PowerCell_01_S.png',
	desc = [[<bl>By the Power of Frienship!</> 
	<img width="50" height="50" id="ic_soul_plasma"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
	Requires drastically less Cube time compared to crystal power]],
	visual = "v_power_cell_01_s",
	production_recipe = CreateProductionRecipe({wire = 4, crystal_powder = 8, steelblock = 4},{c_assembler = 60}, 1),
	drain_rate = 125,
	consume_item = "ic_soul_plasma",
	rgb = {0.9, 0, 1},
	consume_list = {ic_soul_plasma = 1},
	cube_out = 0,
})
cc_crystal_power:RegisterComponent("cc_power_phase",{
	name = "Time Generator", --"Crystal Power Extractor",
	texture = 'Main/textures/icons/components/Component_PowerCell_01_S.png',
	desc = [[Consumes Chrono Crystals for energy 
	<img width="50" height="50" id="ic_time_crystal"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
	Less effcient but very portable]],
	visual = "v_power_cell_01_s",
	drain_rate = 320,
	consume_item = "ic_time_crystal",
	rgb = {0, 1, 1},
	consume_list = {ic_time_crystal = 1},
	cube_out = 0,
	production_recipe = CreateProductionRecipe({ldframe = 1, crystal_powder = 8, steelblock = 4},{c_assembler = 60}, 1)
})
cc_crystal_power:RegisterComponent("cc_crystal_power_ultimate",{
	name = "Ultimate Cube Power", --"Crystal Power Extractor",
	texture = "Main/textures/icons/human/Human_Building_2x2_PowerStation.png",
	desc = [[UNLIMITED POWER! *Product May contain some limits
<img width="50" height="50" id="ic_cube_red"/><img width="50" height="50" id="fused_electrodes"/><img width="50" height="50" id="ic_time_crystal"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" id="ic_cube_empty"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
Will Produce constant power for a set duration once the inputs are supplied.
Will Request inputs when battery % below input register (must have battery)
Power output is affected by component effciency boosts.]],
	visual = 'v_human_powerplant',
	production_recipe = CreateProductionRecipe({reinforced_plate = 20, concreteslab = 20, fused_electrodes = 6, ic_soul_angry = 4 },{c_assembler = 60}),
	rgb = {1, 0.3, 0},
	consume_list = {fused_electrodes = 5,ic_time_crystal = 1, ic_cube_red = 1},
	--output_list = {ic_soul_angry = 1},
	cube_out = "ic_cube_empty",
	consume_item = "fused_electrodes",
	drain_rate = 25000/2,
	attachment_size = "Large",
})

-----------------------------------------------------------------------------
-- these ones dont need the cube so are just a copy of crystal power base game
-- data.components.c_crystal_power:RegisterComponent("cc_power_souls",{
	-- 	name = "Soul Consumption", --"Crystal Power Extractor",
	-- 	texture = 'Main/textures/icons/components/Component_PowerCell_01_S.png',
	-- 	desc = [[<bl>By the Power of Frienship!</> 
	-- <img width="50" height="50" id="ic_soul_plasma"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
	-- Requires drastically less Cube time compared to crystal power]],
	-- 	visual = "v_power_cell_01_s",
	-- 	power_storage = 25000,
	-- 	drain_rate = 250,
	-- 	consume_item = "ic_soul_plasma",
	-- 	wait_ticks = 100,
	-- 	production_recipe = CreateProductionRecipe({wire = 4, crystal_powder = 8, steelblock = 4},{c_assembler = 60}, 1)
	-- })
-- data.components.c_crystal_power:RegisterComponent("cc_power_phase",{
-- 	name = "Phase Fuel Generator", --"Crystal Power Extractor",
-- 	texture = 'Main/textures/icons/components/Component_PowerCell_01_S.png',
-- 	desc = [[Consumes Chrono Crystals for energy 
-- <img width="50" height="50" id="ic_time_crystal"/><img width="32" height="32" image="Main/skin/Icons/Common/32x32/Arrow.png"/><img width="50" height="50" image="Main/textures/icons/values/power.png"/>
-- Less effcient but very portable]],
-- 	visual = "v_power_cell_01_s",
-- 	power_storage = 50000,
-- 	drain_rate = 1000,
-- 	consume_item = "ic_time_crystal",
-- 	wait_ticks = 20,
-- 	production_recipe = CreateProductionRecipe({wire = 4, crystal_powder = 8, steelblock = 4},{c_assembler = 60}, 1)
-- })