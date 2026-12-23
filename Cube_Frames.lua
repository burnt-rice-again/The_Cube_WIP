
--- New Crafting Recipes in tech order 

-- Tech Category Inpependace 
-- Bot Frames 
-- lvl 0
data.frames.f_bot_1s_a.production_recipe = CreateProductionRecipe({ metalplate = 4, datakey_robot = 1 }, { c_robotics_factory = 25, c_carrier_factory = 60 })
-- lvl 1
data.frames.f_bot_1s_b.production_recipe = CreateProductionRecipe({ metalplate = 2, datakey_robot = 1, steelblock = 4 }, { c_robotics_factory = 80 })
data.frames.f_bot_1m_a.production_recipe = CreateProductionRecipe({ steelblock = 10, datakey_robot = 1, metalplate = 5 }, { c_robotics_factory = 80 })
data.frames.f_bot_2s.production_recipe = CreateProductionRecipe({ steelblock = 6, datakey_robot = 2, crystal_powder = 2 }, { c_robotics_factory = 80 })
data.frames.f_transport_bot.production_recipe = CreateProductionRecipe({ crystal_powder = 1, wire = 6, metalplate = 8 }, { c_robotics_factory = 80 })
data.frames.f_bot_1m_b.production_recipe = CreateProductionRecipe({ crystal_powder = 2, wire = 12, steelblock = 16 }, { c_robotics_factory = 80 })
-- lvl2 
data.frames.f_bot_1s_as.production_recipe = CreateProductionRecipe({ reinforced_plate = 9, ic_soul_happy = 1, datakey_robot = 4 }, { c_robotics_factory = 80 })
data.frames.f_bot_1s_as.movement_speed = 6
data.frames.f_bot_1s_as.component_boost = 40
data.frames.f_bot_1m1s.production_recipe = CreateProductionRecipe({ ic_soul_happy = 1, wire = 16, reinforced_plate = 16 }, { c_robotics_factory = 80 })
data.frames.f_bot_1l_a.production_recipe = CreateProductionRecipe({ ic_soul_happy = 1, phase_leaf = 4, reinforced_plate = 16 }, { c_robotics_factory = 80 })
data.frames.f_bot_1m_c.movement_speed = 6
data.frames.f_bot_1m_c.production_recipe = CreateProductionRecipe({ ic_soul_happy = 1, ic_time_crystal = 4, reinforced_plate = 9 }, { c_robotics_factory = 80 })
data.frames.f_bot_1s_adw.production_recipe = CreateProductionRecipe({ ic_soul_happy = 1, ic_time_crystal = 4, reinforced_plate = 9, }, { c_robotics_factory = 80 })
data.frames.f_bot_2m_as.production_recipe = CreateProductionRecipe({ ic_soul_happy = 2, engine = 4, reinforced_plate = 16, fused_electrodes = 32 }, { c_robotics_factory = 80 })
-- Building Frames 
-- lvl 0d
data.frames.f_building1x1d.construction_recipe = CreateConstructionRecipe({ metalplate = 4, crystal = 1 }, 20)
data.frames.f_building1x1f.construction_recipe = CreateConstructionRecipe({ metalplate = 8, crystal = 8 }, 20)
data.frames.f_building2x1g.construction_recipe = CreateConstructionRecipe({ metalplate = 6, crystal = 4 }, 20)
data.frames.f_building2x1f.construction_recipe = CreateConstructionRecipe({ metalplate = 8, crystal = 4, datakey_robot = 1 }, 20)
-- lvl 1 
data.frames.f_building1x1c.construction_recipe = CreateConstructionRecipe({ metalplate = 8,  crystal = 4 }, 20)
data.frames.f_building1x1a.construction_recipe = CreateConstructionRecipe({ metalplate = 8,  crystal = 4  }, 20)
data.frames.f_building2x1a.construction_recipe = CreateConstructionRecipe({ metalplate = 4, steelblock = 8, datakey_robot = 2 }, 30)
data.frames.f_building2x2f.construction_recipe = CreateConstructionRecipe({ metalplate = 4, steelblock = 12, datakey_robot = 4 }, 30)
data.frames.f_building1x1b.construction_recipe = CreateConstructionRecipe({ steelblock = 9, concreteslab = 12, datakey_robot = 1 }, 20)
data.frames.f_building2x1e.construction_recipe = CreateConstructionRecipe({ steelblock = 16, concreteslab = 25, datakey_robot = 4 }, 20)
data.frames.f_building2x1e.component_boost = 0
data.frames.f_wall.construction_recipe = CreateConstructionRecipe({ metalplate = 1, concreteslab = 4 }, 20)
data.frames.f_gate.construction_recipe = CreateConstructionRecipe({ metalplate = 2, concreteslab = 4, crystal = 2 }, 20)
data.frames.f_building2x1b.construction_recipe = CreateConstructionRecipe({ concreteslab = 30, steelblock = 12, wire = 9, datakey_robot = 4 }, 40)
data.frames.f_building1x1g.construction_recipe = CreateConstructionRecipe({ concreteslab = 16, metalplate = 16, steelblock = 9 }, 40)
-- f_building1x1h
-- lvl2 
data.frames.f_building1x1e.construction_recipe = CreateConstructionRecipe({ concreteslab = 32, reinforced_plate = 9, datakey_robot = 2 }, 40)
data.frames.f_building2x1c.construction_recipe = CreateConstructionRecipe({ concreteslab = 16, reinforced_plate = 6, ic_soul_happy = 4, ic_time_crystal = 1 }, 40)
data.frames.f_building2x1c.component_boost = 50
data.frames.f_building2x1c.components = {}
data.frames.f_building2x1d.construction_recipe = CreateConstructionRecipe({ concreteslab = 16, reinforced_plate = 6, ic_soul_happy = 2 }, 40)
data.frames.f_building2x1d.component_boost = 50
data.frames.f_wall_bli.construction_recipe = CreateConstructionRecipe({ reinforced_plate = 1, concreteslab = 4, wire = 2}, 20)
data.frames.f_wall_bli.race = "robot"
data.frames.f_wall_bli.name = "Reinforced Wall"
data.frames.f_building2x2b.construction_recipe = CreateConstructionRecipe({ concreteslab = 30, wire = 8, steelblock = 16, datakey_robot = 5 }, 40)
data.frames.f_building2x2b.component_boost = 0
data.frames.f_building3x2b.component_boost = 30
data.frames.f_building3x2b.construction_recipe = CreateConstructionRecipe({ concreteslab = 40, reinforced_plate = 20, ic_soul_happy = 4 }, 40)
data.frames.f_building3x2b.components = {}
data.frames.f_building2x2a.construction_recipe = CreateConstructionRecipe({ concreteslab = 30, reinforced_plate = 12, datakey_robot = 5 }, 40)
data.frames.f_building2x2a.component_boost = 0
data.frames.f_building2x2c.construction_recipe = CreateConstructionRecipe({ concreteslab = 30, reinforced_plate = 12, ic_time_crystal = 2 }, 40)
data.frames.f_building2x2c.component_boost = 50
data.frames.f_building2x2d.construction_recipe = CreateConstructionRecipe({ concreteslab = 30, reinforced_plate = 12, ic_time_crystal = 2 }, 40)
data.frames.f_building2x2d.component_boost = 50
data.frames.f_building2x2e.construction_recipe = CreateConstructionRecipe({ concreteslab = 30, reinforced_plate = 16, ic_time_crystal = 5, fused_electrodes = 9 }, 40)
data.frames.f_building2x2e.component_boost = 50
data.frames.f_building3x2a.construction_recipe = CreateConstructionRecipe({ concreteslab = 40, reinforced_plate = 25, ic_time_crystal = 5, fused_electrodes = 16 }, 40)
data.frames.f_building3x2a.component_boost = 50
data.frames.f_building3x2a.components = nil

