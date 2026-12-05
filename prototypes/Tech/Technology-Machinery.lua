data:extend({
    -- Advanced Intermediate Products
    create_tech("advanced-intermediate-products-r1", "CR/Advanced-Intermediate-Products-R1", 256, "c-n-c",
        {"silicon-processing", "oil-processing", "electric-furnace-r1"},
        {
            count = 250,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("azurium-crystal-r1"),
            create_unlock_recipe("azurium-plate-r1"),
            create_unlock_recipe("fuse-r1"),
            create_unlock_recipe("machine-case-r1")
        }
    ),
    -- Advanced Intermediate Products 2
    create_tech("advanced-intermediate-products-r2", "CR/Advanced-Intermediate-Products-R2", 256, "c-n-d",
        {"advanced-intermediate-products-r1", "chemical-science-pack"},
        {
            count = 350,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("apatitium-crystal-r1"),
            create_unlock_recipe("apatitium-plate-r1"),
            create_unlock_recipe("electric-component-r2"),
            create_unlock_recipe("fuse-r2"),
            create_unlock_recipe("machine-case-r2")
        }
    ),
    -- Advanced Intermediate Products 3
    create_tech("advanced-intermediate-products-r3", "CR/Advanced-Intermediate-Products-R3", 256, "c-n-e",
        {
            "advanced-intermediate-products-r2", "lithium-r1", "processing-unit"
        },
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("amazonium-crystal-r1"),
            create_unlock_recipe("amazonium-plate-r1"),
            create_unlock_recipe("electric-component-r3"),
            create_unlock_recipe("fuse-r3"),
            create_unlock_recipe("machine-case-r3")
        }
    ),
    -- Silicon Processing
    create_tech("silicon-processing", "CR/Silicon-Processing-R1", 256, "c-n-a",
        {"solar-energy", "refined-coal-r1"},
        {
            count = 175,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 20
        },
        {
            create_unlock_recipe("blue-quartz-r1"),
            create_unlock_recipe("crystalline-silicon-r1")
        }
    ),
    -- Compact Craft Machine R1
    create_tech("machinery-r1", "Assemblers/Compact-Craft-Machine-R1", 256, "a-d-c",
        {"electric-furnace-r1"},
        {
            count = 100,
            ingredients = {{science_packs.red, 1}},
            time = 25
        },
        {create_unlock_recipe("half-assembler-r1")}
    ),
    -- Craft Machine R1
    create_tech("machinery-r2", "Assemblers/Craft-Machine-R1", 256, "c-j-c",
        {"machinery-r1", "electric-furnace-r2", "advanced-intermediate-products-r1"},
        {
            count = 200,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 25
        },
        {create_unlock_recipe("assembler-r1")}
    ),
    -- Machinery R3
    create_tech("machinery-r3", "Assemblers/Craft-Machine-R2", 256, "c-j-d",
        {
            "automation-3", "machinery-r2",
            "advanced-intermediate-products-r3", "utility-science-pack"
        },
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 30
        },
        {create_unlock_recipe("assembler-r2")}
    ),
    -- Charcoal (wood to coal)
    create_tech("charcoal-r1", "CR/Charcoal-R1", 256, "a-f-c",
        {"logistics"},
        {
            count = 100,
            ingredients = {{science_packs.red, 1}},
            time = 30
        },
        {create_unlock_recipe("coal-r1")}
    ),
    -- Refined Coal
    create_tech("refined-coal-r1", "CR/Clean-Coal-R1", 256, "a-f-d",
        {"charcoal-r1", "clean-products-r1"},
        {
            count = 100,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("clean-coal-r1"),
            create_unlock_recipe("glue-r1-v2")
        }
    ),
    -- Infused Coal
    create_tech("refined-coal-r2", "CR/Infused-Products-R1", 256, "c-b-e",
        {"adv-formation-furnace-r1", "military-science-pack"},
        {
            count = 750,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.black, 1},
                {science_packs.blue, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("clean-coal-r2"),
            create_unlock_recipe("infuse-tool-r1")
        }
    ),
    -- Enriched Coal
    create_tech("diesel-energy-r1", "CR/Enrichment-Processing-R1", 256, "c-b-d",
        {
            "steam-energy-r2", "advanced-oil-processing",
            "refined-coal-r2"
        },
        {
            count = 900,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 40
        },
        {
            create_unlock_recipe("clean-coal-r3"),
            create_unlock_recipe("diesel-fuel"),
            create_unlock_recipe("enrichment-chamber-r1"),
            create_unlock_recipe("rocket-fuel-r1"),
            create_unlock_recipe("rocket-fuel-r2"),
            create_unlock_recipe("rocket-fuel-r3")
        }
    ),
    -- Advanced Infusion
    create_tech("advanced-infusion-r1", "CR/Advanced-Infusion-R1", 256, "c-b-f",
        {"advanced-intermediate-products-r3", "diesel-energy-r1"},
        {
            count = 750,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("infuse-tool-r2"),
            create_unlock_recipe("clean-coal-r4")
        }
    ),
    -- Atmospheric Processing R1
    create_tech("water-product-r1", "Machinery/Atmospheric-Processing-R1", 256, "a-d-d",
        {"machinery-r1", "automation-2"},
        {
            count = 150,
            ingredients = {{science_packs.red, 1}},
            time = 25
        },
        {
            create_unlock_recipe("water-condenser-electric-r1"),
            create_unlock_recipe("water-r1"),
            create_unlock_recipe("air-purificator-r1"),
            create_unlock_recipe("pure-air-r1"),
            create_unlock_recipe("purificator-tool-r1"),
            create_unlock_recipe("purificator-tool-r1-empty")
        }
    ),
    -- Initial Products
    create_tech("initial-products-r1", "CR/Initial-Products-Reinforced-R1", 256, "a-a-a", nil,
        {
            count = 50,
            ingredients = {{science_packs.red, 1}},
            time = 25
        },
        {
            create_unlock_recipe("reinforced-component-r1"),
            create_unlock_recipe("reinforced-coal-plate-r1"),
            create_unlock_recipe("reinforced-gear-iron-r1"),
            create_unlock_recipe("reinforced-gear-copper-r1")
        }
    ),
    -- Mixer Products
    create_tech("mixer-products-r1", "CR/Mixer-Products-R1", 256, "a-b-a",
        {"initial-products-r1", "steel-processing"},
        {
            count = 50,
            ingredients = {{science_packs.red, 1}},
            time = 25
        },
        {
            create_unlock_recipe("mixer-r1"),
            create_unlock_recipe("glue-r1-v1"),
            create_unlock_recipe("reinforced-iron-plate-r1"),
            create_unlock_recipe("reinforced-copper-plate-r1")
        }
    ),
    -- Advanced Products
    create_tech("adv-products-r1", "CR/Adv-Products-R1", 256, "a-c-a",
        {"mixer-products-r1", "logistic-science-pack"},
        {
            count = 100,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 25
        },
        {
            create_unlock_recipe("electric-component-r1"),
            create_unlock_recipe("cable-r1")
        }
    ),
    -- Clean Products
    create_tech("clean-products-r1", "Machinery/Clean-Products-R1", 256, "a-c-d",
        {"automation-2", "adv-products-r1"},
        {
            count = 150,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 25
        },
        {
            create_unlock_recipe("compressor-r1"),
            create_unlock_recipe("washer-chamber-r1"),
            create_unlock_recipe("pressurized-water-r1"),
            create_unlock_recipe("clean-iron-r1"),
            create_unlock_recipe("clean-copper-r1"),
            create_unlock_recipe("iron-plate-r1-v1"),
            create_unlock_recipe("copper-plate-r1-v1")
        }
    ),
    -- Advanced Ore Processing R1
    create_tech("adv-ore-processing-r1", "Machinery/Advanced-Ore-Processing-R1", 256, "a-c-e",
        {"adv-formation-furnace-r1", "advanced-intermediate-products-r1", "production-science-pack"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("heat-forge-chamber-r1"),
            create_unlock_recipe("cast-chamber-r1"),
            create_unlock_recipe("molten-iron-r1"),
            create_unlock_recipe("molten-copper-r1"),
            create_unlock_recipe("molten-steel-r1"),
            create_unlock_recipe("iron-plate-r1-v2"),
            create_unlock_recipe("copper-plate-r1-v2"),
            create_unlock_recipe("steel-plate-r1-v2")
        }
    ),
    -- Advanced Chemical Machine R1
    create_tech("adv-chemical-machine-r1", "Machinery/Chemical-Machine-R1", 256, "a-f-e",
        {"chemical-science-pack", "advanced-intermediate-products-r1"},
        {
            count = 300,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 30
        },
        {create_unlock_recipe("chemical-machine-r1")}
    ),
    -- Refinery R1
    create_tech("refinery-machine-r1", "Machinery/Refinery-R1", 256, "b-b-a",
        {"lubricant", "advanced-intermediate-products-r1"},
        {
            count = 400,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 25
        },
        {
            create_unlock_recipe("refinery-r1"),
            create_unlock_recipe("oil-basic-heavy-r1"),
            create_unlock_recipe("oil-basic-light-r1")
        }
    ),
    -- Oil Advanced Processing
    create_tech("oil-advanced-processing-r1", "CR/Oil-Advanced-Processing-R1", 256, "b-b-b",
        {"refinery-machine-r1"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 25
        },
        {
            create_unlock_recipe("oil-advanced-heavy-r1"),
            create_unlock_recipe("oil-advanced-light-r1"),
            create_unlock_recipe("oil-advanced-petroleum-r1")
        }
    ),
    -- Oil Special Processing
    create_tech("oil-special-processing-r1", "CR/Oil-Special-Processing-R1", 256, "b-b-c",
        {"oil-advanced-processing-r1", "steam-power"},
        {
            count = 700,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 25
        },
        {
            create_unlock_recipe("oil-special-heavy-r1"),
            create_unlock_recipe("oil-special-light-r1"),
            create_unlock_recipe("oil-special-petroleum-r1"),
            create_unlock_recipe("oil-special-process-r1")
        }
    ),
    -- Lithium
    create_tech("lithium-r1", "CR/Lithium-R1", 256, "c-n-b",
        {"adv-ore-processing-r1", "refinery-machine-r1"},
        {
            count = 200,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("molten-coal-r1"),
            create_unlock_recipe("enriched-petro-r1"),
            create_unlock_recipe("lithium-r1")
        }
    ),
    -- Beacon
    create_tech("beacon-r1", "Machinery/Beacon-Elite-R1", 256, "a-c-d",
        {"effect-transmission", "advanced-intermediate-products-r2"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1}
            },
            time = 30
        },
        {create_unlock_recipe("beacon-r1")}
    ),
    -- Long-Range Radar (reuse the existing matching radar artwork)
    (function()
        local tech = create_tech("radar-tech-r1", "Machinery/Radar-Elite", 256, "a-c-e",
            {"radar", "advanced-intermediate-products-r2"},
            {
                count = 400,
                ingredients = {
                    {science_packs.red, 1},
                    {science_packs.green, 1},
                    {science_packs.blue, 1}
                },
                time = 30
            },
            {create_unlock_recipe("red-radar")}
        )
        tech.icon = "__RExtended__/graphics/icons/Machinery/Radar-Elite.png"
        return tech
    end)(),
    -- Plastics R1 (use the vanilla icon)
    (function()
        local tech = create_tech("plastics-r1", "Machinery/plastics", 256, "d-f",
            {"plastics", "refined-coal-r1"},
            {
                count = 220,
                ingredients = {
                    {science_packs.red, 1},
                    {science_packs.green, 1}
                },
                time = 30
            },
            {create_unlock_recipe("plastic-bar-r1")}
        )
        tech.icon = "__base__/graphics/technology/plastics.png"
        tech.icon_mipmaps = 4
        return tech
    end)(),
    -- Advanced Chemical Machine R2
    create_tech("adv-chemical-machine-r2", "Machinery/Chemical-Machine-R2", 256, "a-f-f",
        {
            "adv-chemical-machine-r1", "advanced-intermediate-products-r2",
            "production-science-pack", "utility-science-pack"
        },
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 40
        },
        {create_unlock_recipe("chemical-machine-r2")}
    ),
    -- Advanced Clean Products R2
    create_tech("adv-clean-products-r2", "Machinery/Clean-Products-R2", 256, "a-f-g",
        {"advanced-intermediate-products-r2", "production-science-pack", "utility-science-pack"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 40
        },
        {
            create_unlock_recipe("compressor-r2"),
            create_unlock_recipe("washer-chamber-r2")
        }
    ),
    -- Advanced Ore Processing R2
    create_tech("adv-ore-processing-r2", "Machinery/Advanced-Ore-Processing-R2", 256, "a-f-h",
        {"adv-ore-processing-r1", "advanced-intermediate-products-r2", "utility-science-pack"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 40
        },
        {
            create_unlock_recipe("cast-chamber-r2"),
            create_unlock_recipe("heat-forge-chamber-r2")
        }
    ),
    -- Advanced Water Condenser
    create_tech("adv-water-r2", "Machinery/Water-Condenser-R2", 256, "a-f-h",
        {
            "water-product-r1", "advanced-intermediate-products-r2",
            "production-science-pack", "utility-science-pack"
        },
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 40
        },
        {create_unlock_recipe("water-condenser-electric-r2")}
    ),
    -- Advanced Half Assembler
    create_tech("adv-machinery-r2", "Assemblers/Compact-Craft-Machine-R2", 256, "a-f-i",
        {
            "machinery-r2", "advanced-intermediate-products-r2",
            "production-science-pack", "utility-science-pack"
        },
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 40
        },
        {create_unlock_recipe("half-assembler-r2")}
    ),
    -- Advanced Centrifuge
    create_tech("centrifuge-tech-r2", "Machinery/Advanced-Centrifuge-R2", 256, "a-k-a",
        {
            "nuclear-power", "kovarex-enrichment-process", "advanced-intermediate-products-r3",
            "military-science-pack", "space-science-pack"
        },
        {
            count = 1500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.black, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1},
                {science_packs.white, 1}
            },
            time = 40
        },
        {create_unlock_recipe("centrifuge-r2")}
    ),
    -- Refinery R2
    create_tech("refinery-machine-r2", "Machinery/Refinery-R2", 256, "a-f-j",
        {"refinery-machine-r1", "advanced-intermediate-products-r2", "production-science-pack", "utility-science-pack"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 40
        },
        {create_unlock_recipe("refinery-r2")}
    )
})

