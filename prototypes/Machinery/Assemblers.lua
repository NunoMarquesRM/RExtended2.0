-- Iron connectors dedicated to Craft Machine R1; shared machine sprites stay independent.
local function craft_machine_r1_pipe_pictures()
    return {
        north = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R1-Connector-North.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {0.285, 2},
        },
        east = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R1-Connector-East.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {-1.71875, 0},
        },
        south = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R1-Connector-South.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {0.28125, -2},
        },
        west = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R1-Connector-West.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {2.28125, 0},
        },
    }
end

-- R2 iron fittings align with its centered body and recessed side sockets.
local function craft_machine_r2_pipe_pictures()
    return {
        north = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R2-Connector-North.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {0.27734375, 2},
        },
        east = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R2-Connector-East.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {-1.71875, 0},
        },
        south = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R2-Connector-South.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {0.265625, -2},
        },
        west = {
            filename = "__RExtended__/graphics/entity/Pipes/Craft-Machine-R2-Connector-West.png",
            priority = "extra-high", width = 512, height = 512,
            scale = 0.25, shift = {2.203125, 0},
        },
    }
end

data:extend({
    create_machinery_item("half-assembler-r1",
        "__RExtended__/graphics/icons/Machinery/Assemblers/Compact-Craft-Machine-R1.png",
        256, "machinery-assemblers", "a-a-a", 50),
    create_machinery_item("half-assembler-r2",
        "__RExtended__/graphics/icons/Machinery/Assemblers/Compact-Craft-Machine-R2.png",
        256, "machinery-assemblers", "a-a-b", 50),
    create_machinery_item("assembler-r1",
        "__RExtended__/graphics/icons/Machinery/Assemblers/Craft-Machine-R1.png",
        256, "machinery-assemblers", "a-b-a", 50),
    create_machinery_item("assembler-r2",
        "__RExtended__/graphics/icons/Machinery/Assemblers/Craft-Machine-R2.png",
        256, "machinery-assemblers", "a-b-b", 50),

    create_machinery_recipe("half-assembler-r1", 5, false,
        {
            {type = "item", name = "reinforced-gear-iron-r1", amount = 5},
            {type = "item", name = "reinforced-gear-copper-r1", amount = 5},
            {type = "item", name = "electronic-circuit", amount = 5}
        },
        {{type = "item", name = "half-assembler-r1", amount = 1}}
    ),
    create_machinery_recipe("half-assembler-r2", 5, false,
        {
            {type = "item", name = "half-assembler-r1", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "electric-component-r2", amount = 2},
            {type = "item", name = "fuse-r2", amount = 2},
            {type = "item", name = "steel-plate", amount = 10}
        },
        {{type = "item", name = "half-assembler-r2", amount = 1}}
    ),
    create_machinery_recipe("assembler-r1", 5, false,
        {
            {type = "item", name = "half-assembler-r1", amount = 3},
            {type = "item", name = "machine-case-r1", amount = 1},
            {type = "item", name = "electric-component-r1", amount = 2},
            {type = "item", name = "fuse-r1", amount = 2}
        },
        {{type = "item", name = "assembler-r1", amount = 1}}
    ),
    create_machinery_recipe("assembler-r2", 5, false,
        {
            {type = "item", name = "assembler-r1", amount = 1},
            {type = "item", name = "machine-case-r3", amount = 1},
            {type = "item", name = "electric-component-r3", amount = 3},
            {type = "item", name = "fuse-r3", amount = 4},
            {type = "item", name = "electric-engine-unit", amount = 5},
            {type = "item", name = "steel-plate", amount = 10}
        },
        {{type = "item", name = "assembler-r2", amount = 1}}
    ),
    -- Entity
    {--Half Assembler Machine
        type = "assembling-machine",
        name = "half-assembler-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Assemblers/Compact-Craft-Machine-R1.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.2, result = "half-assembler-r1"},
        max_health = 200,
        corpse = "medium-remnants",
        resistances = {{type = "fire",percent = 80}},
        collision_box = {{-0.7, -0.7}, {0.7, 0.7}},
        selection_box = {{-1, -1}, {1, 1}},
        crafting_categories = {"crafting"},
        energy_usage = "150kW",
        ingredient_count = 1,
        crafting_speed = 2,
        next_upgrade = "half-assembler-r2",
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 3.75 }},
        fast_replaceable_group = "assembling-machine",
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 2,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = {
            sound = {
                { filename = "__base__/sound/assembling-machine-t1-1.ogg", volume = 0.8 },
                { filename = "__base__/sound/assembling-machine-t1-2.ogg", volume = 0.8 },
            },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 1.5
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Assemblers/Half-Assembler-R1-Working.png",
                width = 256,
                height = 256,
                frame_count = 60,
                line_length = 8,
                animation_speed = 0.5,
                scale = 0.3
            }
        }
    },
    {--Half Assembler Machine R2
        type = "assembling-machine",
        name = "half-assembler-r2",
        icon = "__RExtended__/graphics/icons/Machinery/Assemblers/Compact-Craft-Machine-R2.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.4, result = "half-assembler-r2"},
        max_health = 200,
        corpse = "medium-remnants",
        resistances = {{type = "fire",percent = 80}},
        collision_box = {{-0.7, -0.7}, {0.7, 0.7}},
        selection_box = {{-1, -1}, {1, 1}},
        crafting_categories = {"crafting"},
        energy_usage = "2MW",
        ingredient_count = 1,
        crafting_speed = 4,
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 18.75 }},
        fast_replaceable_group = "assembling-machine",
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 3,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = {
            sound = {
                { filename = "__base__/sound/assembling-machine-t1-1.ogg", volume = 0.8 },
                { filename = "__base__/sound/assembling-machine-t1-2.ogg", volume = 0.8 },
            },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 1.5
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Assemblers/Half-Assembler-R2-Idle.png",
                width = 384,
                height = 384,
                shift = {0, 0},
                scale = 0.2,
                frame_count = 1,
                line_length = 1,
                animation_speed = 1
            },
            working_visualisations = {{
                always_draw = false,
                constant_speed = true,
                animation = {
                    filename = "__RExtended__/graphics/entity/Machinery/Assemblers/Half-Assembler-R2-Working.png",
                    width = 384,
                    height = 384,
                    frame_count = 48,
                    line_length = 8,
                    animation_speed = 0.3,
                    shift = {0, 0},
                    scale = 0.2
                }
            }}
        }
    },
    {--Assembler Machine R1
        type = "assembling-machine",
        name = "assembler-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Assemblers/Craft-Machine-R1.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.4, result = "assembler-r1"},
        max_health = 400,
        corpse = "medium-remnants",
        resistances = {{type = "fire",percent = 80}},
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"crafting", "advanced-crafting", "crafting-with-fluid"},
        energy_usage = "350kW",
        ingredient_count = 6,
        crafting_speed = 1.5,
        next_upgrade = "assembler-r2",
        fast_replaceable_group = "assembling-machine",
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 3.5 }},
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 3,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = {
            sound = {
                { filename = "__base__/sound/assembling-machine-t1-1.ogg", volume = 0.8 },
                { filename = "__base__/sound/assembling-machine-t1-2.ogg", volume = 0.8 },
            },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 1.5,
        },
        fluid_boxes = {
            {
                production_type = "input",
                pipe_picture = craft_machine_r1_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                volume = 1000,
                pipe_connections = {{flow_direction = "input", direction = defines.direction.north, position = {0, -1} }},
                secondary_draw_orders = { north = -1 }
            },
            {
                production_type = "output",
                pipe_picture = craft_machine_r1_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                volume = 1000,
                pipe_connections = {{flow_direction = "output", direction = defines.direction.south, position = {0, 1} }},
                secondary_draw_orders = { north = -1 }
            }
        },
        effect_receiver = { uses_module_effects = true, uses_beacon_effects = true, uses_surface_effects = true },
        fluid_boxes_off_when_no_fluid_recipe = true,
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Assemblers/Craft-Machine-R1-Working.png",
                priority = "high",
                width = 384,
                height = 384,
                frame_count = 60,
                line_length = 8,
                animation_speed = 0.333333,
                scale = 0.3
            }
        }
    },
    {--Assembler Machine R2
        type = "assembling-machine",
        name = "assembler-r2",
        icon = "__RExtended__/graphics/icons/Machinery/Assemblers/Craft-Machine-R2.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.5, result = "assembler-r2"},
        max_health = 500,
        corpse = "medium-remnants",
        resistances = {{type = "fire",percent = 90}},
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"crafting", "advanced-crafting", "crafting-with-fluid"},
        energy_usage = "5MW",
        ingredient_count = 6,
        crafting_speed = 4,
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 13.5 }},
        fast_replaceable_group = "assembling-machine",
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 4,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = {
            sound = {
                { filename = "__base__/sound/assembling-machine-t1-1.ogg", volume = 0.8 },
                { filename = "__base__/sound/assembling-machine-t1-2.ogg", volume = 0.8 },
            },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 1.5,
        },
        fluid_boxes = {
            {
                production_type = "input",
                pipe_picture = craft_machine_r2_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                volume = 1000,
                pipe_connections = {{flow_direction = "input", direction = defines.direction.north, position = {0, -1}}},
                secondary_draw_orders = { north = -1, east = 1 }
            },
            {
                production_type = "output",
                pipe_picture = craft_machine_r2_pipe_pictures(),
                pipe_covers = pipe_r2_covers(),
                volume = 1000,
                pipe_connections = {{flow_direction = "output", direction = defines.direction.south, position = {0, 1} }},
                secondary_draw_orders = { north = -1, east = 1 }
            }
        },
        fluid_boxes_off_when_no_fluid_recipe = true,
        effect_receiver = { uses_module_effects = true, uses_beacon_effects = true, uses_surface_effects = true },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Assemblers/Craft-Machine-R2-Idle.png",
                priority = "high",
                width = 384,
                height = 384,
                frame_count = 1,
                line_length = 1,
                shift = {0, 0},
                scale = 0.3,
            },
            working_visualisations = {{
                always_draw = false,
                constant_speed = true,
                animation = {
                    filename = "__RExtended__/graphics/entity/Machinery/Assemblers/Craft-Machine-R2-Working.png",
                    priority = "high",
                    width = 384,
                    height = 384,
                    frame_count = 60,
                    line_length = 8,
                    animation_speed = 0.25,
                    shift = {0, 0},
                    scale = 0.3,
                }
            }}
        }
    }
})
