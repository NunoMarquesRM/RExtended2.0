local util = require("util")
local item_sounds = require("__base__.prototypes.item_sounds")
local sounds = require("__base__.prototypes.entity.sounds")
local hit_effects = require("__base__.prototypes.entity.hit-effects")
local vanilla_reactor = data.raw.reactor["nuclear-reactor"]
local vanilla_heat_exchanger = data.raw.boiler["heat-exchanger"]

local function heat_exchanger_water_covers()
    local covers = pipe_r2_covers()
    -- Cap-only artwork for the lower water connection in east/west views.
    covers.south.filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Heat-Exchanger-R2-Water-Cap-South.png"
    return covers
end

local function steam_turbine_covers()
    local covers = heat_exchanger_water_covers()
    covers.south.shift = util.by_pixel(0, 2)
    return covers
end

local function create_reactor_r2_connection_patches(heated, disconnected)
    local sprite = {
        filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Reactor-R1-Connections"
            .. (heated and "-Heated" or "") .. ".png",
        width = 128,
        height = 128,
        variation_count = 12,
        y = disconnected and 128 or 0,
        scale = 0.25
    }
    if heated then
        local light = table.deepcopy(sprite)
        light.draw_as_light = true
        sprite.draw_as_glow = true
        return {sheet = {layers = {sprite, light}}}
    end
    return {sheet = sprite}
end

local function create_heat_pipe_r2_pictures(heated)
    local definitions = {
        {"single", "Straight-Vertical-Single", 1, true},
        {"straight_vertical", "Straight-Vertical", 1},
        {"straight_horizontal", "Straight-Horizontal", 1},
        {"corner_right_up", "Corner-Up-Right", 1},
        {"corner_left_up", "Corner-Up-Left", 1},
        {"corner_right_down", "Corner-Down-Right", 1},
        {"corner_left_down", "Corner-Down-Left", 1},
        {"t_up", "T-Up", 1},
        {"t_down", "T-Down", 1},
        {"t_right", "T-Right", 1},
        {"t_left", "T-Left", 1},
        {"cross", "T", 1},
        {"ending_up", "Ending-Up", 1},
        {"ending_down", "Ending-Down", 1},
        {"ending_right", "Ending-Right", 1},
        {"ending_left", "Ending-Left", 1}
    }
    local pictures = {}
    local prefix = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Heat-Pipes/Heat-Pipe-R1-"
        .. (heated and "Heated-" or "")
    for _, definition in ipairs(definitions) do
        local variations = {}
        for variation = 1, definition[3] do
            local suffix = definition[4] and "" or "-" .. variation
            local sprite = {
                filename = prefix .. definition[2] .. suffix .. ".png",
                priority = "extra-high",
                width = 128,
                height = 128,
                scale = 0.25
            }
            if heated then
                -- Preserve the violet colours instead of applying vanilla's warm tint.
                local light = table.deepcopy(sprite)
                light.draw_as_light = true
                sprite.draw_as_glow = true
                variations[variation] = {layers = {sprite, light}}
            else
                variations[variation] = sprite
            end
        end
        pictures[definition[1]] = variations
    end
    return pictures
end