-- Storage
data:extend({
    -- Warehouse R1
    create_tech("warehouse-tech", "Storage/Elite-Warehouse-Tech", 256, "c-e-a",
        {"advanced-intermediate-products-r1", "chemical-science-pack"},
        {
            count = 750,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 20
        },
        {create_unlock_recipe("warehouse-r1")}
    ),
    -- Big Storage Tank R1 - 100K
    create_tech("big-storage-tank-r1", "Storage/big-storage-tank-r1", 256, "c-e-f",
        {"mixer-products-r1", "chemical-science-pack"},
        {
            count = 250,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 30
        },
        {create_unlock_recipe("big-storage-tank-r1")}
    ),
    -- Big Storage Tank R2 - 500K
    create_tech("big-storage-tank-r2", "Storage/big-storage-tank-r2-advanced", 256, "c-e-g",
        {
            "big-storage-tank-r1", "advanced-intermediate-products-r2",
            "military-science-pack", "production-science-pack"
        },
        {
            count = 375,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.black, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1}
            },
            time = 30
        },
        {
            create_unlock_recipe("big-storage-tank-r2"),
            create_unlock_recipe("pipe-r1"),
            create_unlock_recipe("pipe-under-r1"),
            create_unlock_recipe("pipe-r2"),
            create_unlock_recipe("pipe-under-r2"),
            create_unlock_recipe("pump-r1")
        }
    ),
    -- Big Storage Tank R3 - 5M
    create_tech("elite-storage-tank-r3", "Storage/Elite-storage-tank-r3", 256, "c-e-h",
        {"big-storage-tank-r2", "advanced-intermediate-products-r3", "space-science-pack"},
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.black, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1},
                {science_packs.white, 1}
            },
            time = 30
        },
        {create_unlock_recipe("elite-storage-tank-r3")}
    )
})