-- flying frames
data.frames.f_flyer_bot.production_recipe = CreateProductionRecipe({ crystal_powder = 1, datakey_robot = 2, metalplate = 4 }, { c_robotics_factory = 50, c_landing_pad = 50 })
data.frames.f_flyer_bot.race = "robot"
data.frames.f_flyer_m.production_recipe = CreateProductionRecipe({ ldframe = 2, ic_soul_happy = 4, reinforced_plate = 6 }, { c_robotics_factory = 80, c_landing_pad = 80  })
data.frames.f_drone_transfer_a.production_recipe = CreateProductionRecipe({ ldframe = 1, ic_soul_happy = 1, metalplate = 2 }, { c_robotics_factory = 80, c_landing_pad = 80, c_drone_comp = 40, c_drone_port = 40, c_drone_launcher = 40})
data.frames.f_drone_transfer_a2.production_recipe = CreateProductionRecipe({ ldframe = 1, ic_soul_happy = 1, reinforced_plate = 2, engine = 1 }, { c_robotics_factory = 80, c_landing_pad = 80, c_drone_comp = 40, c_drone_port = 40, c_drone_launcher = 40 })
data.frames.f_drone_miner_a.production_recipe = CreateProductionRecipe({ ldframe = 1, ic_soul_happy = 2, metalplate = 6, c_miner = 1  }, { c_robotics_factory = 80, c_landing_pad = 80, c_drone_comp = 40, c_drone_port = 40, c_drone_launcher = 40 })
data.frames.f_drone_adv_miner.production_recipe = CreateProductionRecipe({ ldframe = 1, ic_soul_happy = 4, reinforced_plate = 6, c_adv_miner = 1 }, { c_robotics_factory = 80, c_landing_pad = 80, c_drone_comp = 40, c_drone_port = 40, c_drone_launcher = 40 })
data.frames.f_drone_defense_a.production_recipe = CreateProductionRecipe({ ldframe = 1, ic_soul_happy = 2, reinforced_plate = 6, c_adv_portable_turret = 1 }, { c_robotics_factory = 80, c_landing_pad = 80, c_drone_comp = 40, c_drone_port = 40, c_drone_launcher = 40 })
-- special frames 
data.frames.f_beacon_l.construction_recipe = CreateConstructionRecipe({ beacon_frame = 5, ic_soul_happy = 1, phase_leaf = 2},25)