data:extend({
    -- Items
    {-- Nuclear Reactor R2
        type = "item",
        name = "nuclear-reactor-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Nuclear-Reactor.png",
        icon_size = 256,
        subgroup = "power-nuclear",
        order = "d-a",
        inventory_move_sound = item_sounds.reactor_inventory_move,
        pick_sound = item_sounds.reactor_inventory_pickup,
        drop_sound = item_sounds.reactor_inventory_move,
        place_result = "nuclear-reactor-r2",
        weight = data.raw.item["nuclear-reactor"].weight,
        stack_size = 10
    },
    {-- Heat Pipe R2
        type = "item",
        name = "heat-pipe-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Heat-Pipe.png",
        icon_size = 256,
        subgroup = "power-nuclear",
        order = "d-b",
        inventory_move_sound = item_sounds.metal_small_inventory_move,
        pick_sound = item_sounds.metal_small_inventory_pickup,
        drop_sound = item_sounds.metal_small_inventory_move,
        place_result = "heat-pipe-r2",
        stack_size = 50,
        weight = data.raw.item["heat-pipe"].weight,
    },
    {-- Heat Exchanger R2
        type = "item",
        name = "heat-exchanger-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Heat-Exchanger.png",
        icon_size = 256,
        subgroup = "power-nuclear",
        order = "d-c",
        inventory_move_sound = item_sounds.steam_inventory_move,
        pick_sound = item_sounds.steam_inventory_pickup,
        drop_sound = item_sounds.steam_inventory_move,
        place_result = "heat-exchanger-r2",
        stack_size = 50,
        weight = 40*kg,
        random_tint_color = item_tints.iron_rust
    },
    {-- Steam Turbine R2
        type = "item",
        name = "steam-turbine-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Steam-Turbine.png",
        icon_size = 256,
        subgroup = "power-nuclear",
        order = "d-d",
        inventory_move_sound = item_sounds.steam_inventory_move,
        pick_sound = item_sounds.steam_inventory_pickup,
        drop_sound = item_sounds.steam_inventory_move,
        place_result = "steam-turbine-r2",
        stack_size = 10,
        random_tint_color = item_tints.iron_rust
    },
    -- Recipes
    {-- Nuclear Reactor R2
        type = "recipe",
        name = "nuclear-reactor-r2",
        energy_required = 30,
        enabled = false,
        ingredients =
        {
            {type = "item", name = "nuclear-reactor", amount = 1},
            {type = "item", name = "machine-case-r3", amount = 10},
            {type = "item", name = "electric-component-r3", amount = 20},
            {type = "item", name = "fuse-r3", amount = 10}
        },
        results = {{type="item", name="nuclear-reactor-r2", amount=1}},
        requester_paste_multiplier = 1
    },
    {-- Heat Pipe R2
        type = "recipe",
        name = "heat-pipe-r2",
        energy_required = 4,
        enabled = false,
        ingredients = {
            {type = "item", name = "heat-pipe", amount = 2},
            {type = "item", name = "amazonium-plate-r1", amount = 2},
            {type = "item", name = "reinforced-copper-plate-r1", amount = 2}
        },
        results = {{type="item", name="heat-pipe-r2", amount=2}}
    },
    {-- Heat Exchanger R2
        type = "recipe",
        name = "heat-exchanger-r2",
        energy_required = 20,
        enabled = false,
        ingredients = {
            {type = "item", name = "heat-exchanger", amount = 1},
            {type = "item", name = "machine-case-r3", amount = 2},
            {type = "item", name = "electric-component-r3", amount = 4},
            {type = "item", name = "fuse-r3", amount = 2},
            {type = "item", name = "reinforced-coal-plate-r1", amount = 5}
        },
        results = {{type="item", name="heat-exchanger-r2", amount=1}}
    },
    {-- Steam Turbine R2
        type = "recipe",
        name = "steam-turbine-r2",
        enabled = false,
        energy_required = 10,
        ingredients = {
            {type = "item", name = "steam-turbine", amount = 1},
            {type = "item", name = "machine-case-r3", amount = 1},
            {type = "item", name = "electric-component-r3", amount = 2},
            {type = "item", name = "fuse-r3", amount = 1},
            {type = "item", name = "reinforced-copper-plate-r1", amount = 5}
        },
        results = {{type="item", name="steam-turbine-r2", amount=1}}
    },
    -- Entities
    {-- Nuclear Reactor R2
        type = "reactor",
        name = "nuclear-reactor-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Nuclear-Reactor.png",
        icon_size = 256,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 0.5, result = "nuclear-reactor-r2"},
        fast_replaceable_group = "reactor",
        max_health = 1500,
        corpse = "nuclear-reactor-remnants",
        dying_explosion = "nuclear-reactor-explosion",
        consumption = "300MW",
        neighbour_bonus = 1,
        neighbour_connectable = {
            connections = {
                { location = { position = {  0,   -2.5 }, direction = defines.direction.north }, category = "nuclear-reactor", neighbour_category = {"nuclear-reactor"} },
                { location = { position = {  2.5,  0   }, direction = defines.direction.east  }, category = "nuclear-reactor", neighbour_category = {"nuclear-reactor"} },
                { location = { position = {  0,    2.5 }, direction = defines.direction.south }, category = "nuclear-reactor", neighbour_category = {"nuclear-reactor"} },
                { location = { position = { -2.5,  0   }, direction = defines.direction.west  }, category = "nuclear-reactor", neighbour_category = {"nuclear-reactor"} },
            }
        },
        energy_source = {
            type = "burner",
            fuel_categories = {"nuclear"},
            effectivity = 1,
            fuel_inventory_size = 1,
            burnt_inventory_size = 1,
            light_flicker = {
                color = {0,0,0},
                minimum_intensity = 0.7,
                maximum_intensity = 0.95
            }
        },
        collision_box = {{-2.2, -2.2}, {2.2, 2.2}},
        selection_box = {{-2.5, -2.5}, {2.5, 2.5}},
        damaged_trigger_effect = hit_effects.entity(),
        temperature_to_suppress_energy_icons = 800,
        -- Each connection patch includes its complete sleeve and mounting collar.
        picture = {
            layers = {
                {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Reactor-R1.png",
                    width = 256,
                    height = 256,
                    scale = 0.625,
                    shift = util.by_pixel(0, 8)
                },
                {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Reactor-R1-Shadow.png",
                    width = 320,
                    height = 288,
                    scale = 0.625,
                    shift = util.by_pixel(20, 18),
                    draw_as_shadow = true
                }
            }
        },
        working_light_picture = {
            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Reactor-R1-Lights-Animation.png",
            blend_mode = "additive",
            draw_as_glow = true,
            width = 256,
            height = 256,
            frame_count = 16,
            line_length = 4,
            animation_speed = 0.1,
            scale = 0.625,
            shift = util.by_pixel(0, 8)
        },
        heat_buffer = {
            max_temperature = 1000,
            specific_heat = "50MJ",
            max_transfer = "10GW",
            minimum_glow_temperature = 350,
            connections = {
                {
                    position = {-2, -2},
                    direction = defines.direction.north
                },
                {
                    position = {0, -2},
                    direction = defines.direction.north
                },
                {
                    position = {2, -2},
                    direction = defines.direction.north
                },
                {
                    position = {2, -2},
                    direction = defines.direction.east
                },
                {
                    position = {2, 0},
                    direction = defines.direction.east
                },
                {
                    position = {2, 2},
                    direction = defines.direction.east
                },
                {
                    position = {2, 2},
                    direction = defines.direction.south
                },
                {
                    position = {0, 2},
                    direction = defines.direction.south
                },
                {
                    position = {-2, 2},
                    direction = defines.direction.south
                },
                {
                    position = {-2, 2},
                    direction = defines.direction.west
                },
                {
                    position = {-2, 0},
                    direction = defines.direction.west
                },
                {
                    position = {-2, -2},
                    direction = defines.direction.west
                }
            },
            heat_picture = {
                filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Reactor-R1-Heated.png",
                width = 256,
                height = 256,
                scale = 0.625,
                shift = util.by_pixel(0, 8),
                blend_mode = "additive",
                draw_as_glow = true
            }
        },
        connection_patches_connected = create_reactor_r2_connection_patches(false, false),
        connection_patches_disconnected = create_reactor_r2_connection_patches(false, true),
        heat_connection_patches_connected = create_reactor_r2_connection_patches(true, false),
        heat_connection_patches_disconnected = create_reactor_r2_connection_patches(true, true),
        impact_category = "metal-large",
        open_sound = {filename = "__base__/sound/open-close/nuclear-open.ogg", volume = 0.8},
        close_sound = {filename = "__base__/sound/open-close/nuclear-close.ogg", volume = 0.8},
        working_sound = {
            sound = table.deepcopy(vanilla_reactor.working_sound.sound),
            max_sounds_per_prototype = 3,
            fade_in_ticks = 4,
            fade_out_ticks = 20
        },
        meltdown_action =
        {
            type = "direct",
            action_delivery = {
                type = "instant",
                target_effects = {
                    {
                        type = "create-entity",
                        entity_name = "atomic-rocket"
                    }
                }
            }
        },
        default_temperature_signal = {type = "virtual", name = "signal-T"},
        circuit_wire_max_distance = vanilla_reactor.circuit_wire_max_distance,
        circuit_connector = circuit_connector_definitions["nuclear-reactor"],
        water_reflection = {
            pictures = {
                filename = "__base__/graphics/entity/nuclear-reactor/nuclear-reactor-reflection.png",
                width = 74,
                height = 74,
                scale = 5,
            },
            rotate = false,
        }
    },
    {-- Heat Pipe R2
        type = "heat-pipe",
        name = "heat-pipe-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Heat-Pipe.png",
        icon_size = 256,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 0.1, result = "heat-pipe-r2"},
        fast_replaceable_group = "heat-pipe",
        max_health = 600,
        corpse = "heat-pipe-remnants",
        dying_explosion = "heat-pipe-explosion",
        random_corpse_variation = true,
        working_sound = {
            sound = { filename = "__base__/sound/heat-pipe.ogg", volume = 0.4 },
            match_volume_to_activity = true,
            max_sounds_per_prototype = 3,
            fade_in_ticks = 4,
            fade_out_ticks = 20
        },
        impact_category = "metal",
        resistances = {
            {
                type = "fire",
                percent = 90
            },
            {
                type = "explosion",
                percent = 30
            },
            {
                type = "impact",
                percent = 30
            }
        },
        collision_box = {{-0.3, -0.3}, {0.3, 0.3}},
        selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
        damaged_trigger_effect = hit_effects.entity(),
        heat_buffer = {
            max_temperature = 1000,
            specific_heat = "1MJ",
            max_transfer = "5GW",
            minimum_glow_temperature = 350,
            connections = {
                {
                    position = {0, 0},
                    direction = defines.direction.north
                },
                {
                    position = {0, 0},
                    direction = defines.direction.east
                },
                {
                    position = {0, 0},
                    direction = defines.direction.south
                },
                {
                    position = {0, 0},
                    direction = defines.direction.west
                }
            }
        },
        connection_sprites = create_heat_pipe_r2_pictures(false),
        heat_glow_sprites = create_heat_pipe_r2_pictures(true),
        default_temperature_signal = {type = "virtual", name = "signal-T"},
        circuit_connector = circuit_connector_definitions["heat-pipe"],
        circuit_wire_max_distance = default_circuit_wire_max_distance,
    },
    {-- Heat Exchanger R2
        type = "boiler",
        name = "heat-exchanger-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Heat-Exchanger.png",
        icon_size = 256,
        flags = {"placeable-neutral", "player-creation"},
        minable = {mining_time = 0.1, result = "heat-exchanger-r2"},
        fast_replaceable_group = "heat-exchanger",
        max_health = 600,
        corpse = "heat-exchanger-remnants",
        dying_explosion = "heat-exchanger-explosion",
        impact_category = "metal",
        mode = "output-to-separate-pipe",
        resistances = {
            {
                type = "fire",
                percent = 90
            },
            {
                type = "explosion",
                percent = 30
            },
            {
                type = "impact",
                percent = 30
            }
        },
        collision_box = {{-1.29, -0.79}, {1.29, 0.79}},
        selection_box = {{-1.5, -1}, {1.5, 1}},
        damaged_trigger_effect = hit_effects.entity(),
        target_temperature = 500,
        fluid_box = {
            volume = 1000,
            pipe_covers = heat_exchanger_water_covers(),
            pipe_connections =
            {
                {flow_direction = "input-output", direction = defines.direction.west, position = {-1, 0.5}},
                {flow_direction = "input-output", direction = defines.direction.east, position = {1, 0.5}}
            },
            production_type = "input",
            filter = "water"
        },
        output_fluid_box = {
            volume  = 1000,
            pipe_covers = pipe_r2_covers(),
            render_layer = "lower-object",
            -- The west outlet renders separately so the adjacent pipe can overlap it.
            pipe_picture = {
                north = util.empty_sprite(),
                east = util.empty_sprite(),
                south = util.empty_sprite(),
                west = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-West-Steam-Connection.png",
                    width = 512,
                    height = 512,
                    scale = 0.215,
                    -- Pipe pictures are anchored at the adjacent pipe tile.
                    shift = util.by_pixel(48, 0)
                }
            },
            secondary_draw_orders = {west = -1},
            always_draw_covers = true,
            pipe_connections = {
                {flow_direction = "output", direction = defines.direction.north, position = {0, -0.5}}
            },
            production_type = "output",
            filter = "steam"
        },
        energy_consumption = "150MW",
        energy_source = {
            type = "heat",
            max_temperature = 1000,
            specific_heat = "5MJ",
            max_transfer = "5GW",
            min_working_temperature = 500,
            minimum_glow_temperature = 350,
            connections = {
                {
                    position = {0, 0.5},
                    direction = defines.direction.south
                }
            },
            pipe_covers = make_4way_animation_from_spritesheet(
            {
                filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-Heat-Connections.png",
                width = 64,
                height = 64,
                direction_count = 4,
                scale = 0.5
            }),
            heat_pipe_covers = make_4way_animation_from_spritesheet(
            {
                filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-Heat-Connections-Heated.png",
                width = 64,
                height = 64,
                direction_count = 4,
                scale = 0.5,
                draw_as_glow = true
            }),
            heat_picture = {
                north = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-North-Heated.png",
                    width = 512,
                    height = 512,
                    priority = "extra-high",
                    scale = 0.215,
                    draw_as_glow = true
                },
                east = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-East-Heated.png",
                    width = 512,
                    height = 512,
                    priority = "extra-high",
                    scale = 0.215,
                    draw_as_glow = true
                },
                south = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-South-Heated.png",
                    width = 512,
                    height = 512,
                    priority = "extra-high",
                    scale = 0.215,
                    draw_as_glow = true
                },
                west = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Heat-Exchanger-R2-West-Heated.png",
                    width = 512,
                    height = 512,
                    priority = "extra-high",
                    scale = 0.215,
                    draw_as_glow = true
                }
            }
        },
        circuit_connector = circuit_connector_definitions["boiler"],
        circuit_wire_max_distance = default_circuit_wire_max_distance,
        working_sound = table.deepcopy(vanilla_heat_exchanger.working_sound),
        open_sound = sounds.steam_open,
        close_sound = sounds.steam_close,
        pictures = {
            north = {
                structure = {
                    layers = {
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Heat-Exchanger-R2-North.png",
                            width = 512,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Heat-Exchanger-R2-North-Shadow.png",
                            width = 640,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215,
                            shift = util.by_pixel(13.76, 0),
                            draw_as_shadow = true
                        }
                    }
                },
                fire = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Heat-Exchanger-R2-North-Working-Glow.png",
                    width = 512,
                    height = 512,
                    line_length = 4,
                    draw_as_glow = true,
                    priority = "extra-high",
                    frame_count = 16,
                    animation_speed = 0.1,
                    scale = 0.215
                }
            },
            east = {
                structure = {
                    layers = {
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Heat-Exchanger-R2-East.png",
                            width = 512,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Heat-Exchanger-R2-East-Shadow.png",
                            width = 640,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215,
                            shift = util.by_pixel(13.76, 0),
                            draw_as_shadow = true
                        }
                    }
                },
                fire = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Heat-Exchanger-R2-East-Working-Glow.png",
                    width = 512,
                    height = 512,
                    line_length = 4,
                    draw_as_glow = true,
                    priority = "extra-high",
                    frame_count = 16,
                    animation_speed = 0.1,
                    scale = 0.215
                }
            },
            south = {
                structure = {
                    layers = {
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Heat-Exchanger-R2-South.png",
                            width = 512,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Heat-Exchanger-R2-South-Shadow.png",
                            width = 640,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215,
                            shift = util.by_pixel(13.76, 0),
                            draw_as_shadow = true
                        }
                    }
                },
                fire = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Heat-Exchanger-R2-South-Working-Glow.png",
                    width = 512,
                    height = 512,
                    line_length = 4,
                    draw_as_glow = true,
                    priority = "extra-high",
                    frame_count = 16,
                    animation_speed = 0.1,
                    scale = 0.215
                }
            },
            west = {
                structure = {
                    layers = {
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Heat-Exchanger-R2-West-Body.png",
                            width = 512,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Heat-Exchanger-R2-West-Shadow.png",
                            width = 640,
                            height = 512,
                            priority = "extra-high",
                            scale = 0.215,
                            shift = util.by_pixel(13.76, 0),
                            draw_as_shadow = true
                        }
                    }
                },
                fire = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Heat-Exchanger-R2-West-Working-Glow.png",
                    width = 512,
                    height = 512,
                    line_length = 4,
                    draw_as_glow = true,
                    priority = "extra-high",
                    frame_count = 16,
                    animation_speed = 0.1,
                    scale = 0.215
                }
            }
        },
        fire_flicker_enabled = true,
        fire_glow_flicker_enabled = true,
        burning_cooldown = 20,
        water_reflection = table.deepcopy(vanilla_heat_exchanger.water_reflection)
    },
    { -- Steam Turbine R2
        type = "generator",
        name = "steam-turbine-r2",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Elite-Steam-Turbine.png",
        icon_size = 256,
        flags = {"placeable-neutral","player-creation"},
        minable = {mining_time = 0.3, result = "steam-turbine-r2"},
        max_health = 300,
        corpse = "steam-turbine-remnants",
        dying_explosion = "steam-turbine-explosion",
        alert_icon_shift = util.by_pixel(0, -12),
        effectivity = 1,
        -- Three turbines match one 150 MW Elite Heat Exchanger at 500 C.
        max_power_output = "50MW",
        fluid_usage_per_tick = 8.6,
        scale_fluid_usage = true,
        maximum_temperature = 500,
        burns_fluid = false,
        resistances = {
            {
                type = "fire",
                percent = 70
            }
        },
        fast_replaceable_group = "steam-engine",
        collision_box = {{-1.25, -2.35}, {1.25, 2.35}},
        selection_box = {{-1.5, -2.5}, {1.5, 2.5}},
        damaged_trigger_effect = hit_effects.entity(),
        fluid_box = {
            volume = 200,
            pipe_covers = steam_turbine_covers(),
            -- Fill the west pipe gap without moving the rims in the body sprite.
            render_layer = "lower-object",
            draw_only_when_connected = true,
            always_draw_covers = true,
            secondary_draw_orders = {west = -1},
            pipe_picture = {
                north = util.empty_sprite(),
                east = util.empty_sprite(),
                south = util.empty_sprite(),
                west = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Steam-Turbine-R2-West-Connection-Collar.png",
                    width = 24,
                    x = 4,
                    -- Trim the collar diameter to the connected pipe's border.
                    height = 88,
                    y = 12,
                    scale = 0.25,
                    -- Anchored at the adjacent pipe tile, west of the turbine.
                    shift = util.by_pixel(16.5, 0)
                }
            },
            pipe_connections =
            {
                { flow_direction = "input-output", direction = defines.direction.south, position = {0, 2} },
                { flow_direction = "input-output", direction = defines.direction.north, position = {0, -2} }
            },
            production_type = "input",
            filter = "steam",
        },
        minimum_input_temperature = 100.0,
        energy_source = {
            type = "electric",
            usage_priority = "secondary-output"
        },
        two_direction_only = true,
        pictures = {
            north = {
                animation = {
                    layers = {
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Steam-Turbine-R2-Vertical.png",
                            width = 512,
                            height = 512,
                            frame_count = 1,
                            line_length = 1,
                            repeat_count = 24,
                            scale = 0.375
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Steam-Turbine-R2-Vertical-Rotor.png",
                            width = 256,
                            height = 160,
                            frame_count = 24,
                            line_length = 4,
                            scale = 0.375,
                            shift = util.by_pixel(0, -45)
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Steam-Turbine-R2-Vertical-Working-Glow.png",
                            width = 288,
                            height = 396,
                            frame_count = 24,
                            line_length = 4,
                            animation_speed = 0.25,
                            scale = 0.375,
                            shift = util.by_pixel(0, -7.5),
                            draw_as_glow = true,
                            blend_mode = "additive"
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Steam-Turbine-R2-Vertical-Shadow.png",
                            width = 640,
                            height = 512,
                            frame_count = 1,
                            repeat_count = 24,
                            scale = 0.375,
                            shift = util.by_pixel(24, 0),
                            draw_as_shadow = true
                        }
                    }
                }
            },
            east = {
                animation = {
                    layers = {
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Steam-Turbine-R2-Horizontal.png",
                            width = 512,
                            height = 512,
                            frame_count = 1,
                            line_length = 1,
                            repeat_count = 24,
                            scale = 0.375
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Steam-Turbine-R2-Horizontal-Rotor.png",
                            width = 192,
                            height = 144,
                            frame_count = 24,
                            line_length = 4,
                            scale = 0.375,
                            shift = util.by_pixel(36, -18)
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Steam-Turbine-R2-Horizontal-Working-Glow.png",
                            width = 448,
                            height = 288,
                            frame_count = 24,
                            line_length = 4,
                            animation_speed = 0.25,
                            scale = 0.375,
                            draw_as_glow = true,
                            blend_mode = "additive"
                        },
                        {
                            filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Shadows/Steam-Turbine-R2-Horizontal-Shadow.png",
                            width = 640,
                            height = 512,
                            frame_count = 1,
                            repeat_count = 24,
                            scale = 0.375,
                            shift = util.by_pixel(24, 0),
                            draw_as_shadow = true
                        }
                    }
                }
            }
        },
        impact_category = "metal-large",
        open_sound = sounds.machine_open,
        close_sound = sounds.machine_close,
        working_sound = {
            sound = {
                filename = "__base__/sound/steam-turbine.ogg",
                volume = 0.49,
                modifiers = volume_multiplier("main-menu", 0.7),
                speed_smoothing_window_size = 60,
                advanced_volume_control = {attenuation = "exponential"},
                audible_distance_modifier = 0.8,
            },
            match_speed_to_activity = true,
            max_sounds_per_prototype = 3,
            fade_in_ticks = 4,
            fade_out_ticks = 20
        },
        perceived_performance = {minimum = 0.25, performance_to_activity_rate = 2.0},
        water_reflection = {
          pictures = {
                filename = "__base__/graphics/entity/steam-turbine/steam-turbine-reflection.png",
                priority = "extra-high",
                width = 40,
                height = 36,
                shift = util.by_pixel(0, 50),
                variation_count = 2,
                repeat_count = 2,
                scale = 5
            },
            rotate = false,
            orientation_to_variation = true
        }
    }
})

