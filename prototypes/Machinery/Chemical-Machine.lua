local function chemical_r1_pipe_pictures()
    local pictures = chemicalpipepictures()
    pictures.east.filename = "__RExtended__/graphics/entity/Pipes/Chemical-Machine-R1-Connector-East.png"
    pictures.west.filename = "__RExtended__/graphics/entity/Pipes/Chemical-Machine-R1-Connector-West.png"
    return pictures
end

local function chemical_r2_pipe_pictures()
    local pictures = chemicalpipepictures()
    pictures.south.filename = "__RExtended__/graphics/entity/Pipes/Chemical-Machine-R2-Connector-South.png"
    pictures.east.filename = "__RExtended__/graphics/entity/Pipes/Chemical-Machine-R2-Connector-East.png"
    pictures.west.filename = "__RExtended__/graphics/entity/Pipes/Chemical-Machine-R2-Connector-West.png"
    return pictures
end

data:extend({
    create_machinery_item("chemical-machine-r1", "__RExtended__/graphics/icons/Machinery/Bulk/Chemical-Machine-Advanced-R1.png",
        256, "machinery-mix", "c-d", 50),
    create_machinery_item("chemical-machine-r2", "__RExtended__/graphics/icons/Machinery/Bulk/chemical-machine-r2.png",
        256, "machinery-mix", "c-e", 50),

    create_machinery_recipe("chemical-machine-r1", 5, false,
        {
            {type = "item", name = "steel-plate", amount = 10},
            {type = "item", name = "machine-case-r1", amount = 1},
            {type = "item", name = "electric-component-r1", amount = 3},
            {type = "item", name = "fuse-r1", amount = 2},
            {type = "item", name = "pipe", amount = 10}
        },
        {{type = "item", name = "chemical-machine-r1", amount = 1}}
    ),
    create_machinery_recipe("chemical-machine-r2", 5, false,
        {
            {type = "item", name = "chemical-machine-r1", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "electric-component-r2", amount = 2},
            {type = "item", name = "fuse-r2", amount = 4},
            {type = "item", name = "steel-plate", amount = 10},
            {type = "item", name = "pipe", amount = 10}
        },
        {{type = "item", name = "chemical-machine-r2", amount = 1}}
    ),
    -- Entity
    {
        type = "assembling-machine",
        name = "chemical-machine-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Bulk/Chemical-Machine-Advanced-R1.png",
        icon_size = 256,
        flags = {"placeable-neutral","placeable-player", "player-creation"},
        minable = {hardness = 0.2, mining_time = 0.3, result = "chemical-machine-r1"},
        max_health = 500,
        corpse = "big-remnants",
        resistances = {{type = "fire",percent = 70}},
        fluid_boxes = {
            {
                production_type = "input",
                pipe_picture = chemical_r1_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_area = 10,
                base_level = -1,
                volume = 1000,
                pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {-1, -1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            },
            {
                production_type = "input",
                pipe_picture = chemical_r1_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_area = 10,
                base_level = -1,
                volume = 1000,
                pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {1, -1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            },
            {
                production_type = "output",
                pipe_picture = chemical_r1_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_level = 1,
                volume = 1000,
                pipe_connections = {{ flow_direction="output", direction = defines.direction.south, position = {-1, 1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            },
            {
                production_type = "output",
                pipe_picture = chemical_r1_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_level = 1,
                volume = 1000,
                pipe_connections = {{ flow_direction="output", direction = defines.direction.south, position = {1, 1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            }
        },
        fluid_boxes_off_when_no_fluid_recipe = true,
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"chemistry"},
        energy_usage = "350kW",
        ingredient_count = 6,
        crafting_speed = 2,
        next_upgrade = "chemical-machine-r2",
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 6.3 }},
        fast_replaceable_group = "assembling-machine",
        module_slots = 3,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = {
            sound = { { filename = "__base__/sound/chemical-plant.ogg", volume = 0.8 }, },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 1.5,
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Chemical-Machines/Chemical-Machine-R1-Animated.png",
                width = 640,
                height = 640,
                frame_count = 24,
                line_length = 8,
                animation_speed = 0.25,
                shift = {0.875, -0.8125},
                scale = 0.25
            }
        }
    },
    {-- Chemical Machine R2
        type = "assembling-machine",
        name = "chemical-machine-r2",
        icon = "__RExtended__/graphics/icons/Machinery/Bulk/chemical-machine-r2.png",
        icon_size = 256,
        flags = {"placeable-neutral","placeable-player", "player-creation"},
        minable = {hardness = 0.1, mining_time = 0.5, result = "chemical-machine-r2"},
        max_health = 500,
        corpse = "big-remnants",
        resistances = {{type = "fire",percent = 70}},
        fluid_boxes = {
            {
                production_type = "input",
                pipe_picture = chemical_r2_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_area = 10,
                base_level = -1,
                volume = 1000,
                pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {-1, -1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            },
            {
                production_type = "input",
                pipe_picture = chemical_r2_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_area = 10,
                base_level = -1,
                volume = 1000,
                pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {1, -1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            },
            {
                production_type = "output",
                pipe_picture = chemical_r2_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_level = 1,
                volume = 1000,
                pipe_connections = {{ flow_direction="output", direction = defines.direction.south, position = {-1, 1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            },
            {
                production_type = "output",
                pipe_picture = chemical_r2_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                base_level = 1,
                volume = 1000,
                pipe_connections = {{ flow_direction="output", direction = defines.direction.south, position = {1, 1} }},
                secondary_draw_orders = { north = -1, east = -1, west = -1 }
            }
        },
        fluid_boxes_off_when_no_fluid_recipe = true,
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"chemistry"},
        energy_usage = "2MW",
        ingredient_count = 6,
        crafting_speed = 4,
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 36 }},
        fast_replaceable_group = "assembling-machine",
        module_slots = 3,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = {
            sound = { { filename = "__base__/sound/chemical-plant.ogg", volume = 0.8 }, },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 1.5,
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Chemical-Machines/Chemical-Machine-R2-Animated.png",
                width = 640,
                height = 640,
                frame_count = 48,
                line_length = 8,
                animation_speed = 0.2666666667,
                shift = {0, -0.8125},
                scale = 0.232
            }
        }
    }
})
