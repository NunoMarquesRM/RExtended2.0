local function create_steam_engine_recipe(name, ingredients, energy_required)
    local recipe = table.deepcopy(data.raw.recipe["steam-engine"])
    recipe.name = name
    recipe.enabled = false
    recipe.ingredients = ingredients
    if energy_required then
        recipe.energy_required = energy_required
    end
    recipe.results = {
        {type = "item", name = name, amount = 1}
    }
    return recipe
end

local function create_steam_engine_item(name, icon_name, order)
    local item = table.deepcopy(data.raw.item["steam-engine"])
    item.name = name
    item.icon = "__RExtended__/graphics/icons/Energy/Steam-engines/" .. icon_name .. ".png"
    item.icon_size = 256
    item.subgroup = "power-steam"
    item.order = order
    item.place_result = name
    return item
end

data:extend({
    create_steam_engine_recipe("steam-engine-r2",
        {
            {type = "item", name = "steam-engine", amount = 3},
            {type = "item", name = "copper-gear-wheel-r1", amount = 15},
            {type = "item", name = "copper-plate", amount = 8}
        }
    ),
    create_steam_engine_recipe("steam-engine-r3",
        {
            {type = "item", name = "steam-engine-r2", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "electric-component-r2", amount = 2},
            {type = "item", name = "fuse-r2", amount = 2}
        },
        8
    ),
    create_steam_engine_item("steam-engine-r2", "Steam-Engine-R2", "c-a"),
    create_steam_engine_item("steam-engine-r3", "Steam-Engine-R3", "c-b")
})

local function setup_steam_engine_entity(entity, name, tier, max_health, effectivity, base_area, mining_time)
    entity.name = name
    entity.icon = "__RExtended__/graphics/icons/Energy/Steam-engines/Steam-Engine-" .. tier .. ".png"
    entity.icon_size = 256
    entity.flags = {"placeable-neutral", "player-creation"}
    entity.minable = {
        mining_time = mining_time,
        result = name
    }
    entity.max_health = max_health
    entity.corpse = "big-remnants"
    entity.effectivity = effectivity
    entity.fluid_usage_per_tick = 30 / 60
    entity.maximum_temperature = 200
    entity.resistances = {
        {type = "fire", percent = 70}
    }
    entity.collision_box = {{-1.3, -1.7}, {1.3, 1.7}}
    entity.selection_box = {{-1.5, -2.0}, {1.5, 2.0}}
    entity.fluid_box = {
        volume = 1000,
        base_area = base_area,
        pipe_covers = pipe_r2_covers(),
        pipe_connections = {
            {
                flow_direction = "input-output",
                direction = defines.direction.north,
                position = {0, -1.7}
            },
            {
                flow_direction = "input-output",
                direction = defines.direction.south,
                position = {0, 1.7}
            }
        },
        production_type = "input-output",
        filter = "steam"
    }
    entity.fluid_input = {
        name = "steam",
        amount = 0.0,
        minimum_temperature = 100.0
    }
    entity.energy_source = {
        type = "electric",
        usage_priority = "secondary-output"
    }
    entity.two_direction_only = true
    return entity
end

local sr2 = setup_steam_engine_entity(table.deepcopy(data.raw["generator"]["steam-engine"]),
    "steam-engine-r2", "R2", 650, 4.5, 2, 0.3)
    -- Keep the approved body fixed while the exposed mechanisms run through a 32-frame cycle.
    sr2.pictures = {
        north = {
            animation = {
                layers = {{
                    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R2-North-South-Base.png",
                    width = 384,
                    height = 384,
                    frame_count = 1,
                    line_length = 1,
                    repeat_count = 32,
                    animation_speed = 0.5,
                    shift = {0, 0},
                    scale = 0.42
                },
                {
                    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R2-North-South-Working.png",
                    width = 384,
                    height = 384,
                    frame_count = 32,
                    line_length = 8,
                    animation_speed = 0.5,
                    shift = {0, 0},
                    scale = 0.42
                }}
            }
        },
        east = {
            animation = {
                layers = {{
                    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R2-East-West-Base.png",
                    width = 384,
                    height = 384,
                    frame_count = 1,
                    line_length = 1,
                    shift = {0, 0},
                    scale = 0.38
                }}
            }
        }
    }

-- Draw the static horizontal body beneath pipes so both side connections overlap the frame.
local sr2_horizontal_body = table.deepcopy(sr2.pictures.east.animation.layers[1])
sr2_horizontal_body.frame_count = nil
sr2_horizontal_body.line_length = nil
sr2.integration_patch = {
    north = util.empty_sprite(),
    east = sr2_horizontal_body,
    south = util.empty_sprite(),
    west = table.deepcopy(sr2_horizontal_body)
}
sr2.integration_patch_render_layer = "object-under"
sr2.pictures.east.animation = {
    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R2-East-West-Working.png",
    width = 384,
    height = 384,
    frame_count = 32,
    line_length = 8,
    animation_speed = 0.5,
    shift = {0, 0},
    scale = 0.38
}

-- Generator activity controls both the mechanisms and native steam exhaust, without scripts.
sr2.perceived_performance = {minimum = 0, performance_to_activity_rate = 2}
local sr2_steam = table.deepcopy(data.raw["trivial-smoke"]["light-smoke"])
sr2_steam.name = "steam-engine-r2-steam"
sr2_steam.duration = 90
sr2_steam.fade_in_duration = 5
sr2_steam.fade_away_duration = 70
sr2_steam.spread_duration = 55
sr2_steam.start_scale = 0.12
sr2_steam.end_scale = 0.45
sr2_steam.color = {r = 0.8, g = 0.82, b = 0.84, a = 0.3}
data:extend({sr2_steam})