-- Amazonium Fuel Capsule Chain
data:extend({
    -- Fluids
    { -- Uranium Fuel Suspension
        type = "fluid",
        name = "uranium-fuel-suspension",
        icon = "__RExtended__/graphics/icons/CR_Fluids/Uranium-Fuel-Suspension.png",
        icon_size = 256,
        subgroup = "nuclear-products",
        order = "j-a",
        default_temperature = 25,
        base_color = {0.23, 0.30, 0.07},
        flow_color = {0.61, 0.70, 0.21}
    },
    { -- Amazonium Fuel Suspension
        type = "fluid",
        name = "amazonium-fuel-suspension",
        icon = "__RExtended__/graphics/icons/CR_Fluids/Amazonium-Fuel-Suspension.png",
        icon_size = 256,
        subgroup = "nuclear-products",
        order = "j-b",
        default_temperature = 25,
        base_color = {0.04, 0.37, 0.19},
        flow_color = {0.26, 0.88, 0.53}
    },
    -- Items
    { -- Fuel Grade Granules
        type = "item",
        name = "fuel-grade-granules",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Fuel-Grade-Granules.png",
        icon_size = 256,
        subgroup = "nuclear-products",
        order = "j-c",
        stack_size = 100
    },
    { -- Empty Fuel Capsule
        type = "item",
        name = "empty-fuel-capsule",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Empty-Fuel-Capsule.png",
        icon_size = 256,
        subgroup = "nuclear-products",
        order = "j-d",
        stack_size = 50
    },
    { -- Amazonium Fuel Capsule
        type = "item",
        name = "amazonium-fuel-capsule",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Amazonium-Fuel-Capsule.png",
        icon_size = 256,
        subgroup = "nuclear-products",
        order = "j-e",
        stack_size = 50,
        weight = 100 * kg,
        inventory_move_sound = item_sounds.nuclear_inventory_move,
        pick_sound = item_sounds.nuclear_inventory_pickup,
        drop_sound = item_sounds.nuclear_inventory_move,
        fuel_categories = {"nuclear"},
        fuel_value = "16GJ",
        burnt_result = "empty-fuel-capsule"
    },
    -- Recipes
    { -- Uranium Fuel Suspension
        type = "recipe",
        name = "uranium-fuel-suspension",
        categories = {"chemistry"},
        enabled = false,
        allow_productivity = false,
        energy_required = 4,
        ingredients = {
            {type = "item", name = "uranium-fuel-cell", amount = 1}
        },
        results = {
            {type = "fluid", name = "uranium-fuel-suspension", amount = 10}
        }
    },
    { -- Amazonium Fuel Suspension
        type = "recipe",
        name = "amazonium-fuel-suspension",
        categories = {"red-enrichment-chamber"},
        enabled = false,
        allow_productivity = false,
        energy_required = 6,
        ingredients = {
            {type = "fluid", name = "uranium-fuel-suspension", amount = 10},
            {type = "item", name = "fuel-grade-granules", amount = 2}
        },
        results = {
            {type = "fluid", name = "amazonium-fuel-suspension", amount = 10}
        }
    },
    { -- Amazonium Fuel Capsule
        type = "recipe",
        name = "amazonium-fuel-capsule",
        categories = {"crafting-with-fluid"},
        enabled = false,
        allow_productivity = false,
        energy_required = 3,
        ingredients = {
            {type = "fluid", name = "amazonium-fuel-suspension", amount = 10},
            {type = "item", name = "empty-fuel-capsule", amount = 1}
        },
        results = {
            {type = "item", name = "amazonium-fuel-capsule", amount = 1}
        }
    },
    { -- Empty Fuel Capsule
        type = "recipe",
        name = "empty-fuel-capsule",
        categories = {"crafting"},
        enabled = false,
        allow_productivity = false,
        energy_required = 2,
        ingredients = {
            {type = "item", name = "steel-plate", amount = 1}
        },
        results = {
            {type = "item", name = "empty-fuel-capsule", amount = 1}
        }
    },
    { -- Fuel Grade Granules
        type = "recipe",
        name = "fuel-grade-granules",
        categories = {"red-furnace"},
        enabled = false,
        allow_productivity = false,
        energy_required = 6,
        ingredients = {
            {type = "item", name = "amazonium-crystal-r1", amount = 2}
        },
        results = {
            {type = "item", name = "fuel-grade-granules", amount = 2}
        }
    },
    { -- Fuel Grade Granules with Plate
        type = "recipe",
        name = "fuel-grade-granules-with-plate",
        categories = {"red-furnace"},
        enabled = false,
        allow_productivity = false,
        energy_required = 6,
        main_product = "fuel-grade-granules",
        ingredients = {
            {type = "item", name = "amazonium-crystal-r1", amount = 3}
        },
        results = {
            {type = "item", name = "fuel-grade-granules", amount = 2},
            {type = "item", name = "amazonium-plate-r1", amount = 1}
        }
    }
})

