-- Station Crafting Stock
--
-- The game lets crafting pull from every inventory whose entity has the
-- `keen::ecs::InventoryCraftingStock` component; in vanilla data only magic chests
-- (and a few harvestable plants) carry it. This gives the same component to every
-- production station (`keen::ecs::FactoryStation`), so finished items can be used in
-- recipes without carrying them to a chest first.

local STATION = "keen::ecs::FactoryStation"
local STOCK = "keen::ecs::InventoryCraftingStock"

-- false: "deposit to nearby chests" keeps ignoring stations, so backpack items are
-- never pushed into a machine's slots.
local CAN_RECEIVE_AREA_DEPOSIT = false

local patched = 0

for _, res in ipairs(game.assets.get_resources_by_type("keen::ecs::TemplateResource")) do
	---@type keen.ecs.TemplateResource
	local template = res.data

	-- the game's data keeps a template's components sorted by type name
	local is_station, has_stock = false, false
	local position = #template.components + 1
	for i, component in ipairs(template.components) do
		local type_name = tostring(component.type)
		if type_name == STATION then
			is_station = true
		elseif type_name == STOCK then
			has_stock = true
		end
		if type_name > STOCK and i < position then
			position = i
		end
	end

	if is_station and not has_stock then
		table.insert(template.components, position, {
			type = STOCK,
			value = { canReceiveAreaDeposit = CAN_RECEIVE_AREA_DEPOSIT },
		})
		patched = patched + 1
		print(("station_crafting_stock: %s"):format(tostring(template.name)))
	end
end

-- A game update that renames either type must not pass silently.
if patched == 0 then
	error("station_crafting_stock: no production station template was patched")
end

print(("station_crafting_stock: %d station templates patched"):format(patched))