-- foundations 
data.frames.f_human_foundation_basic.construction_recipe = CreateConstructionRecipe({ concreteslab = 1},25)
data.frames.f_human_foundation_basic.name = "Contrete Foundation"
data.frames.f_human_foundation_basic.index = 40
data.frames.f_human_foundation_basic.cost_modifier = 0.75
data.frames.f_human_foundation1.construction_recipe = CreateConstructionRecipe({ concreteslab = 3, wire = 1},25)
data.frames.f_human_foundation_adv.construction_recipe = CreateConstructionRecipe({ concreteslab = 3},25)
data.frames.f_foundation_adv.construction_recipe = CreateConstructionRecipe({ crystal_powder = 1, reinforced_plate = 1},25)
data.frames.f_human_foundation9.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, reinforced_plate = 2, ic_time_crystal = 1},25)
data.frames.f_human_foundation8.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, reinforced_plate = 1, fused_electrodes = 1},25)
data.frames.f_human_foundation_basic.race = "robot"
data.frames.f_human_foundation1.race = "robot"
data.frames.f_human_foundation_adv.race = "robot"
data.frames.f_human_foundation2.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, wire = 1},25)
data.frames.f_human_foundation3.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, wire = 1},25)
data.frames.f_human_foundation4.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, wire = 1},25)
data.frames.f_human_foundation5.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, wire = 1},25)
data.frames.f_human_foundation6.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, wire = 1},25)
data.frames.f_human_foundation7.construction_recipe = CreateConstructionRecipe({ concreteslab = 5, wire = 1},25)


-- remove blight charger from some bots 
data.frames.f_flyer_bot.components = {{ "c_higrade_capacitor", "hidden" }}
data.frames.f_flyer_m.components = {{ "c_higrade_capacitor", "hidden" }}

data.frames.f_phase_plant.construction_recipe = CreateConstructionRecipe({ phase_leaf = 20, wire = 10, datakey_robot = 2},25)

local function on_destroy_drop(self, entity, damager)
	-- don't do anything unless killed or if this entity belongs to a player controlled faction
	if not damager or entity.faction.is_player_controlled then return end

	Map.DropItemAt(entity.location, "bug_carapace",1, "f_dropped_resource", "vc_souls")
end

-- reassign bugs drops
data.frames.f_trilobyte1.resource_drop = {"bug_carapace", "vc_souls"}
data.frames.f_tetrapuss1.resource_drop = {"bug_carapace", "vc_souls"}
data.frames.f_tripodonte1.resource_drop = {"bug_carapace", "vc_souls"}
data.frames.f_bug_hole.on_destroy = nil
data.frames.f_bug_hive.on_destroy = nil

data.frames.f_human_warehouse.desc = "Not for safe storage of humans\nSee Workplace incident #110100100"

-------------------------------------------
------------- Custom Frames -----------------

Frame:RegisterFrame("fc_pipe", {
	name = "Plasma Relay Tower",
	desc = "Channels Electroplamsa to other towers and coils",
	race = "robot",
    visibility_range = 10,
	health_points = 200,
	power = -1,
	start_disconnected = true,
	construction_recipe = CreateConstructionRecipe({steelblock = 6, concreteslab = 4, crystal_powder = 1},1),
	texture = "The_Cube_WIP/textures/PowerPylon.png",
	trigger_channels = "building",
	visual = "vc_tower1",--'v_blight_stabilizer',
    components = {
        { "cc_pipe_crane", "hidden" },
	},
	size = "Other",
	no_foundations = true,
})

