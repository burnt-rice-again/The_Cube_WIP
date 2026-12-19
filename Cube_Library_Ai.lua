-- Ai was used to write this file 
-- the library code is so obfuscated only the ai understood it at all. 
local function warn_local(bool, string)
    if bool == nil or bool == false then 
        warn(string)
    end
end

local function Cube_IsEmptyLibraryItem(item)
	if item == nil or (type(item) == "table" and not next(item)) then return true end
	warn_local(type(item) == "table" and (item.type == 'B' or item.type == 'C'),
		"A blueprint or behavior library item is required")
	if item.type == 'C' then return item[1] == nil end
	warn_local(not item.multi or type(item.multi) == "table", "Invalid multi-blueprint")
	return not item.frame and (not item.multi or not next(item.multi))
end



local function Cube_PrepareLibraryItems(source_library, items)
	local visited = {}
	local check_item
	local function check_dependency(id, expected_type)
		local dependency = source_library[id]
		if dependency == nil or (type(dependency) == "table" and not next(dependency)) then
			-- print("[Cube_Library] Skipping empty dependency", id)
			return false
		end
		warn_local(type(dependency) == "table" and dependency.type == expected_type,
			"Invalid " .. expected_type .. " dependency: " .. tostring(id) .. tostring(dependency))
		if Cube_IsEmptyLibraryItem(dependency) then
			-- print("[Cube_Library] Skipping empty dependency", id)
			return false
		end
		check_item(dependency)
		return true
	end
	local function check_components(components)
		for _, component in ipairs(components or {}) do
			local payload = component[3]
			local def = payload and data.components[component[1]]
			local base_id = def and def.base_id
			if base_id == 'c_behavior' and not check_dependency(payload, 'C') then component[3] = nil
			elseif base_id == 'c_fabricator' and not check_dependency(payload, 'B') then component[3] = nil end
		end
	end
	check_item = function(current)
		if visited[current] then return end
		visited[current] = true
		if current.type == 'B' then
			if current.components then
				check_components(current.components)
			elseif current.multi then
				for _, part in ipairs(current.multi) do check_components(part.components) end
			end
		else
			for _, instruction in ipairs(current) do
				if instruction.sub and instruction.sub ~= 0 then
					if not check_dependency(instruction.sub, 'C') then instruction.sub = nil end
				elseif instruction.bp then
					if not check_dependency(instruction.bp, 'B') then instruction.bp = nil end
				end
			end
		end
	end
	for _, item in ipairs(items) do check_item(item) end
end

local function Cube_SyncLibraryIdCount(library)
	local save = Map.GetSave("")
	local id_count = save.library_id_count or 0
	for id in pairs(library) do
		if type(id) == "number" and id > id_count then id_count = id end
	end
	save.library_id_count = id_count
	return save, id_count
end

local function Cube_PerformLibraryImport(faction, temp_library, temp_hashes, ids, folder)
	local library = faction.extra_data.library or {}
	local hashes = LibraryGetAllHashes(library)
	local save, id_count = Cube_SyncLibraryIdCount(library)
	local mapping = {}
	for _, id in ipairs(ids) do
		local hash = temp_hashes[id]
		local mapped = hashes[hash]
		if mapped then
			temp_hashes[id] = false
		else
			repeat id_count = id_count + 1 until not library[id_count]
			mapped = id_count
			hashes[hash] = mapped
		end
		mapping[id] = mapped
	end
	for _, id in ipairs(ids) do
		if temp_hashes[id] then
			local imported = LibraryApplyMapping(temp_library[id], mapping)
			imported.id, imported.rev = mapping[id], imported.rev or 1
			imported.folder = imported.folder ~= -1 and (imported.folder or folder) or nil
			library[imported.id] = imported
		end
	end
	faction.extra_data.library = library
	save.library_id_count = id_count
	return mapping
end

-- Run in the simulation. The item may be a blueprint, behavior, or its ID in source_library.
function Cube_ImportBlueprint(faction, source_library, item_or_id, folder)
	warn_local(faction and faction.extra_data, "A faction is required")
	warn_local(type(source_library) == "table", "A source library is required")

	local item = item_or_id
	if type(item_or_id) == "number" then item = source_library[item_or_id] end
	if Cube_IsEmptyLibraryItem(item) then
		-- print("[Cube_ImportBlueprint] Skipping empty library item")
		return
	end

	source_library = Tool.Copy(source_library)
	item = Tool.Copy(item)
	Cube_PrepareLibraryItems(source_library, { item })

	local packed = PackLibraryItemToCompactedItem(source_library, item, item.type)
	warn_local(packed, "Failed to pack library item")
	if item.type == 'B' then
		Cube_SyncLibraryIdCount(faction.extra_data.library or {})
		ImportBlueprint(faction, packed, folder)
		return
	end

	local temp_library, temp_hashes = {}, {}
	UnpackCompactedItemToLibraryTable(packed, 'C', temp_library)
	temp_hashes[1] = LibraryHashItem(temp_library, packed, temp_hashes)
	local ids = {}
	for id in pairs(temp_hashes) do ids[#ids + 1] = id end
	table.sort(ids)
	Cube_PerformLibraryImport(faction, temp_library, temp_hashes, ids, folder)      
end

-- Import a complete library in one batch and return its source-to-target ID mapping.
function Cube_ImportLibrary(faction, source_library, folder)
	warn_local(faction and faction.extra_data, "A faction is required")
	warn_local(type(source_library) == "table", "A source library is required")

	local source = Tool.Copy(source_library)
	local ids, items = {}, {}
	for id, item in pairs(source) do
		if Cube_IsEmptyLibraryItem(item) then
			-- print("[Cube_ImportLibrary] Skipping empty library item", id)
		else
			warn_local(type(id) == "number" and id > 0 and id % 1 == 0 and item.id == id,
				"Invalid source library ID: " .. tostring(id))
			ids[#ids + 1] = id
		end
	end
	table.sort(ids)
	for _, id in ipairs(ids) do items[#items + 1] = source[id] end
	Cube_PrepareLibraryItems(source, items)

	local hashes = {}
	for _, id in ipairs(ids) do
		hashes[id] = LibraryHashItem(source, source[id], {})
	end
	return Cube_PerformLibraryImport(faction, source, hashes, ids, folder)
end