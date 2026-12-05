local refinery_r1_fire_offset = {}
for frame = 0, 59 do
    refinery_r1_fire_offset[#refinery_r1_fire_offset + 1] = (frame + 20) % 60 + 1
end

data:extend({
    create_machinery_item("refinery-r1", "__RExtended__/graphics/icons/Machinery/Bulk/refinery-r1.png",
        256, "machinery-mix", "c-f", 50),
    create_machinery_item("refinery-r2", "__RExtended__/graphics/icons/Machinery/Bulk/refinery-r2.png",
        256, "machinery-mix", "c-g", 50),
    
    create_machinery_recipe("refinery-r1", 5, false,
        {
            {type = "item", name = "machine-case-r1", amount = 3},
            {type = "item", name = "electric-component-r1", amount = 15},
            {type = "item", name = "fuse-r1", amount = 6},
            {type = "item", name = "pipe", amount = 20}
        },
        {{type = "item", name = "refinery-r1", amount = 1}}
    ),
    create_machinery_recipe("refinery-r2", 5, false,
        {
            {type = "item", name = "refinery-r1", amount = 2},
            {type = "item", name = "steel-plate", amount = 10},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "electric-component-r2", amount = 2},
            {type = "item", name = "fuse-r2", amount = 2}
        },
        {{type = "item", name = "refinery-r2", amount = 1}}
    ),
    -- Entity
    {
        type = "assembling-machine",
        name = "refinery-r1",
        icon = "__RExtended__/graphics/icons/Machinery/Bulk/refinery-r1.png",
        icon_size = 256,
        flags = {"placeable-neutral","placeable-player", "player-creation"},
        minable = {mining_time = 1, result = "refinery-r1"},
        max_health = 650,
        corpse = "big-remnants",
        dying_explosion = "medium-explosion",
        collision_box = {{-2.4, -2.4}, {2.4, 2.4}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        module_slots = 3,
        next_upgrade = "refinery-r2",
        fast_replaceable_group = "assembling-machine",
        module_specification = {
            module_info_icon_shift = {0, 0.2},
            module_info_multi_row_initial_height_modifier = -0.3
        },
        scale_entity_info_icon = true,
        allowed_effects = {"consumption", "speed", "productivity", "pollution"},
        crafting_categories = {"oil-processing","red-oil-process"},
        crafting_speed = 2,
        has_backer_name = false,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = { pollution = 32.5 }
        },
        energy_usage = "650kW",
        ingredient_count = 4,
        graphics_set = {
            animation = {
                south = { filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-r1-s.png", width = 448, height = 448, shift = {1, -0}, frame_count = 1, line_length = 1, scale = 0.5, animation_speed = 1.0 },
                west  = { filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-r1-w.png", width = 448, height = 448, shift = {0.65625, -0.71875}, frame_count = 1, line_length = 1, scale = 0.5, animation_speed = 1.0 },
                north = { filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-r1-n.png", width = 448, height = 448, shift = {1, -0}, frame_count = 1, line_length = 1, scale = 0.5, animation_speed = 1.0 },
                east  = { filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-r1-e.png", width = 448, height = 448, shift = {0.65625, -0.71875}, frame_count = 1, line_length = 1, scale = 0.5, animation_speed = 1.0 }
            },
            working_visualisations = {
                {
                    north_position = {1.226875, -3.409853},
                    east_position = {0.151497, -2.361547},
                    south_position = {1.262240, -3.234534},
                    west_position = {0.031250, -2.462837},
                    animation = {
                        filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-r1-fire.png",
                        line_length = 10,
                        width = 80,
                        height = 162,
                        frame_count = 60,
                        animation_speed = 0.75,
                        scale = 0.375,
                        shift = util.by_pixel(0, -14.25)
                    },
                    light = {intensity = 0.4, size = 6, color = {r = 1.0, g = 1.0, b = 1.0}}
                },
                {
                    north_position = {-1.220000, -3.409853},
                    east_position = {0.145378, -4.168103},
                    south_position = {-1.306529, -3.234534},
                    west_position = {0.031250, -4.059307},
                    animation = {
                        filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-r1-fire.png",
                        line_length = 10,
                        width = 80,
                        height = 162,
                        frame_count = 60,
                        frame_sequence = refinery_r1_fire_offset,
                        animation_speed = 0.75,
                        scale = 0.375,
                        shift = util.by_pixel(0, -14.25)
                    },
                    light = {intensity = 0.4, size = 6, color = {r = 1.0, g = 1.0, b = 1.0}}
                }
            }
        },
        vehicle_impact_sound =  { filename = "__base__/sound/car-metal-impact.ogg", volume = 0.65 },
        working_sound = {
            sound = { filename = "__base__/sound/oil-refinery.ogg" },
            idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
            apparent_volume = 2.5,
        },
        fluid_boxes = {
            {
                production_type = "input",
                pipe_covers = pipe_pump_covers(),
                volume = 1000,
                pipe_connections = {{
                    flow_direction="input",
                    direction = defines.direction.south,
                    position = {-1, 2}
                }}
            },
            {
                production_type = "input",
                pipe_covers = pipe_pump_covers(),
                volume = 1000,
                pipe_connections = {{
                    flow_direction="input",
                    direction = defines.direction.south,
                    position = {1, 2}
                }}
            },
            {
                production_type = "output",
                pipe_covers = pipe_pump_covers(),
                volume = 1000,
                pipe_connections = {{
                    flow_direction="output",
                    direction = defines.direction.north,
                    position = {-2, -2}
                }}
            },
            {
                production_type = "output",
                pipe_covers = pipe_pump_covers(),
                volume = 1000,
                pipe_connections = {{
                    flow_direction="output",
                    direction = defines.direction.north,
                    position = {0, -2}
                }}
            },
            {
                production_type = "output",
                pipe_covers = pipe_pump_covers(),
                volume = 1000,
                pipe_connections = {{
                    flow_direction="output",
                    direction = defines.direction.north,
                    position = {2, -2}
                }}
            }
        }
    }
})

local RefineryR2 = table.deepcopy(data.raw['assembling-machine']['refinery-r1'])
-- Static refinery bodies; burner flames animate separately while crafting.
for direction, name in pairs({north = "North", east = "East", south = "South", west = "West"}) do
    local animation = RefineryR2.graphics_set.animation[direction]
    animation.filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-R2-"
        .. name .. "-Idle.png"
    animation.width = 640
    animation.height = 640
    animation.scale = 0.35
    animation.frame_count = 1
    animation.line_length = 1
    animation.animation_speed = 1
end
-- Mouth coordinates are measured in the 640px idle sprites; follow their scale and shift.
local function refinery_r2_mouth_position(direction, x, y)
    local animation = RefineryR2.graphics_set.animation[direction]
    local shift = animation.shift or {0, 0}
    return {
        shift[1] + (x - 320) * animation.scale / 32,
        shift[2] + (y - 320) * animation.scale / 32
    }
end

RefineryR2.graphics_set.working_visualisations = {}
local mouths = {
    {south = {109, 58}, north = {121, 39}, east = {265, 219}, west = {255, 210}},
    {south = {341, 57}, north = {334, 39}, east = {267, 48}, west = {252, 60}}
}
for index, positions in ipairs(mouths) do
    local sequence = {}
    for frame = 0, 59 do
        sequence[#sequence + 1] = (frame + (index - 1) * 20) % 60 + 1
    end
    local visual = {
        animation = {
            filename = "__RExtended__/graphics/entity/Machinery/Refinery/Refinery-R2-Fire-Animated.png",
            width = 80,
            height = 162,
            frame_count = 60,
            frame_sequence = sequence,
            line_length = 10,
            animation_speed = 0.5,
            scale = 0.375,
            shift = util.by_pixel(0, -26.25)
        },
        light = {intensity = 0.2, size = 2.5, color = {r = 0.25, g = 0.65, b = 1.0}}
    }
    for direction, point in pairs(positions) do
        visual[direction .. "_position"] = refinery_r2_mouth_position(direction, point[1], point[2])
    end
    table.insert(RefineryR2.graphics_set.working_visualisations, visual)
end
RefineryR2.name = "refinery-r2"
RefineryR2.icon = "__RExtended__/graphics/icons/Machinery/Bulk/refinery-r2.png"
RefineryR2.icon_size = 256
RefineryR2.minable.result = "refinery-r2"
RefineryR2.energy_usage = "5MW"
RefineryR2.next_upgrade = nil
RefineryR2.energy_source.emissions_per_minute = { pollution = 250 }
RefineryR2.crafting_speed = 4
RefineryR2.module_slots = 3
RefineryR2.module_specification = {
    module_info_icon_shift = {0, 0.2},
    module_info_multi_row_initial_height_modifier = -0.3
}
data:extend({RefineryR2})

-- Keep connected pipes in front of R1's side views, including while idle.
-- Apply after R2 is copied so its approved rendering stays unchanged.
local refinery_r1_graphics = data.raw["assembling-machine"]["refinery-r1"].graphics_set
for _, direction in ipairs({"east", "west"}) do
    local body = refinery_r1_graphics.animation[direction]
    refinery_r1_graphics.animation[direction] = util.empty_sprite()
    local visual = {
        always_draw = true,
        render_layer = "object-under",
        north_animation = util.empty_sprite(),
        east_animation = util.empty_sprite(),
        south_animation = util.empty_sprite(),
        west_animation = util.empty_sprite()
    }
    visual[direction .. "_animation"] = body
    table.insert(refinery_r1_graphics.working_visualisations, visual)
end