sr2.smoke = {}
for index, valve in ipairs({
    {north = {154, 78}, east = {115, 145}},
    {north = {191, 72}, east = {115, 179}},
    {north = {228, 78}, east = {115, 214}}
}) do
    local north_position = {(valve.north[1] - 192) * 0.42 / 32,
                            (valve.north[2] - 192) * 0.42 / 32}
    local east_position = {(valve.east[1] - 192) * 0.38 / 32,
                           (valve.east[2] - 192) * 0.38 / 32}
    sr2.smoke[index] = {
        name = "steam-engine-r2-steam",
        north_position = north_position,
        south_position = table.deepcopy(north_position),
        east_position = east_position,
        west_position = table.deepcopy(east_position),
        frequency = 0.5,
        offset = (index - 1) / 3,
        starting_vertical_speed = 0.04,
        starting_vertical_speed_deviation = 0.02,
        starting_frame_deviation = 60
    }
end

-- Pipe pictures start on adjacent tiles; shift each sleeve back onto its receiving collar.
sr2.fluid_box.pipe_picture = {
    north = util.empty_sprite(),
    east = {
        filename = "__RExtended__/graphics/entity/Pipes/Steam-Engine-R2-Connector-East.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {-1, 0}
    },
    south = util.empty_sprite(),
    west = {
        filename = "__RExtended__/graphics/entity/Pipes/Steam-Engine-R2-Connector-West.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {1, 0}
    }
}
sr2.fluid_box.always_draw_covers = true
sr2.fluid_box.secondary_draw_orders = {east = 2, west = 2}
-- Seat the unconnected north cap against the recessed receiver.
sr2.fluid_box.pipe_covers.north.shift = {0, 0.1875}

local sr3 = setup_steam_engine_entity(table.deepcopy(data.raw["generator"]["steam-engine"]),
    "steam-engine-r3", "R3", 950, 18, 3, 1)
    sr3.pictures = {
        north = {
            animation = {
                layers = {{
                    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R3-North-South-Base.png",
                    width = 384,
                    height = 384,
                    frame_count = 1,
                    line_length = 1,
                    repeat_count = 32,
                    animation_speed = 0.5,
                    shift = {0, 0},
                    scale = 0.42
                },
                {
                    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R3-North-South-Working.png",
                    width = 384,
                    height = 384,
                    frame_count = 32,
                    line_length = 8,
                    animation_speed = 0.5,
                    shift = {0, 0},
                    scale = 0.42
                }}
            }
        },
        east = {
            animation = {
                layers = {{
                    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R3-East-West-Base.png",
                    width = 384,
                    height = 384,
                    frame_count = 1,
                    line_length = 1,
                    shift = {0, 0},
                    scale = 0.38
                }}
            }
        }
    }

-- Keep the horizontal body beneath pipes while its internal mechanisms animate above it.
local sr3_horizontal_body = table.deepcopy(sr3.pictures.east.animation.layers[1])
sr3_horizontal_body.frame_count = nil
sr3_horizontal_body.line_length = nil
sr3.integration_patch = {
    north = util.empty_sprite(),
    east = sr3_horizontal_body,
    south = util.empty_sprite(),
    west = table.deepcopy(sr3_horizontal_body)
}
sr3.integration_patch_render_layer = "object-under"
sr3.pictures.east.animation = {
    filename = "__RExtended__/graphics/entity/Energy/Steam-engine/Steam-Engine-R3-East-West-Working.png",
    width = 384,
    height = 384,
    frame_count = 32,
    line_length = 8,
    animation_speed = 0.5,
    shift = {0, 0},
    scale = 0.38
}
sr3.fluid_box.pipe_picture = table.deepcopy(sr2.fluid_box.pipe_picture)
sr3.fluid_box.always_draw_covers = true
sr3.fluid_box.secondary_draw_orders = {east = 2, west = 2}
sr3.fluid_box.pipe_covers.north.shift = {0, 0.1875}
-- Native activity controls the mechanical cycle and staggered exhaust, without runtime scripts.
sr3.perceived_performance = {minimum = 0, performance_to_activity_rate = 2}
sr3.smoke = {}
for index, valve in ipairs({
    {north = {146, 94}, east = {110, 144}},
    {north = {167, 94}, east = {110, 167}},
    {north = {217, 94}, east = {110, 200}},
    {north = {238, 94}, east = {110, 224}}
}) do
    local exhaust = table.deepcopy(sr2.smoke[1])
    exhaust.frequency = 0.65
    exhaust.offset = (index - 1) / 4
    exhaust.north_position = {(valve.north[1] - 192) * 0.42 / 32,
                              (valve.north[2] - 192) * 0.42 / 32}
    exhaust.south_position = table.deepcopy(exhaust.north_position)
    exhaust.east_position = {(valve.east[1] - 192) * 0.38 / 32,
                             (valve.east[2] - 192) * 0.38 / 32}
    exhaust.west_position = table.deepcopy(exhaust.east_position)
    sr3.smoke[index] = exhaust
end

data:extend({sr2, sr3})
