data:extend({
    create_machinery_item("electric-stone-furnace",
        "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Stone-Furnace-R1.png",
        256, "machinery-formation", "d-c-a", 50),
    create_machinery_item("electric-steel-furnace",
        "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Steel-Furnace-R2.png",
        256, "machinery-formation", "d-d-a", 50),
    
    create_machinery_item("formation-furnace-r1",
        "__RExtended__/graphics/icons/Machinery/Furnaces/formation-furnace-r1.png",
        256, "machinery-formation", "d-a-a", 50),
    create_machinery_item("formation-furnace-electric-r1",
        "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Formation-Furnace-R1.png",
        256, "machinery-formation", "d-b-a", 50),
    create_machinery_item("formation-furnace-electric-r2",
        "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Formation-Furnace-R2.png",
        256, "machinery-formation", "d-b-b", 50),

    create_machinery_recipe("electric-stone-furnace", 0.5, false,
        {
            {type = "item", name = "stone-furnace", amount = 2},
            {type = "item", name = "electronic-circuit", amount = 2},
            {type = "item", name = "electric-component-r1", amount = 2}
        },
        {{type = "item", name = "electric-stone-furnace", amount = 1}}
    ),
    create_machinery_recipe("electric-steel-furnace", 3.5, false,
        {
            {type = "item", name = "steel-furnace", amount = 2},
            {type = "item", name = "electronic-circuit", amount = 5},
            {type = "item", name = "reinforced-iron-plate-r1", amount = 5},
            {type = "item", name = "reinforced-gear-copper-r1", amount = 3}
        },
        {{type = "item", name = "electric-steel-furnace", amount = 1}}
    ),
    create_machinery_recipe("formation-furnace-r1", 2, false,
        {
            {type = "item", name = "reinforced-component-r1", amount = 4},
            {type = "item", name = "reinforced-iron-plate-r1", amount = 4},
            {type = "item", name = "reinforced-copper-plate-r1", amount = 4}
        },
        {{type = "item", name = "formation-furnace-r1", amount = 1}}
    ),
    create_machinery_recipe("formation-furnace-electric-r1", 6, false,
        {
            {type = "item", name = "reinforced-coal-plate-r1", amount = 10},
            {type = "item", name = "reinforced-iron-plate-r1", amount = 10},
            {type = "item", name = "reinforced-copper-plate-r1", amount = 10},
            {type = "item", name = "reinforced-component-r1", amount = 10},
            {type = "item", name = "cable-r1", amount = 10}
        },
        {{type = "item", name = "formation-furnace-electric-r1", amount = 1}}
    ),
    create_machinery_recipe("formation-furnace-electric-r2", 8, false,
        {
            {type = "item", name = "formation-furnace-electric-r1", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "electric-component-r2", amount = 2},
            {type = "item", name = "fuse-r2", amount = 2},
            {type = "item", name = "clean-steel-r1", amount = 5}
        },
        {{type = "item", name = "formation-furnace-electric-r2", amount = 1}}
    ),

})
-- Entities
local stone_r2 = table.deepcopy(data.raw['furnace']['stone-furnace'])
stone_r2.name = "electric-stone-furnace"
stone_r2.icon = "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Stone-Furnace-R1.png"
stone_r2.icon_size = 256
stone_r2.minable.result = "electric-stone-furnace"
stone_r2.fast_replaceable_group = "furnace"
stone_r2.max_health = 250
stone_r2.crafting_speed = 2
stone_r2.next_upgrade = "electric-steel-furnace"
stone_r2.energy_usage = "250kW"
stone_r2.energy_source = {
    type = "electric",
    usage_priority = "secondary-input",
    emissions_per_minute = { pollution = 1.25 }
}
stone_r2.allowed_effects = add_quality_effect_if_available(
    {"consumption", "speed", "pollution"}
)
stone_r2.graphics_set = {
    animation = {
        layers = {
            {
                filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Stone-Furnace-R1.png",
                priority = "extra-high",
                width = 384, height = 256,
                frame_count = 1, repeat_count = 24,
                animation_speed = 0.25,
                shift = {0.46875, 0}, scale = 0.25
            },
            {
                filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Stone-Furnace-R1-Fans.png",
                priority = "extra-high",
                width = 384, height = 256,
                frame_count = 24, line_length = 8,
                animation_speed = 0.25,
                shift = {0.46875, 0}, scale = 0.25
            }
        }
    },
    working_visualisations = {{
        always_draw = false,
        animation = {
            filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Stone-Furnace-R1-Heat.png",
            priority = "extra-high",
            width = 384, height = 256,
            frame_count = 24, line_length = 8,
            animation_speed = 0.25,
            shift = {0.46875, 0}, scale = 0.25
        }
    }}
}

