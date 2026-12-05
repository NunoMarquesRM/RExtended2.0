-- Dedicated fluid inlet connectors for the redesigned R2 orientations.
local mining_drill_r2_covers = pipe_r2_covers()
mining_drill_r2_covers.north = util.empty_sprite()
mining_drill_r2_covers.south.shift = {0, -0.25}
local mining_drill_r2_connectors = {
    north = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R2-Connector-North.png",
        width = 256, height = 256, scale = 0.25, shift = {0, 0.5}
    },
    east = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R2-Connector-East.png",
        width = 256, height = 256, scale = 0.25, shift = {-0.5, 0}
    },
    south = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R2-Connector-South.png",
        width = 256, height = 256, scale = 0.25, shift = {0, -0.75}
    },
    west = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R2-Connector-West.png",
        width = 256, height = 256, scale = 0.25, shift = {0.5, 0}
    }
}
-- Dedicated fluid inlet connectors for the redesigned R3 orientations.
local mining_drill_r3_covers = pipe_r2_covers()
mining_drill_r3_covers.north = util.empty_sprite()
mining_drill_r3_covers.south.shift = {0, -0.25}
local mining_drill_r3_connectors = {
    north = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R3-Connector-North.png",
        width = 256, height = 256, scale = 0.25, shift = {0, 0.5}
    },
    east = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R3-Connector-East.png",
        width = 256, height = 256, scale = 0.25, shift = {-0.5, 0}
    },
    south = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R3-Connector-South.png",
        width = 256, height = 256, scale = 0.25, shift = {0, -0.75}
    },
    west = {
        filename = "__RExtended__/graphics/entity/Pipes/Mining-Drill-R3-Connector-West.png",
        width = 256, height = 256, scale = 0.25, shift = {0.5, 0}
    }
}
-- Cutter phases are shared between the twelve heads instead of repeating full machine frames.
local function mining_drill_r3_south_working_animation()
    local layers = {{
        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R3-South-Working.png",
        priority = "extra-high",
        width = 384, height = 384,
        frame_count = 48, line_length = 8,
        animation_speed = 0.6,
        shift = {0, 0}, scale = 0.46875
    }}
    -- Left, top, width, height, and vertical offset within the shared cutter atlas.
    local heads = {
        {28, 114, 31, 40, 0}, {87, 118, 30, 39, 240}, {55, 123, 33, 43, 474},
        {265, 118, 30, 39, 240}, {323, 114, 31, 40, 0}, {292, 123, 33, 43, 474},
        {20, 259, 34, 43, 732}, {92, 264, 34, 46, 990}, {50, 267, 43, 58, 1266},
        {257, 264, 34, 46, 990}, {331, 259, 34, 43, 732}, {289, 267, 43, 58, 1266}
    }
    for index, head in ipairs(heads) do
        local phase_offset = (index - 1) * 7
        local sequence = {}
        for frame = 0, 47 do
            local phase = (index - 1) % 2 == 0 and frame or 48 - frame
            sequence[frame + 1] = (phase + phase_offset) % 48 + 1
        end
        layers[#layers + 1] = {
            filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R3-Cutter-Atlas.png",
            priority = "extra-high",
            width = head[3], height = head[4], y = head[5],
            frame_count = 48, line_length = 8,
            frame_sequence = sequence,
            animation_speed = 0.2666666667,
            shift = {
                (head[1] + head[3] / 2 - 192) * 0.46875 / 32,
                (head[2] + head[4] / 2 - 192) * 0.46875 / 32
            },
            scale = 0.46875
        }
    end
    return {layers = layers}
end

