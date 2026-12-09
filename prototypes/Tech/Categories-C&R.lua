data:extend({
    {--Group
        type = "item-group",
        name = "CandR",
        order = "kca-c",
        inventory_order = "d-a-c",
        icon = "__RExtended__/graphics/Tech/Categories/CR.png",
        icon_size = 256
    },
    create_item_subgroup("chemical-products-r1", "CandR", "a"),  -- Chemical Products
    create_item_subgroup("plate-products", "CandR", "b"),        -- Plate Products
    create_item_subgroup("plates", "CandR", "c"),                -- Plates
    create_item_subgroup("reinforced-products", "CandR", "d"),   -- Reinforced Products
    create_item_subgroup("electronic-products", "CandR", "e"),   -- Electronic Products
    create_item_subgroup("advanced-crystals", "CandR", "f"),     -- Advanced Crystals
    create_item_subgroup("machine-cases", "CandR", "g"),         -- Machine Casings
    create_item_subgroup("energy-products", "CandR", "i"),       -- Energy Products (Solar & Accumulators)
    create_item_subgroup("nuclear-products", "CandR", "j"),      -- Nuclear Products
    create_item_subgroup("fluid-products", "CandR", "w"),        -- Fluid Products
    create_item_subgroup("oil-fluid-products", "CandR", "y"),    -- Oil Fluid Products
    create_item_subgroup("other-products", "CandR", "z")         -- Other Products
})
