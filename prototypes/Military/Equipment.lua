local item_sounds = require("__base__.prototypes.item_sounds")

local function create_equipment_item(name, icon, icon_size, subgroup, order, stack_size, inventory_move_sound, pick_sound, drop_sound)
    return {
        type = "item",
        name = name,
        icon = "__RExtended__/graphics/icons/Military/" .. icon .. ".png",
        icon_size = icon_size,
        place_as_equipment_result = name,
        subgroup = subgroup,
        order = order,
        stack_size = stack_size,
        inventory_move_sound = inventory_move_sound,
        pick_sound = pick_sound,
        drop_sound = drop_sound
    }
end

local function create_equipment_recipe(name, energy_required, enabled, ingredients, results)
    return {
        type = "recipe",
        name = name,
        energy_required = energy_required,
        enabled = enabled,
        ingredients = ingredients,
        results = results
    }
end

data:extend({
    create_equipment_item("exoskeleton-equipment-r2", "Exoskeleton-Equipment-r2", 256,
        "red-equipment", "l-a", 10,
        item_sounds.exoskeleton_inventory_move,
        item_sounds.exoskeleton_inventory_pickup,
        item_sounds.exoskeleton_inventory_move
    ),
    create_equipment_item("night-vision-equipment-r2", "Night-Vision-Equipment-R2", 256,
        "red-equipment", "l-b", 10,
        item_sounds.electric_small_inventory_move,
        item_sounds.electric_small_inventory_pickup,
        item_sounds.electric_small_inventory_move
    ),
    create_equipment_recipe("exoskeleton-equipment-r2", 20, false,
        {
            {type = "item", name = "exoskeleton-equipment", amount = 4},
            {type = "item", name = "electric-component-r3", amount = 5},
            {type = "item", name = "battery-r1", amount = 10},
            {type = "item", name = "fuse-r3", amount = 2}
        },
        {{type = "item", name = "exoskeleton-equipment-r2", amount = 1}}
    ),
    create_equipment_recipe("night-vision-equipment-r2", 20, false,
        {
            {type = "item", name = "night-vision-equipment", amount = 1},
            {type = "item", name = "electric-component-r3", amount = 2},
            {type = "item", name = "amazonium-plate-r1", amount = 2},
            {type = "item", name = "fuse-r3", amount = 1}
        },
        {{type = "item", name = "night-vision-equipment-r2", amount = 1}}
    ),
    { -- Exoskeleton Equipment R2
        type = "movement-bonus-equipment",
        name = "exoskeleton-equipment-r2",
        sprite = {
            filename = "__RExtended__/graphics/entity/Military/Exoskeleton-Equipment-r2.png",
            width = 363,
            height = 628,
            priority = "medium",
            scale = 0.8
        },
        shape = {
            width = 2,
            height = 4,
            type = "full"
        },
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input"
        },
        energy_consumption = "1MW",
        movement_bonus = 1,
        categories = {"armor"}
    },
    { -- Night Vision Equipment R2
        type = "night-vision-equipment",
        name = "night-vision-equipment-r2",
        sprite = {
            filename = "__RExtended__/graphics/icons/Military/Night-Vision-Equipment-R2.png",
            width = 256,
            height = 256,
            priority = "medium",
            scale = 0.25
        },
        shape = {
            width = 2,
            height = 2,
            type = "full"
        },
        energy_source = {
            type = "electric",
            buffer_capacity = "480kJ",
            input_flow_limit = "240kW",
            usage_priority = "primary-input"
        },
        energy_input = "40kW",
        categories = {"armor"},
        activate_sound = { filename = "__base__/sound/nightvision-on.ogg", volume = 0.5 },
        deactivate_sound = { filename = "__base__/sound/nightvision-off.ogg", volume = 0.5 },
        darkness_to_turn_on = 0.4,
        -- Vanilla LUT with gamma 0.8 to brighten shadows and midtones for R2.
        color_lookup = {{0.5, "__RExtended__/graphics/icons/Military/Color-Luts/Night-Vision-R2.png"}}
    }
})