-- These three views share the approved cutter atlas and south-facing timing.
local mining_drill_r3_direction_heads = {
    North = {
        {28, 125, 31, 40, 0}, {83, 130, 34, 46, 990}, {55, 137, 33, 43, 474},
        {262, 130, 34, 46, 990}, {324, 125, 31, 40, 0}, {294, 137, 33, 43, 474},
        {23, 271, 34, 43, 732}, {92, 278, 34, 46, 990}, {51, 281, 43, 58, 1266},
        {256, 278, 34, 46, 990}, {333, 271, 34, 43, 732}, {289, 281, 43, 58, 1266}
    },
    East = {
        {40, 92, 31, 40, 0}, {114, 98, 30, 39, 240}, {75, 103, 33, 43, 474},
        {237, 98, 30, 39, 240}, {310, 92, 31, 40, 0}, {273, 103, 33, 43, 474},
        {41, 293, 34, 46, 990}, {117, 300, 34, 46, 990}, {71, 304, 43, 58, 1266},
        {235, 300, 34, 46, 990}, {313, 293, 34, 46, 990}, {270, 304, 43, 58, 1266}
    },
    West = {
        {60, 82, 31, 40, 0}, {132, 85, 30, 39, 240}, {98, 90, 33, 43, 474},
        {242, 85, 30, 39, 240}, {314, 82, 31, 40, 0}, {278, 90, 33, 43, 474},
        {66, 294, 34, 46, 990}, {147, 303, 34, 46, 990}, {99, 313, 43, 58, 1266},
        {237, 303, 34, 46, 990}, {320, 294, 34, 46, 990}, {273, 313, 43, 58, 1266}
    }
}
local function mining_drill_r3_working_animation(direction)
    local shift_y = ({North = 0, East = 0.3125, West = 0.40625})[direction]
    local layers = {{
        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R3-"
            .. direction .. "-Working.png",
        priority = "extra-high",
        width = 384, height = 384,
        frame_count = 48, line_length = 8,
        animation_speed = 0.6,
        shift = {0, shift_y}, scale = 0.46875
    }}
    for index, head in ipairs(mining_drill_r3_direction_heads[direction]) do
        local sequence = {}
        for frame = 0, 47 do
            local phase = (index - 1) % 2 == 0 and frame or 48 - frame
            sequence[frame + 1] = (phase + (index - 1) * 7) % 48 + 1
        end
        layers[#layers + 1] = {
            filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R3-Cutter-Atlas.png",
            priority = "extra-high",
            width = head[3], height = head[4], y = head[5],
            frame_count = 48, line_length = 8,
            frame_sequence = sequence,
            animation_speed = 0.2666666667,
            shift = {
                (head[1] + head[3] / 2 - 192) * 0.46875 / 32,
                (head[2] + head[4] / 2 - 192) * 0.46875 / 32 + shift_y
            },
            scale = 0.46875
        }
    end
    return {layers = layers}
end

local function mining_drill_r3_main_animation(direction)
    return direction == "South"
        and mining_drill_r3_south_working_animation()
        or mining_drill_r3_working_animation(direction)
end

local function mining_drill_r3_base_animation(direction)
    local shift_y = ({North = 0, East = 0.3125, South = 0, West = 0.40625})[direction]
    return {
        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R3-"
            .. direction .. "-Base.png",
        priority = "extra-high",
        width = 384, height = 384,
        frame_count = 1, line_length = 1,
        shift = {0, shift_y}, scale = 0.46875
    }
end