-- Mining
data:extend({
    -- Electric Mining Drill R2
    create_tech("electric-mining-r2", "Machinery/Advanced-Electric-Mining-Drill-R2", 256, "c-i-a",
        {"electric-mining-drill", "advanced-intermediate-products-r2"},
        {
            count = 400,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1}
            },
            time = 30
        },
        {create_unlock_recipe("mining-drill-r2")}
    ),
    -- Electric Mining Drill R3
    create_tech("electric-mining-r3", "Machinery/Elite-Electric-Mining-Drill-R3", 256, "c-i-b",
        {"electric-mining-r2", "advanced-intermediate-products-r3", "military-science-pack"},
        {
            count = 600,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.black, 1}
            },
            time = 25
        },
        {create_unlock_recipe("mining-drill-r3")}
    )
})

-- Furnaces
data:extend({
    -- Electric Furnace R1
    create_tech("electric-furnace-r1", "Machinery/Electric-Furnace-R1", 256, "a-d-b",
        {"electronics", "adv-products-r1"},
        {
            count = 60,
            ingredients = {{science_packs.red, 1}},
            time = 15
        },
        {
            create_unlock_recipe("electric-stone-furnace"),
            create_unlock_recipe("clean-steel-r1-v1"),
            create_unlock_recipe("formation-furnace-r1"),
            create_unlock_recipe("steel-plate-r1-v1")
        }
    ),
    -- Electric Furnace R2
    create_tech("electric-furnace-r2", "Machinery/Electric-Steel-Furnace-R2", 256, "c-j-b",
        {"advanced-material-processing", "electric-furnace-r1", "chemical-science-pack"},
        {
            count = 100,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 20
        },
        {create_unlock_recipe("electric-steel-furnace")}
    ),
    -- Advanced Formation Furnace
    create_tech("adv-formation-furnace-r1", "Machinery/Advanced-Formation-Furnace-R1", 256, "a-f-e",
        {"electric-furnace-r1", "refined-coal-r1", "chemical-science-pack"},
        {
            count = 200,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1}
            },
            time = 25
        },
        {
            create_unlock_recipe("formation-furnace-electric-r1"),
            create_unlock_recipe("clean-steel-r1-v2")
        }
    ),
    -- Advanced Formation Furnace 2
    create_tech("adv-formation-furnace-r2", "Machinery/Advanced-Formation-Furnace-R2", 256, "a-f-f",
        {
            "adv-formation-furnace-r1", "advanced-intermediate-products-r2",
            "production-science-pack", "utility-science-pack"
        },
        {
            count = 500,
            ingredients = {
                {science_packs.red, 1},
                {science_packs.green, 1},
                {science_packs.blue, 1},
                {science_packs.purple, 1},
                {science_packs.yellow, 1}
            },
            time = 30
        },
        {create_unlock_recipe("formation-furnace-electric-r2")}
    )
})
