-- Accumulator R2
local recipe_r2 = table.deepcopy(data.raw.recipe['accumulator'])
recipe_r2.name = "accumulator-r2"
recipe_r2.ingredients = {
    {type = "item", name = "accumulator",amount=2},
    {type = "item", name = "electric-component-r2", amount = 2},
    {type = "item", name = "battery-r1", amount = 2}
}
recipe_r2.results = {{type="item", name="accumulator-r2", amount=1}}

local item_r2 = table.deepcopy(data.raw.item['accumulator'])
item_r2.name = "accumulator-r2"
item_r2.icon = "__RExtended__/graphics/icons/Energy/Accumulator/Advanced-Accumulator-R2.png"
item_r2.icon_size = 256
item_r2.subgroup = "power-energy"
item_r2.order = "h-a"
item_r2.place_result = "accumulator-r2"

local r2 = table.deepcopy(data.raw['accumulator']['accumulator'])
r2.name = "accumulator-r2"
r2.icon = "__RExtended__/graphics/icons/Energy/Accumulator/Advanced-Accumulator-R2.png"
r2.icon_size = 256
r2.minable.result = "accumulator-r2"
r2.max_health = 250
r2.next_upgrade = nil
r2.collision_box = {{-1.9, -1.9}, {1.9, 1.9}}
r2.selection_box = {{-2, -2}, {2, 2}}
r2.energy_source.buffer_capacity = "30MJ"
r2.energy_source.input_flow_limit = "900kW"
r2.energy_source.output_flow_limit = "900kW"
r2.chargable_graphics.picture = {
    filename = "__RExtended__/graphics/entity/Energy/Accumulator/Accumulator-R2-Battery-Bank-Idle.png",
    priority = "extra-high",
    width = 384,
    height = 384,
    scale = 0.3555555556,
    --shift = {0, -0.25}
}
-- The body stays static; transparent overlays animate indicators and contact sparks.
r2.chargable_graphics.charge_animation = {
    filename = "__RExtended__/graphics/entity/Energy/Accumulator/Accumulator-R2-Battery-Bank-Charging.png",
    width = 384,
    height = 384,
    line_length = 8,
    frame_count = 32,
    animation_speed = 0.2,
    scale = r2.chargable_graphics.picture.scale,
    shift = r2.chargable_graphics.picture.shift
}
r2.chargable_graphics.charge_animation_is_looped = true
r2.chargable_graphics.charge_cooldown = 30
r2.chargable_graphics.charge_light = {
    intensity = 0.25,
    size = 4,
    color = {
        r = 0.3,
        g = 0.8,
        b = 1.0
    }
}
r2.chargable_graphics.discharge_animation = table.deepcopy(r2.chargable_graphics.charge_animation)
r2.chargable_graphics.discharge_animation.filename =
    "__RExtended__/graphics/entity/Energy/Accumulator/Accumulator-R2-Battery-Bank-Discharging.png"
r2.chargable_graphics.discharge_cooldown = 60
r2.chargable_graphics.discharge_light = {
    intensity = 0.35,
    size = 4,
    color = {
        r = 1.0,
        g = 0.18,
        b = 0.08
    }
}

data:extend({recipe_r2,item_r2,r2})

-- Accumulator R3
local recipe_r3 = table.deepcopy(data.raw.recipe['accumulator'])
recipe_r3.name = "accumulator-r3"
recipe_r3.ingredients = {
    {type = "item", name = "accumulator-r2",amount=1},
    {type = "item", name = "fuse-r3",amount=2},
    {type = "item", name = "battery-r1",amount=5}
}
recipe_r3.results = {{type="item", name="accumulator-r3", amount=1}}

local item_r3 = table.deepcopy(data.raw.item['accumulator'])
item_r3.name = "accumulator-r3"
item_r3.icon = "__RExtended__/graphics/icons/Energy/Accumulator/High-Capacity-Accumulator-R3.png"
item_r3.icon_size = 256
item_r3.subgroup = "power-energy"
item_r3.order = "h-b"
item_r3.place_result = "accumulator-r3"

local r3 = table.deepcopy(data.raw['accumulator']['accumulator'])
r3.name = "accumulator-r3"
r3.icon = "__RExtended__/graphics/icons/Energy/Accumulator/High-Capacity-Accumulator-R3.png"
r3.icon_size = 256
r3.minable.result = "accumulator-r3"
r3.max_health = 350
r3.collision_box = {{-2.4, -2.4}, {2.4, 2.4}}
r3.selection_box = {{-2.5, -2.5}, {2.5, 2.5}}
r3.energy_source.buffer_capacity = "50MJ"
r3.energy_source.input_flow_limit = "1.5MW"
r3.energy_source.output_flow_limit = "1.5MW"
r3.next_upgrade = nil
r3.chargable_graphics.picture = {
    filename = "__RExtended__/graphics/entity/Energy/Accumulator/Accumulator-R3-Battery-Bank-Idle.png",
    priority = "extra-high",
    width = 384,
    height = 384,
    scale = 0.4444444444,
    shift = {0, 0}
}
-- Separate overlays keep the battery banks static during both energy-transfer cycles.
r3.chargable_graphics.charge_animation = {
    filename = "__RExtended__/graphics/entity/Energy/Accumulator/Accumulator-R3-Battery-Bank-Charging.png",
    width = 384,
    height = 384,
    line_length = 8,
    frame_count = 32,
    animation_speed = 0.2,
    scale = r3.chargable_graphics.picture.scale,
    shift = r3.chargable_graphics.picture.shift
}
r3.chargable_graphics.charge_animation_is_looped = true
r3.chargable_graphics.charge_cooldown = 30
r3.chargable_graphics.charge_light = {
    intensity = 0.4,
    size = 5,
    color = {
        r = 0.65,
        g = 0.2,
        b = 1.0
    }
}
r3.chargable_graphics.discharge_animation = table.deepcopy(r3.chargable_graphics.charge_animation)
r3.chargable_graphics.discharge_animation.filename =
    "__RExtended__/graphics/entity/Energy/Accumulator/Accumulator-R3-Battery-Bank-Discharging.png"
r3.chargable_graphics.discharge_cooldown = 60
r3.chargable_graphics.discharge_light = {
    intensity = 0.45,
    size = 5,
    color = {
        r = 1.0,
        g = 0.18,
        b = 0.08
    }
}

data:extend({recipe_r3,item_r3,r3})