data:extend({
    create_machinery_item("mining-drill-r2",
        "__RExtended__/graphics/icons/Machinery/Mining-Drill/Mining-Drill-R2.png",
        256, "machinery-drill", "f-a", 50),
    create_machinery_item("mining-drill-r3",
        "__RExtended__/graphics/icons/Machinery/Mining-Drill/Elite-Electric-Mining-Drill-R3.png",
        256, "machinery-drill", "f-b", 50),

    create_machinery_recipe("mining-drill-r2", 2, false,
        {
            {type = "item", name = "electric-mining-drill", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "fuse-r2", amount = 2}
        },
        {{type = "item", name = "mining-drill-r2", amount = 1}}
    ),
    create_machinery_recipe("mining-drill-r3", 2, false,
        {
            {type = "item", name = "mining-drill-r2", amount = 1},
            {type = "item", name = "cable-r1", amount = 5},
            {type = "item", name = "fuse-r3", amount = 2},
            {type = "item", name = "reinforced-iron-plate-r1", amount = 5},
            {type = "item", name = "reinforced-copper-plate-r1", amount = 5}
        },
        {{type = "item", name = "mining-drill-r3", amount = 1}}
    ),
    {--Mining Drill R2
        type = "mining-drill",
        name = "mining-drill-r2",
        icon = "__RExtended__/graphics/icons/Machinery/Mining-Drill/Mining-Drill-R2.png",
        icon_size = 256,
        flags = {"placeable-neutral", "player-creation"},
        resource_categories = {"basic-solid"},
        minable = {mining_time = 1, result = "mining-drill-r2"},
        max_health = 320,
        corpse = "medium-remnants",
        resistances = {{type = "fire", percent = 80}},
        collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        mining_speed = 4,
        next_upgrade = "mining-drill-r3",
        fast_replaceable_group = "mining-drill",
        input_fluid_box = {
            production_type = "input-output",
            pipe_picture = mining_drill_r2_connectors,
            pipe_covers = mining_drill_r2_covers,
            draw_only_when_connected = true,
            secondary_draw_orders = {north = -1, east = -1, west = -1},
            volume = 100,
            base_area = 1,
            pipe_connections = {{ direction = defines.direction.south, position = {0, 2} }}
        },
        working_sound = {sound = {filename = "__base__/sound/electric-mining-drill.ogg", volume = 0.8}},
        energy_source = {
            type = "electric",
            emissions_per_minute = { pollution = 45 },
            usage_priority = "secondary-input"
        },
        energy_usage = "220kW",
        mining_power = 1,
        module_slots = 2,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        graphics_set = {
            animation = {
                 north = {
                    layers = {{
                        priority = "extra-high",
                        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R2-North.png",
                        width = 270,
                        height = 270,
                        frame_count = 36,
                        line_length = 6,
                        animation_speed = 0.25,
                        scale = 0.65
                    }}
                },
                east = {
                    layers = {{
                        priority = "extra-high",
                        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R2-East.png",
                        width = 270,
                        height = 270,
                        frame_count = 36,
                        line_length = 6,
                        animation_speed = 0.25,
                        shift = {0, 0.15625},
                        scale = 0.65
                    }}
                },
                south = {
                    layers = {{
                        priority = "extra-high",
                        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R2-South.png",
                        width = 270,
                        height = 270,
                        frame_count = 36,
                        line_length = 6,
                        animation_speed = 0.25,
                        scale = 0.65
                    }}
                },
                west = {
                    layers = {{
                        priority = "extra-high",
                        filename = "__RExtended__/graphics/entity/Machinery/Mining-Drill/Mining-Drill-R2-West.png",
                        width = 270,
                        height = 270,
                        frame_count = 36,
                        line_length = 6,
                        animation_speed = 0.25,
                        shift = {0, 0.15625},
                        scale = 0.65
                    }}
                }
            }
        },
        resource_searching_radius = 3,
        vector_to_place_result = {0, -2.75},
        radius_visualisation_picture = {
            filename = "__base__/graphics/entity/electric-mining-drill/electric-mining-drill-radius-visualization.png",
            width = 12,
            height = 12
        }
    },
    {--Mining Drill R3
        type = "mining-drill",
        name = "mining-drill-r3",
        icon = "__RExtended__/graphics/icons/Machinery/Mining-Drill/Elite-Electric-Mining-Drill-R3.png",
        icon_size = 256,
        flags = {"placeable-neutral", "player-creation"},
        resource_categories = {"basic-solid"},
        minable = {mining_time = 1, result = "mining-drill-r3"},
        max_health = 320,
        corpse = "medium-remnants",
        resistances = {{type = "fire",percent = 80}},
        collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        mining_speed = 10,
        fast_replaceable_group = "mining-drill",
        input_fluid_box = {
            production_type = "input-output",
            pipe_picture = mining_drill_r3_connectors,
            pipe_covers = mining_drill_r3_covers,
            draw_only_when_connected = true,
            secondary_draw_orders = {north = 1, east = 1, south = 1, west = 1},
            volume = 100,
            base_area = 1,
            pipe_connections = {{ direction = defines.direction.south, position = {0, 2} }}
        },
        working_sound = {sound = {filename = "__base__/sound/electric-mining-drill.ogg", volume = 0.8},},
        energy_source = {
            type = "electric",
            emissions_per_minute = { pollution = 200 },
            usage_priority = "secondary-input"
        },
        energy_usage = "5MW",
        mining_power = 1,
        module_slots = 1,
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        allowed_effects = add_quality_effect_if_available(
            {"consumption", "speed", "productivity", "pollution"}
        ),
        graphics_set = {
            -- Show idle graphics only while stopped, not over the working animation.
            always_draw_idle_animation = false,
            -- Reuse the working body and cutters to avoid jumping to a different idle pose.
            -- Each function runs once during prototype creation and returns a layered animation.
            idle_animation = {
                north = (function()
                    local animation = mining_drill_r3_main_animation("North")
                    local base = mining_drill_r3_base_animation("North")
                    -- Repeat the static base to match the body's 48-frame cycle and timing.
                    base.repeat_count = 48
                    base.animation_speed = 0.6
                    -- Draw the base behind the body and cutters in this idle animation.
                    table.insert(animation.layers, 1, base)
                    return animation
                end)(),
                east = (function()
                    local animation = mining_drill_r3_main_animation("East")
                    local base = mining_drill_r3_base_animation("East")
                    -- Repeat the static base to match the body's 48-frame cycle and timing.
                    base.repeat_count = 48
                    base.animation_speed = 0.6
                    -- Draw the base behind the body and cutters in this idle animation.
                    table.insert(animation.layers, 1, base)
                    return animation
                end)(),
                south = (function()
                    local animation = mining_drill_r3_main_animation("South")
                    local base = mining_drill_r3_base_animation("South")
                    -- Repeat the static base to match the body's 48-frame cycle and timing.
                    base.repeat_count = 48
                    base.animation_speed = 0.6
                    -- Draw the base behind the body and cutters in this idle animation.
                    table.insert(animation.layers, 1, base)
                    return animation
                end)(),
                west = (function()
                    local animation = mining_drill_r3_main_animation("West")
                    local base = mining_drill_r3_base_animation("West")
                    -- Repeat the static base to match the body's 48-frame cycle and timing.
                    base.repeat_count = 48
                    base.animation_speed = 0.6
                    -- Draw the base behind the body and cutters in this idle animation.
                    table.insert(animation.layers, 1, base)
                    return animation
                end)()
            },
            -- Moving body and cutter layers for each working direction.
            animation = {
                north = mining_drill_r3_main_animation("North"),
                east = mining_drill_r3_main_animation("East"),
                south = mining_drill_r3_main_animation("South"),
                west = mining_drill_r3_main_animation("West")
            },
            -- While working, draw the static base separately behind the main animation.
            working_visualisations = {{
                always_draw = false,
                secondary_draw_order = -1,
                north_animation = mining_drill_r3_base_animation("North"),
                east_animation = mining_drill_r3_base_animation("East"),
                south_animation = mining_drill_r3_base_animation("South"),
                west_animation = mining_drill_r3_base_animation("West")
            }}
        },
        resource_searching_radius = 3,
        vector_to_place_result = {0, -2.75},
        radius_visualisation_picture = {
            filename = "__base__/graphics/entity/electric-mining-drill/electric-mining-drill-radius-visualization.png",
            width = 12,
            height = 12
        }
    }
})
