-- The flat south face follows fluidbox recipe visibility, including connected ports.
local water_condenser_r1_pipe_pictures = washerpipepictures()
water_condenser_r1_pipe_pictures.south = {
    filename = "__RExtended__/graphics/entity/Pipes/Water-Condenser-Cap-South-R1.png",
    width = 256, height = 256, shift = {0, -0.5}, scale = 0.25
}
local water_condenser_r1_pipe_covers = pipe_r2_covers()
water_condenser_r1_pipe_covers.south = util.empty_sprite()

-- R2 creates its own connector tables with the same south fitting as R1.
local water_condenser_r2_pipe_pictures = washerpipepictures()
water_condenser_r2_pipe_pictures.south = {
    filename = "__RExtended__/graphics/entity/Pipes/Water-Condenser-Cap-South-R1.png",
    width = 256, height = 256, shift = {0, -0.5}, scale = 0.25
}
local water_condenser_r2_pipe_covers = pipe_r2_covers()
water_condenser_r2_pipe_covers.south = util.empty_sprite()

data:extend({
    create_machinery_item("water-condenser-electric-r1",
        "__RExtended__/graphics/icons/Machinery/Bulk/Water-Condenser-R1.png",
        256, "machinery-condenser", "h-a", 50),
    create_machinery_item("water-condenser-electric-r2",
        "__RExtended__/graphics/icons/Machinery/Bulk/Water-Condenser-R2.png",
        256, "machinery-condenser", "h-b", 50),

    create_machinery_recipe("water-condenser-electric-r1", 5, false,
        {
            {type = "item", name = "steel-plate", amount = 5},
            {type = "item", name = "reinforced-iron-plate-r1", amount = 10},
            {type = "item", name = "reinforced-copper-plate-r1", amount = 5},
            {type = "item", name = "cable-r1", amount = 10},
            {type = "item", name = "electric-component-r1", amount = 3}
        },
        {{type = "item", name = "water-condenser-electric-r1", amount = 1}}
    ),
    create_machinery_recipe("water-condenser-electric-r2", 5, false,
        {
            {type = "item", name = "water-condenser-electric-r1", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "fuse-r2", amount = 2},
            {type = "item", name = "steel-plate", amount = 5},
            {type = "item", name = "pipe", amount = 10}
        },
        {{type = "item", name = "water-condenser-electric-r2", amount = 1}}
    ),
    {-- Water Condenser
        type = "assembling-machine",
        name = "water-condenser-electric-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Bulk/Water-Condenser-R1.png",
        icon_size = 256,
        flags = {"placeable-neutral","placeable-player", "player-creation"},
        minable = {hardness = 0.2, mining_time = 0.5, result = "water-condenser-electric-r1"},
        max_health = 240,
        corpse = "big-remnants",
        resistances = {{type = "fire",percent = 80}},
        fluid_boxes = {{
            production_type = "output",
            pipe_picture = water_condenser_r1_pipe_pictures,
            pipe_covers = water_condenser_r1_pipe_covers,
            volume = 1000,
            pipe_connections = { 
                {flow_direction="output", direction = defines.direction.south, position = {0, 1}},
                {flow_direction="output", direction = defines.direction.north, position = {0, -1}},
                {flow_direction="output", direction = defines.direction.east, position =  {1, 0}},
                {flow_direction="output", direction = defines.direction.west, position =  {-1, 0}}
            },
            secondary_draw_orders = { north = -1 }
        }},
        fluid_boxes_off_when_no_fluid_recipe = true,
        collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"red-water-condenser"},
        energy_usage = "350kW",
        ingredient_count = 4,
        crafting_speed = 1,
        next_upgrade = "water-condenser-electric-r2",
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 2.8 }},
        fast_replaceable_group = "assembling-machine",
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 3,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = {"consumption", "speed", "productivity", "pollution"},
        working_sound = {
            sound = {{ filename = "__base__/sound/chemical-plant.ogg" }},
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 0.8
        },
        graphics_set = {
            animation = {
                layers = {
                    {
                        filename = "__RExtended__/graphics/entity/Machinery/Water-Condensers/Water-Condenser-R1-Idle.png",
                        width = 384, height = 456, shift = {0, -0.5},
                        frame_count = 1, line_length = 1, scale = 0.35
                    }
                }
            },
            working_visualisations = {
                {
                    always_draw = false,
                    animation = {
                        filename = "__RExtended__/graphics/entity/Machinery/Water-Condensers/Water-Condenser-R1-Working.png",
                        width = 384, height = 456, shift = {0, -0.5}, scale = 0.35,
                        frame_count = 60, line_length = 8, animation_speed = 0.5
                    }
                }
            }
        }
    },
    {-- Water Condenser R2
        type = "assembling-machine",
        name = "water-condenser-electric-r2",
        icon = "__RExtended__/graphics/icons/Machinery/Bulk/Water-Condenser-R2.png",
        icon_size = 256,
        flags = {"placeable-neutral","placeable-player", "player-creation"},
        minable = {hardness = 0.2, mining_time = 0.5, result = "water-condenser-electric-r2"},
        max_health = 240,
        corpse = "big-remnants",
        resistances = {{type = "fire",percent = 80}},
        fluid_boxes = {{
            production_type = "output",
            pipe_picture = water_condenser_r2_pipe_pictures,
            pipe_covers = water_condenser_r2_pipe_covers,
            volume = 1000,
            pipe_connections = { 
                {flow_direction="output", direction = defines.direction.south, position = {0, 1}},
                {flow_direction="output", direction = defines.direction.north, position = {0, -1}},
                {flow_direction="output", direction = defines.direction.east, position =  {1, 0}},
                {flow_direction="output", direction = defines.direction.west, position =  {-1, 0}}
            },
            secondary_draw_orders = { north = -1 }
        }},
        fluid_boxes_off_when_no_fluid_recipe = true,
        collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {"red-water-condenser"},
        energy_usage = "2MW",
        ingredient_count = 4,
        crafting_speed = 4,
        energy_source = {type = "electric", input_priority = "secondary", usage_priority = "secondary-input", emissions_per_minute = { pollution = 16 }},
        fast_replaceable_group = "assembling-machine",
        open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
        close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
        module_slots = 3,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = {"consumption", "speed", "productivity", "pollution"},
        working_sound = {
            sound = {{ filename = "__base__/sound/chemical-plant.ogg" }},
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 0.8
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Machinery/Water-Condensers/Water-Condenser-R2-Idle.png",
                width = 384, height = 456, shift = {0, -0.5}, scale = 0.3333333333,
                frame_count = 1, line_length = 1, animation_speed = 1
            },
            working_visualisations = {
                {
                    always_draw = false,
                    constant_speed = true,
                    animation = {
                        filename = "__RExtended__/graphics/entity/Machinery/Water-Condensers/Water-Condenser-R2-Working.png",
                        width = 384, height = 456, shift = {0, -0.5}, scale = 0.3333333333,
                        frame_count = 48, line_length = 8, animation_speed = 0.2666666667
                    }
                }
            }
        }
    },
})
