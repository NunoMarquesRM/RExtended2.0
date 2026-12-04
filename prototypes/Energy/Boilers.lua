local function create_boiler_recipe(base_name, name, energy_required, enabled, ingredients, results)
    local recipe = table.deepcopy(data.raw.recipe[base_name])
    recipe.name = name
    recipe.energy_required = energy_required
    recipe.enabled = enabled
    recipe.ingredients = ingredients
    recipe.results = results
    return recipe
end

local function create_boiler_item(name, icon_name, icon_size, order)
    local item = table.deepcopy(data.raw.item["boiler"])
    item.name = name
    item.icon = "__RExtended__/graphics/icons/Energy/Boiler/" .. icon_name .. ".png"
    item.icon_size = icon_size
    item.subgroup = "power-boilers"
    item.order = order
    item.place_result = name
    return item
end

local function setup_boiler_entity(entity, name, icon_name, icon_size, max_health, energy_consumption)
    entity.name = name
    entity.icon = "__RExtended__/graphics/icons/Energy/Boiler/" .. icon_name .. ".png"
    entity.icon_size = icon_size
    entity.minable = {
        mining_time = 0.3,
        result = name
    }
    entity.max_health = max_health
    entity.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
    entity.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
    entity.mode = "output-to-separate-pipe"
    entity.target_temperature = 200
    entity.burning_cooldown = 20
    entity.energy_consumption = energy_consumption
    return entity
end

data:extend({
    -- base_name, name, energy_required, enabled, ingredients, results
    create_boiler_recipe("boiler", "boiler-r2", 1, false,
        {
            {type = "item", name = "boiler", amount = 2},
            {type = "item", name = "pipe", amount = 2},
            {type = "item", name = "copper-plate", amount = 5}
        },
        {{type = "item", name = "boiler-r2", amount = 1}}
    ),
    create_boiler_recipe("boiler", "boiler-r3", 6, false,
        {
            {type = "item", name = "boiler-r2", amount = 1},
            {type = "item", name = "machine-case-r2", amount = 1},
            {type = "item", name = "pipe", amount = 10},
            {type = "item", name = "fuse-r2", amount = 2}
        },
        {{type = "item", name = "boiler-r3", amount = 1}}
    ),

    create_boiler_item("boiler-r2", "Boiler-R2", 256, "b-a"),
    create_boiler_item("boiler-r3", "Boiler-R3", 256, "b-b")
})

--- Boiler R2
local br2 = setup_boiler_entity(table.deepcopy(data.raw["boiler"]["boiler"]),
    "boiler-r2", "Boiler-R2", 256, 350, "15MW")

br2.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
br2.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
br2.next_upgrade = "boiler-r3"
br2.fluid_box = {
    volume = 1000,
    base_level = -1,
    pipe_covers = pipe_r2_covers(),
    pipe_connections = {
        {flow_direction = "input-output", direction = defines.direction.west,  position = {-1.2, 0}},
        {flow_direction = "input-output", direction = defines.direction.south, position = {0, 1.2} },
        {flow_direction = "input-output", direction = defines.direction.east,  position = {1.2, 0} }
    },
    production_type = "input-output",
    filter = "water"
}
br2.output_fluid_box = {
    volume = 1000,
    pipe_covers = pipe_r2_covers(),
    pipe_connections = {{flow_direction = "output", direction = defines.direction.north, position = {0, -1.2}}},
    production_type = "output",
    filter = "steam"
}
-- Keep the painted north mouth; the south water sleeve overlaps its receiving collar.
br2.fluid_box.pipe_covers.north = util.empty_sprite()
br2.fluid_box.pipe_covers.south = pipe_r2_covers().south
br2.output_fluid_box.pipe_covers.north = util.empty_sprite()
br2.output_fluid_box.pipe_covers.south = util.empty_sprite()
br2.fluid_box.pipe_picture = {
    north = util.empty_sprite(),
    east = {
        filename = "__RExtended__/graphics/entity/Pipes/Boiler-R2-Connector-East.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {-1, 0}
    },
    south = {
        filename = "__RExtended__/graphics/entity/Pipes/Boiler-R2-Water-Connector-South.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {0, -1}
    },
    west = {
        filename = "__RExtended__/graphics/entity/Pipes/Boiler-R2-Connector-West.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {1, 0}
    }
}
br2.fluid_box.secondary_draw_orders = {east = 2, west = 2, south = 2}
-- As on Steam Engine R2, show a closed cover when this inlet has no external pipe.
br2.fluid_box.always_draw_covers = true
-- Steam has its own pressure collars; the selected sprite follows the rotated output port.
br2.output_fluid_box.pipe_picture = {
    north = util.empty_sprite(),
    east = {
        filename = "__RExtended__/graphics/entity/Pipes/Boiler-R2-Steam-Output-East.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {-1, 0}
    },
    south = {
        filename = "__RExtended__/graphics/entity/Pipes/Boiler-R2-Steam-Output-South.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {0, -1}
    },
    west = {
        filename = "__RExtended__/graphics/entity/Pipes/Boiler-R2-Steam-Output-West.png",
        priority = "extra-high",
        width = 256,
        height = 256,
        scale = 0.25,
        shift = {1, 0}
    }
}
br2.output_fluid_box.secondary_draw_orders = {east = 3, west = 3, south = 3}
br2.energy_source = {
    type = "burner",
    fuel_categories = {"chemical"},
    effectivity = 1,
    fuel_inventory_size = 1,
    emissions_per_minute = { pollution = 125 },
    smoke = {{
        name = "smoke",
        -- All four views share the same body: native pixel (102, 50), scale 0.35.
        north_position = {-0.984375, -1.703125},
        south_position = {-0.984375, -1.703125},
        east_position = {-0.984375, -1.703125},
        west_position = {-0.984375, -1.703125},
        deviation = {0.025, 0.025},
        frequency = 15,
        starting_vertical_speed = 0.035,
        starting_frame_deviation = 60
    }}
}
-- Both working layers follow the native boiler burning state.
br2.fire_flicker_enabled = false
br2.fire_glow_flicker_enabled = false
br2.pictures = {
    north = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Base.png",
                priority = "extra-high",
                width = 384,
                height = 384,
                shift = {0, -0.15},
                scale = 0.35
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Fire-Glow.png",
            priority = "extra-high",
            width = 64,
            height = 44,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {-0.1859375, 0.834375},
            scale = 0.35,
            draw_as_glow = true
        }
    },
    east = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Base.png",
                priority = "extra-high",
                width = 384,
                height = 384,
                shift = {0, -0.15},
                scale = 0.35
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Fire-Glow.png",
            priority = "extra-high",
            width = 64,
            height = 44,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {-0.1859375, 0.834375},
            scale = 0.35,
            draw_as_glow = true
        }
    },
    south = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Base.png",
                priority = "extra-high",
                width = 384,
                height = 384,
                shift = {0, -0.15},
                scale = 0.35
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Fire-Glow.png",
            priority = "extra-high",
            width = 64,
            height = 44,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {-0.1859375, 0.834375},
            scale = 0.35,
            draw_as_glow = true
        }
    },
    west = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Base.png",
                priority = "extra-high",
                width = 384,
                height = 384,
                shift = {0, -0.15},
                scale = 0.35
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R2-Fire-Glow.png",
            priority = "extra-high",
            width = 64,
            height = 44,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {-0.1859375, 0.834375},
            scale = 0.35,
            draw_as_glow = true
        }
    }
}