data:extend({stone_r2,
    {
        type = "furnace",
        name = "electric-steel-furnace",
        icon = "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Steel-Furnace-R2.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.5, result = "electric-steel-furnace"},
        max_health = 400,
        corpse = "medium-remnants",
        resistances = {{type = "fire",percent = 80}},
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 3,
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        working_sound = { sound = { filename = "__base__/sound/furnace.ogg" }},
        resistances = {{ type = "fire", percent = 80 }},
        collision_box = {{-0.7, -0.7}, {0.7, 0.7}},
        selection_box = {{-0.8, -1}, {0.8, 1}},
        crafting_categories = {"smelting"},
        energy_usage = "2MW",
        result_inventory_size = 1,
        source_inventory_size = 1,
        crafting_speed = 4,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = { pollution = 10 }
        },
        graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Steel-Furnace-R2-Idle.png",
                        priority = "extra-high",
                        width = 384, height = 384,
                        frame_count = 1, repeat_count = 48,
                        animation_speed = 0.2666666667,
                        shift = {0.5, -0.375}, scale = 0.25
                    },
                    {
                        filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Steel-Furnace-R2-Fans.png",
                        priority = "extra-high",
                        width = 384, height = 384,
                        frame_count = 48, line_length = 8,
                        animation_speed = 0.2666666667,
                        shift = {0.5, -0.375}, scale = 0.25
                    }
                }
            },
            working_visualisations = {{
                always_draw = false,
                constant_speed = true,
                animation = {
                    filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Steel-Furnace-R2-Heat.png",
                    priority = "extra-high",
                    width = 384, height = 384,
                    frame_count = 48, line_length = 8,
                    animation_speed = 0.2666666667,
                    shift = {0.5, -0.375}, scale = 0.25
                }
            }}
        },
        fast_replaceable_group = "furnace",
        effect_receiver = { uses_module_effects = true, uses_beacon_effects = true, uses_surface_effects = true }
    },
    {-- Formation Furnace
        type = "assembling-machine",
        name = "formation-furnace-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Furnaces/formation-furnace-r1.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 1, result = "formation-furnace-r1"},
        max_health = 200,
        corpse = "medium-remnants",
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        working_sound = { sound = { filename = "__base__/sound/furnace.ogg" } },
        resistances = {{type = "fire",percent = 100}},
        collision_box = {{-0.7, -0.7}, {0.7, 0.7}},
        selection_box = {{-0.8, -1}, {0.8, 1}},
        crafting_categories = {"red-furnace"},
        energy_usage = "340kW",
        ingredient_count = 2,
        crafting_speed = 1,
        module_slots = 2,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        energy_source = {
            type = "burner",
            effectivity = 1,
            fuel_inventory_size = 1,
            emissions_per_minute = { pollution = 2.38 },
            smoke = { {
                name = "smoke",
                deviation = {0.1, 0.1},
                frequency = 0.5,
                position = {0, 0},
                starting_vertical_speed = 0.05
            }}
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Furnaces/formation-furnace-r1.png",
                priority = "extra-high",
                width = 384,
                height = 256,
                scale = 0.25,
                frame_count = 1,
                shift = {0.3, 0}
            },
            working_visualisations = {{
                north_position = { 0.078125, 0.5234375},
                west_position = { 0.078125, 0.5234375},
                south_position = { 0.078125, 0.5234375},
                east_position = { 0.078125, 0.5234375},
                animation = {
                    filename = "__RExtended__/graphics/entity/Machinery/Furnaces/formation-furnace-r1-fire.png",
                    width = 92,
                    height = 152,
                    scale = 0.25,
                    frame_count = 12,
                    animation_speed = 0.4,
                }
            }}
        },
        fast_replaceable_group = "furnace"
    },
    {-- Formation Furnace Eletric
        type = "assembling-machine",
        name = "formation-furnace-electric-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Formation-Furnace-R1.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 1, result = "formation-furnace-electric-r1"},
        max_health = 200,
        corpse = "medium-remnants",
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
        working_sound = { sound = { filename = "__base__/sound/furnace.ogg" } },
        resistances = {{ type = "fire", percent = 100 }},
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"red-furnace"},
        energy_usage = "350kW",
        ingredient_count = 2,
        crafting_speed = 2,
        next_upgrade = "formation-furnace-electric-r2",
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = { pollution = 1.75 }
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Formation-Furnace-R1-Idle.png",
                priority = "extra-high",
                width = 384,
                height = 384,
                frame_count = 1,
                line_length = 1,
                shift = {0.46875, -0.46875 },
                scale = 0.363
            },
            working_visualisations = {{
                always_draw = false,
                constant_speed = true,
                animation = {
                    filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Formation-Furnace-R1-Working.png",
                    priority = "extra-high",
                    width = 384,
                    height = 384,
                    frame_count = 48,
                    line_length = 8,
                    animation_speed = 0.2666666667,
                    shift = {0.46875, -0.46875},
                    scale = 0.363
                }
            }}
        },
        fast_replaceable_group = "furnace"
    },
    {-- Formation Furnace Electric R2
        type = "assembling-machine",
        name = "formation-furnace-electric-r2",
        icon = "__RExtended__/graphics/icons/Machinery/Furnaces/Electric-Formation-Furnace-R2.png",
        icon_size = 256,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 1, result = "formation-furnace-electric-r2"},
        max_health = 400,
        corpse = "medium-remnants",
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
        working_sound = { sound = { filename = "__base__/sound/furnace.ogg" } },
        resistances = {{ type = "fire", percent = 100 }},
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"red-furnace"},
        energy_usage = "700kW",
        ingredient_count = 2,
        crafting_speed = 4,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = { pollution = 3.5 }
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Formation-Furnace-R2-Idle.png",
                priority = "extra-high",
                width = 384,
                height = 384,
                frame_count = 1,
                line_length = 1,
                shift = {0.46875, -0.46875 },
                scale = 0.363
            },
            working_visualisations = {
                {
                    always_draw = false,
                    constant_speed = true,
                    animation = {
                        filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Formation-Furnace-R2-Working.png",
                        priority = "extra-high",
                        width = 384,
                        height = 384,
                        frame_count = 48,
                        line_length = 8,
                        animation_speed = 0.4,
                        shift = {0.46875, -0.46875},
                        scale = 0.363
                    }
                },
                {
                    always_draw = false,
                    constant_speed = true,
                    animation = {
                        filename = "__RExtended__/graphics/entity/Machinery/Furnaces/Electric-Formation-Furnace-R2-Working-Glow.png",
                        priority = "extra-high",
                        width = 384,
                        height = 384,
                        frame_count = 48,
                        line_length = 8,
                        animation_speed = 0.4,
                        draw_as_glow = true,
                        shift = {0.46875, -0.46875},
                        scale = 0.363
                    }
                }
            }
        },
        fast_replaceable_group = "furnace"
    }
})
