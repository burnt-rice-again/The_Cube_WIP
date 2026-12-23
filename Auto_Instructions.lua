if data.instructions.get_foundation_at == nil then 
    data.instructions.get_foundation_at = {
        func = function(comp, state, cause, in_coord, out_result, out_no_result)
            local faction = comp.faction
            local coord = GetCoord(comp, state, in_coord)
            if not coord then
                -- check if a unit 
                local ent = GetEntity(comp, state, in_coord)
                if not ent or not ent.is_placed then
                    -- not a valid entity
                    Set(comp, state, out_result)
                    state.counter = out_no_result
                    return
                else
                    coord = ent.placed_location
                end
            end
            if not comp.owner:IsInRangeOf(coord, comp.owner.visibility_range or 1) then 
                -- not in range
                Set(comp, state, out_result)
                state.counter = out_no_result
                return
            end
            

            local result = Map.GetFoundationEntityAt(coord.x, coord.y)
            if result and comp.faction:IsSeen(result) then
                Set(comp, state, out_result, { entity = result })
            else
                Set(comp, state, out_result)
                state.counter = out_no_result
            end
        end,
        args = {
            { 'in', "Coordinate / Entity", "Coordinate or Entity to get Foundation from", 'coord' },
            { 'out', "Foundation" },
            { 'exec', "No Foundation", "No Foundation Found or could not view coordinate" },
        },
        name = "Get Foundation At",
        desc = "Gets the Foundation at a coordinate or underneath an entity",
        category = "Units",
        icon = "Main/skin/Icons/Common/56x56/Power.png",
        explain = [[Returns the Foundation id located at a specific coordinate if visible.
        -Must be within visiblity range
        -For large entities will only look at the tile they are centred on
        
        <bl> Mod: Automation Tools</>]],
    }
end

if data.instructions.get_foundation_at == nil then 
    data.instructions.cancel_request = {
        func = function(comp, state, cause, in_id)

            local item = GetId(comp, state, in_id)
            if item then 
                for key, slot in ipairs(comp.owner.slots) do 
                    if (slot.id == item) then slot:CancelOrders() end 
                end
            end
        end,
        args = {
            { 'in', "Recipe", "Item to cancel orders for" },
        },
        name = "Cancel Request",
        desc = "Cancels any incoming orders for the input item",
        category = "Logic",
        icon = "Main/skin/Icons/Special/Commands/Make Order.png",
        explain = [[Cancels any incoming orders for the input item
        Other crafting components may rerequest items immediatly if they are still trying to produce the item
        I reccomend only using this to cancel requests from the player or a behaviour

        <bl> Mod: Automation Tools</>
    ]],
    }
end


local function GetAdjacentFactionEntityOrSelf(comp, state, ent)
	if not ent then return comp.owner end
	ent = GetEntity(comp, state, ent)
	if not ent then return end
	local faction = comp.faction
	if ent.faction ~= faction or ent.is_construction then return end
	if ent:IsTouching(comp) then return ent end

	if comp.def.key == 'autobase' then
		-- must be in same logistics network
		local grid_owner = faction:GetPowerGridIndexAt(comp)
		local grid_other = faction:GetPowerGridIndexAt(ent)
		return grid_owner and grid_owner == grid_other and ent
	end
end

local function GetSourceNode(state)
	return GetCachedBehaviorAsm(state.revid).code[state.lastcounter]
end
data.instructions.set_logistics_options_remotely = {
	func = function(comp, state, cause, in_unit)
        local entity, to_obj, to_num = GetAdjacentFactionEntityOrSelf(comp, state, in_unit)
            if entity then
            local src_node = GetSourceNode(state)
            local c, c2 = src_node.c or {}, src_node.c2
            for flag, v in pairs(c) do
                if not v then
                    -- handle old version where a removed setting would remain in c as false
                elseif flag == "connected" then
                    entity.disconnected = not c2[flag]
                elseif (flag ~= 'carrier' and flag ~= 'transport_route' and flag ~= 'can_construction') or IsBot(entity) or entity.has_crane then
                    entity["logistics_" .. flag] = (c2[flag] == true)
                end
            end
        end
	end,
	name = "Set Logistics Remotely",
	desc = "Sets logistics settings on a unit",
	category = "Logistics",
	icon = "Main/skin/Icons/Common/56x56/Network.png",
    args = {
            { 'in', "Unit", "Unit (Adjacent) or self on empty" },
    },
	node_ui = function(canvas, inst, program_ui)
		local vl = canvas:Add("<VerticalList y=30 halign=fill margin=6 child_padding=4/>")

		-- Start with a reasonable default and disallow removing the last item
		inst.c, inst.c2 = inst.c or { connected = true }, inst.c2 or { connected = true }
		local c, c2 = inst.c, inst.c2
		local disable_remove, data_logistics_flags = not next(c, next(c)), data.logistics_flags
		local connected_flag = { flag = "connected", label = "Connect to Logistics Network", tooltip = "Connect to Logistics Network" }

		for i=0,#data_logistics_flags do
			local v = data_logistics_flags[i] or connected_flag
			local flag = v.flag
			if flag and c[flag] then
				vl:Add([[<HorizontalList child_padding=6>
						<Button icon=icon_remove width=24 height=24 tooltip="Remove Item" disabled={disable_remove} on_click={remove}/>
						<Text valign=center width=128 clip=true on_click={toggle} text={label}/>
						<Button width=24 height=24 on_click={toggle} icon={chk}/>
					</HorizontalList>]], {
					tooltip = v.tooltip, disable_remove = disable_remove, label = v.label, chk = c2[flag] and "icon_small_confirm" or nil,
					remove = function()
						c[flag], c2[flag] = nil, nil
						program_ui:Refresh()
					end,
					toggle = function(hl)
						c2[flag] = not c2[flag] or nil
						hl[3].icon = c2[flag] and "icon_small_confirm" or nil
						program_ui:Refresh()
					end
				})
			end
		end

		vl:Add('<Button icon=icon_add width=24 height=24 halign=left tooltip="Add Item"/>', { on_click = function(btn)
			UI.MenuPopup("<Box bg=popup_box_bg padding=4 blur=true><VerticalList child_padding=4/></Box>", {
				construct = function(menu)
					menu:TweenFromTo("sy", 0, 1, 100)
					local list, addmargin = menu[1]
					for i=0,#data_logistics_flags do
						local v = data_logistics_flags[i] or connected_flag
						local flag = v.flag
						if c[flag] then -- already in list
						elseif flag then
							list:Add("<Button height=28/>", { text = v.label, tooltip = v.tooltip, margin_top = addmargin and 8 or 0, on_click = function()
								c[flag], c2[flag] = true, true
								program_ui:Refresh()
							end })
							addmargin = i == 0 -- always add space after "Connect"
						elseif #list > 0 then
							addmargin = true
						end
					end
				end,
			}, btn, 'DOWN')
		end, disabled = #vl == 13 })

		return #vl * 28 - 14
	end,
	sample = "2i3flt3g43MHy42CkT121UP6Yj0JlyqH3blvYp12jvHB3Z8O1I3cRcuK13mqwz3cMEYr3cZLWf0g2H8j3cDS2L0RImB10trpdK1nVgZI1MR7684Gjv",
	explain = [[Allows customization of target unit's logistic settings.
Must be <hl>adjacent</> to target another unit.
Leave input empty to target self

Click the <hl>Add Item</> button to add specific settings to modify.
<bl> Mod: Automation Tools</>]],
}


-- add a move group instruction