Frame:RegisterFrame("f_resourcenode_concrete",  {
		type = "Resource", index = 1, name = "Ruins",
		texture = "Main/textures/icons/values/resource.png",
		harvest_id = 'concreteslab',
		minimap_color = { 0.3, 0.3, 0.3 },
})

-- Anti Cube 
local fc_cube_sphere = Frame:RegisterFrame("fc_cube_sphere",{
	name = "Anti-Cube",
	desc = "<hl>An Uncaptured Anti-Cube</>\n\nWill Multiply On Interaction with regular Matter\n\nWhen Attacked duplicates will spawn at attackers position (range 4)\n<bl>Empty Cube Pedestals in range will capture the Anti-Cube</>\n\n<rl>DANGER: Highly Volatile When Around The Cube</>",
	visual = "vc_cube_sphere_frame",
	texture = data.items.ic_cube_sphere.texture,
	range = 4,
	size = "Other",
	no_foundations = true,
	--construction_recipe = CreateConstructionRecipe({ic_cube_sphere = 1},5)
})
-- on remove covers on_destroy as well + relocation
function fc_cube_sphere:on_remove(frame)
	if frame.health > 0 then 
		Place_Anti_Cube(frame,true)
	end
end 
function fc_cube_sphere:on_destroy(frame, destroyer)
	if destroyer then Place_Anti_Cube(destroyer,true) end 
end 

-- Boost Tower
--data.visuals.v_beacon_l.mesh_sockets = { ["fx"] = {0,0,100} }
local fc_boost_tower = Frame:RegisterFrame("fc_boost_tower",{
	name = "Chrono Field Module",
	desc = [[Dilates Time around the target unit
	Consumes <img width="50" height="50" id="ic_soul_plasma"/><img width="50" height="50" id="ic_time_crystal"/> ]],
	texture = "The_Cube_WIP/textures/chrono_tower_2.png",
	visual = "vc_chrono_tower",
	components = {
		{"cc_boost_tower","hidden"},
		{'cc_pipe_output_h', "hidden"}
	},
	construction_recipe = CreateConstructionRecipe({reinforced_plate = 16, ic_soul_angry = 1, wire = 4, concreteslab = 9},50),
	trigger_channels = "building",
	size = "Other",
	no_integrated_behavior = false,
	race = "robot",
	visibility_range = 20,
})
-------------------------------------------
------------- Explorables -----------------

data.frames.f_explorable:RegisterFrame("fc_volcano", {
	name = "Volcano",
	desc = "A door to the heart of the world",
	race = "alien",
	minimap_color = data.values.v_color_crimson.color,
	visibility_range = 10,
	health_points = 60000,
	--power = -5, -- -20a
	--construction_recipe = CreateConstructionRecipe({ concreteslab = 20, steelblock = 20 }, 120),
	texture = "The_Cube_WIP/textures/Volcano.png",
	trigger_channels = "building",
	visual = "blight_set_03",
	slots = {cube = 1},
	is_explorable = true,
	size = "Other",
})
data.frames.f_explorable:RegisterFrame("fc_wire_weed", {
	name = "Wire Weed Plant",
	desc = "A Fast Growing weed that flowers with conductive fibres",
	race = "alien",
	minimap_color = data.values.v_color_green.color,
	visibility_range = 1,
	is_flower = true,
	health_points = 500,
	--power = -5, -- -20a
	slots = {storage = 4, cube = 1 },
	--construction_recipe = CreateConstructionRecipe({ concreteslab = 20, steelblock = 20 }, 120),
	texture = data.values.v_is_flower.texture,
	visual = "vc_sea_grass",
    components = {
		--{ "cc_explorable_fix", 'hidden' },
		--{"c_explorable_netwalk", 'hidden'}
	},
	is_explorable = true,
	on_destroy = function(self, entity, damager)
		if not damager then return end
		Map.DropItemAt(entity.location, "cc_planter_wire", 1,{
			yield = 1, 
			growth_time = 300 + math.random(-100,100)
		}, "f_dropped_resource")
	end,
	drop_on_deconstruct = function(x, y)
		Map.DropItemAt(x,y, "cc_planter_wire", 1,{
			yield = 1, 
			growth_time = 300 + math.random(-100,100)
		}, "f_dropped_resource")
	end,
})