-- Heat-cured fuel capsule route
local curing_machine = "amazonium-capsule-curing-machine"
local uncured_capsule = "uncured-amazonium-fuel-capsule"
local curing_category = "amazonium-capsule-curing"
local curing_icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Capsule-Curing-Machine.png"
local exchanger_heat_source = data.raw.boiler["heat-exchanger-r2"].energy_source
local curing_heat_covers = table.deepcopy(exchanger_heat_source.pipe_covers)
local curing_heated_covers = table.deepcopy(exchanger_heat_source.heat_pipe_covers)
local curing_heated_coils = {
    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Connections/Capsule-Curing-Machine-Heated-Coils.png",
    width = 384,
    height = 240,
    scale = 0.25,
    shift = util.by_pixel(0, -9),
    draw_as_glow = true
}

-- Move the north heat fitting and its glow toward the casing.
curing_heat_covers.north.shift = util.by_pixel(0, 6)
curing_heated_covers.north.shift = util.by_pixel(0, 6)

data:extend({
    {type = "recipe-category", name = curing_category},
    { -- Amazonium Capsule Curing Machine
        type = "item",
        name = curing_machine,
        icon = curing_icon,
        icon_size = 128,
        subgroup = "power-nuclear",
        order = "d-e",
        place_result = curing_machine,
        stack_size = 10
    },
    { -- Amazonium Capsule Curing Machine
        type = "recipe",
        name = curing_machine,
        enabled = false,
        energy_required = 10,
        ingredients = {
            {type = "item", name = "heat-exchanger", amount = 1},
            {type = "item", name = "machine-case-r3", amount = 1},
            {type = "item", name = "fuse-r3", amount = 1},
            {type = "item", name = "clean-steel-r1", amount = 2}
        },
        results = {{type = "item", name = curing_machine, amount = 1}}
    },
    { -- Amazonium Capsule Curing Machine
        type = "assembling-machine",
        name = curing_machine,
        icon = curing_icon,
        icon_size = 128,
        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.5, result = curing_machine},
        max_health = 400,
        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
        crafting_categories = {curing_category},
        fixed_recipe = "heat-cured-amazonium-fuel-capsule",
        crafting_speed = 1,
        energy_usage = "2MW",
        energy_source = {
            type = "heat",
            max_temperature = 1000,
            specific_heat = "1MJ",
            max_transfer = "20MW",
            min_working_temperature = 500,
            minimum_glow_temperature = 350,
            connections = {{position = {0, 1}, direction = defines.direction.south}},
            -- The heat fitting follows the connection instead of being part of the body.
            pipe_covers = curing_heat_covers,
            heat_pipe_covers = curing_heated_covers,
            heat_picture = {
                north = curing_heated_coils,
                east = curing_heated_coils,
                south = curing_heated_coils,
                west = curing_heated_coils
            }
        },
        graphics_set = {
            animation = {
                filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Capsule-Curing-Machine.png",
                width = 512,
                height = 512,
                scale = 0.25,
                shift = util.by_pixel(0, -15)
            },
            working_visualisations = {{
                always_draw = false,
                constant_speed = true,
                animation = {
                    filename = "__RExtended__/graphics/entity/Energy/Nuclear-Power/Animation/Capsule-Curing-Machine-Working-Glow.png",
                    width = 384,
                    height = 240,
                    frame_count = 24,
                    line_length = 6,
                    animation_speed = 0.18,
                    scale = 0.25,
                    -- The overlay is cropped 24 source pixels below the body sprite's center.
                    shift = util.by_pixel(0, -9),
                    draw_as_glow = true,
                    blend_mode = "additive"
                }
            }}
        }
    },
    { -- Uncured Amazonium Fuel Capsule
        type = "item",
        name = uncured_capsule,
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Uncured-Amazonium-Fuel-Capsule.png",
        icon_size = 256,
        subgroup = "nuclear-products",
        order = "j-f",
        stack_size = 50
    },
    { -- Heat Uncured Amazonium Fuel capsule
        type = "recipe",
        name = uncured_capsule,
        categories = {"crafting-with-fluid"},
        enabled = false,
        allow_productivity = false,
        energy_required = 3,
        ingredients = {
            {type = "fluid", name = "amazonium-fuel-suspension", amount = 7},
            {type = "item", name = "empty-fuel-capsule", amount = 1}
        },
        results = {{type = "item", name = uncured_capsule, amount = 1}}
    },
    { -- Heat Cured Amazonium Fuel capsule
        type = "recipe",
        name = "heat-cured-amazonium-fuel-capsule",
        icon = "__RExtended__/graphics/icons/Energy/Nuclear-Power/Heat-Cured-Amazonium-Fuel-Capsule.png",
        icon_size = 256,
        categories = {curing_category},
        enabled = false,
        allow_productivity = false,
        energy_required = 10,
        ingredients = {{type = "item", name = uncured_capsule, amount = 1}},
        results = {{type = "item", name = "amazonium-fuel-capsule", amount = 1}}
    }
})