--- Boiler R3
local br3 = setup_boiler_entity(table.deepcopy(data.raw["boiler"]["boiler"]),
    "boiler-r3", "Boiler-R3", 256, 350, "60MW")

br3.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
br3.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
br3.fluid_box = {
    volume = 1000,
    base_area = 7.55,
    height = 2,
    base_level = -2,
    pipe_connections = {
        {flow_direction = "input-output", direction = defines.direction.west,  position = {-1.2, 0}},
        {flow_direction = "input-output", direction = defines.direction.south, position = {0, 1.2} },
        {flow_direction = "input-output", direction = defines.direction.east,  position = {1.2, 0} }
    },
    production_type = "input-output",
    filter = "water"
}
br3.output_fluid_box = {
    volume = 1000,
    base_area = 3,
    height = 2,
    pipe_connections = {{flow_direction = "output", direction = defines.direction.north, position = {0, -1.2}}},
    production_type = "output",
    filter = "steam"
}
br3.energy_source = {
    type = "burner",
    fuel_categories = {"chemical"},
    effectivity = 1,
    fuel_inventory_size = 1,
    emissions_per_minute = { pollution = 333 },
    smoke = {{
        name = "smoke",
        -- The shared body has its chimney mouth at native pixel (103, 39).
        north_position = {-0.9734375, -1.8234375},
        south_position = {-0.9734375, -1.8234375},
        east_position = {-0.9734375, -1.8234375},
        west_position = {-0.9734375, -1.8234375},
        deviation = {0.025, 0.025},
        frequency = 18,
        starting_vertical_speed = 0.045,
        starting_frame_deviation = 60
    }}
}
-- Reuse the approved water/steam fitting and disconnected-cover logic.
br3.fluid_box.pipe_covers = table.deepcopy(br2.fluid_box.pipe_covers)
br3.fluid_box.pipe_picture = table.deepcopy(br2.fluid_box.pipe_picture)
br3.fluid_box.secondary_draw_orders = table.deepcopy(br2.fluid_box.secondary_draw_orders)
br3.fluid_box.always_draw_covers = true
br3.output_fluid_box.pipe_covers = table.deepcopy(br2.output_fluid_box.pipe_covers)
br3.output_fluid_box.pipe_picture = table.deepcopy(br2.output_fluid_box.pipe_picture)
br3.output_fluid_box.secondary_draw_orders = table.deepcopy(br2.output_fluid_box.secondary_draw_orders)
-- Native burning activity controls the synchronized normal and emissive layers.
br3.fire_flicker_enabled = false
br3.fire_glow_flicker_enabled = false
br3.pictures = {
    north = {
        structure = {
            layers ={{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Base.png",
                priority = "extra-high", width = 384, height = 384, scale = 0.35,
                shift = {0, -0.15}
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working-Glow.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35,
            draw_as_glow = true
        }
    },
    east = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Base.png",
                priority = "extra-high", width = 384, height = 384, scale = 0.35,
                shift = {0, -0.15}
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working-Glow.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35,
            draw_as_glow = true
        }
    },
    south = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Base.png",
                priority = "extra-high", width = 384, height = 384, scale = 0.35,
                shift = {0, -0.15}
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working-Glow.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35,
            draw_as_glow = true
        }
    },
    west = {
        structure = {
            layers = {{
                filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Base.png",
                priority = "extra-high", width = 384, height = 384, scale = 0.35,
                shift = {0, -0.15}
            }}
        },
        fire = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35
        },
        fire_glow = {
            filename = "__RExtended__/graphics/entity/Energy/Boiler/Boiler-R3-Working-Glow.png",
            priority = "extra-high",
            width = 384,
            height = 384,
            frame_count = 32,
            line_length = 8,
            animation_speed = 0.4,
            shift = {0, -0.15},
            scale = 0.35,
            draw_as_glow = true
        }
    }
}

data:extend({br2, br3})