-- Endgame Building
Frame:RegisterFrame("fc_gyro",{
	name = "The Anti Entropy Loom",
	desc = "Just Imagine it spinning\nIt would look so cool",
	health_points = 5,
	race = "robot",
	construction_recipe = CreateConstructionRecipe({ic_time_crystal = 10, concreteslab = 30, steelblock = 40, phase_leaf = 64, fused_electrodes = 32, ldframe = 9},1),
	texture = "The_Cube_WIP/textures/gyro_icon_2.png",
	trigger_channels = "building",
	visual = 'vc_static_gyro',--"v_blight_stabilizer",
	size = "Large",
	no_foundations = true,
	is_explorable = true,
	slots = {storage = 14, garage = 1 },
	components = {
		{ "cc_gyro_fabricator", 'hidden' },
		--{"c_explorable_netwalk", 'hidden'}
	},
})
----------------------------
----- Testing Frames -------

Frame:RegisterFrame("fc_testing_observer",{
	visual = "v_beacon_l",
	name = "obeserving tower",
	visibility_range = 150,
})

----- Plants 
---
data.frames.f_phase_plant.on_destroy = function(self, entity, damager)
	--phase plants drop a leaf even without a damager due to self-destruction by on_trigger of c_phase_plant
	if entity.faction.is_player_controlled then return end
	Map.DropItemAt(entity.location, "phase_leaf", math.random(3), "f_dropped_resource")
	if (math.random() > 0) then 
		Map.DropItemAt(entity.location, "cc_planter_phase_leaf",1,{
			growth_time = 1000 + math.random(-300,300),
			yield = 1
		}, "f_dropped_resource")
	end
end
data.frames.f_damage_plant.on_destroy = function(self, entity, damager)
	--phase plants drop a leaf even without a damager due to self-destruction by on_trigger of c_phase_plant
	if entity.faction.is_player_controlled then return end
	Map.DropItemAt(entity.location, "phase_leaf", math.random(3), "f_dropped_resource")
	if (math.random() > 0) then 
		Map.DropItemAt(entity.location, "cc_planter_phase_leaf",1,{
			growth_time = 1000 + math.random(-300,300),
			yield = 1
		}, "f_dropped_resource")
	end
end


data.frames.f_dropped_item.on_destroy = function(self, entity, damager_entity)
	
	if not damager_entity then return end 
	local faction = damager_entity.faction
	for key,val in pairs(entity.slots) do 

		if val.id and val.id:find('ic_cube') ~= nil and val.id ~= "ic_cube_ghost" then 
		
			if val.id == "ic_cube_sphere" then 
				Place_Anti_Cube(damager_entity, true, false)
			else 
				Map.Defer(function() 
					Map.DropItemAt(damager_entity,"ic_cube_red",1)
				end)
			end
			if faction and not faction:IsUnlocked("ic_cube_ghost") then 
				faction:Unlock("ic_cube_ghost")
				faction:Unlock("xc_cube_hidden")
				faction:Unlock("xc_pop_hidden_2")
				Map.DropItemAt(damager_entity,"ic_cube_ghost",1)
			end
		end
	end
end

data.frames.f_dropped_item.on_placed = function(self, entity)
	Map.Defer(function()
		for key,val in pairs(entity.slots) do
			if val.id == "ic_soul_plasma" then 
				val:Clear(true)
			end
		end
	end)
end
-- data.frames.f_dropped_item.can_interact = function(entity, interactor)
-- 	for i,v in ipairs(entity.slots) do
-- 		if v.id == "ic_soul_plasma" then 
-- 				v:Clear(true)
-- 		elseif v.unreserved_stack > 0 and (interactor:HaveFreeSpace(v.id) or interactor:GetFreeSocket(v.id)) then
-- 			return true
-- 		end
-- 	end
-- end
-- data.frames.f_dropped_item.on_interact = function(entity, interactor, retry, only_id, only_amount)
-- 	local items_remain = 0
-- 	for i,v in ipairs(entity.slots) do
-- 		if v.id == "ic_soul_plasma" then 
-- 				v:Clear(true)
-- 		else
-- 			local stack, got = v.stack, 0
-- 			if stack > 0 and (not only_id or v.id == only_id) and (not only_amount or only_amount > 0) then
-- 				got = interactor:TransferFrom(entity, v.id, (only_amount and math.min(stack, only_amount) or stack), true, true)
-- 				if only_amount then only_amount = only_amount - got end
-- 			end
-- 			items_remain = items_remain + stack - got
-- 		end
-- 	end
-- 	if items_remain == 0 then
-- 		entity:Destroy()
-- 	end
-- end