-- Foundation Extended Storage (FES): a bigger Warehouse and a bigger Granary, built piece by piece.
local fes = foundation.createMod()

-- Every building of the mod sits in its own tab of the build menu (own BUILDING_TYPE value, own icon).
local BUILD_TAB = "LOGISTICS"
do
    local okTab, errTab = pcall(function() fes:registerEnumValue("BUILDING_TYPE", "FES") end)
    if okTab then
        fes:registerAssetId("icons/fes_menu.png", "FES_ICON_BUILDING_TYPE", "ATLAS_CELL")
        local okCfg, errCfg = pcall(function()
            fes:overrideAsset({ Id = "DEFAULT_BUILD_MENU_CONFIG", BuildingTypeDataList = { Action = "APPEND",
                { DataType = "BUILDING_TYPE_CONFIG", BuildingType = "FES", Icon = "FES_ICON_BUILDING_TYPE" } } })
        end)
        if okCfg then
            BUILD_TAB = "FES"
            fes:log("[FES] own build-menu tab registered")
        else
            fes:logWarning("[FES] build-menu tab config NOT added (" .. tostring(errCfg) .. "), buildings stay in LOGISTICS")
        end
    else
        fes:logWarning("[FES] building type FES NOT registered (" .. tostring(errTab) .. "), buildings stay in LOGISTICS")
    end
end

local WALL_LANTERN = "BUILDING_PART_DECORATIVE_WALL_LANTERN"
local DECORATION_FLAGS = { IsAllowParentParts = true, IsAllowCommonParts = true, IsAllowBeautification = true, IsAttachable = true }
local DECORATION_CANDIDATES = {
    "BUILDING_PART_DECORATIVE_AUSTERE_BENCH_DOUBLE", "BUILDING_PART_DECORATIVE_AUSTERE_BENCH_SIMPLE",
    "BUILDING_PART_DECORATIVE_AUSTERE_SEAT", "BUILDING_PART_DECORATIVE_BACKREST_BENCH",
    "BUILDING_PART_DECORATIVE_CITY_ELM_PLANTER", "BUILDING_PART_DECORATIVE_CROOKED_BIRCH_PLANTER",
    "BUILDING_PART_DECORATIVE_CYPRESS", "BUILDING_PART_DECORATIVE_ELEGANT_BALUSTRADE", "BUILDING_PART_DECORATIVE_ELEGANT_BENCH",
    "BUILDING_PART_DECORATIVE_ELEGANT_FOUNTAIN", "BUILDING_PART_DECORATIVE_ELEGANT_POST",
    "BUILDING_PART_DECORATIVE_ELEGANT_STONE_ARCH", "BUILDING_PART_DECORATIVE_ELEGANT_TREE_PLANTER",
    "BUILDING_PART_DECORATIVE_EXQUISITE_BENCH", "BUILDING_PART_DECORATIVE_FENCE", "BUILDING_PART_DECORATIVE_FOUNTAIN",
    "BUILDING_PART_DECORATIVE_GRACEFUL_BENCH", "BUILDING_PART_DECORATIVE_GRAND_FOUNTAIN",
    "BUILDING_PART_DECORATIVE_GROUND_BRAZIER_MAJOR", "BUILDING_PART_DECORATIVE_GROUND_BRAZIER_MINOR",
    "BUILDING_PART_DECORATIVE_HANGING_LANTERN_POST", "BUILDING_PART_DECORATIVE_HEDGE_PERGOLA",
    "BUILDING_PART_DECORATIVE_HEDGE_PLANTER", "BUILDING_PART_DECORATIVE_LARGE_FONT",
    "BUILDING_PART_DECORATIVE_LARGE_TREE_PLANTER", "BUILDING_PART_DECORATIVE_LARGE_WALL_BANNER",
    "BUILDING_PART_DECORATIVE_LOW_PRUNED_HEDGE", "BUILDING_PART_DECORATIVE_MARBLE_BASIN",
    "BUILDING_PART_DECORATIVE_OVAL_PRUNED_HEDGE", "BUILDING_PART_DECORATIVE_PLANT_ARCH",
    "BUILDING_PART_DECORATIVE_POLISHED_BASIN", "BUILDING_PART_DECORATIVE_POLISHED_BENCH",
    "BUILDING_PART_DECORATIVE_POLISHED_FOUNTAIN", "BUILDING_PART_DECORATIVE_POLISHED_PLANTER",
    "BUILDING_PART_DECORATIVE_PROVISION_BARRELS", "BUILDING_PART_DECORATIVE_PRUNED_HEDGE",
    "BUILDING_PART_DECORATIVE_QUATREFOIL_BASIN", "BUILDING_PART_DECORATIVE_REFINED_BENCH", "BUILDING_PART_DECORATIVE_ROAD_SIGN",
    "BUILDING_PART_DECORATIVE_ROPE_FENCE", "BUILDING_PART_DECORATIVE_ROSE_BUSH", "BUILDING_PART_DECORATIVE_ROSE_PERGOLA",
    "BUILDING_PART_DECORATIVE_SHEEP_STATUE", "BUILDING_PART_DECORATIVE_SIMPLE_BENCH",
    "BUILDING_PART_DECORATIVE_SIMPLE_TREE_PLANTER", "BUILDING_PART_DECORATIVE_SMALL_FONT",
    "BUILDING_PART_DECORATIVE_SQUARE_PRUNED_HEDGE", "BUILDING_PART_DECORATIVE_STERN_BENCH",
    "BUILDING_PART_DECORATIVE_STERN_CHAIR", "BUILDING_PART_DECORATIVE_TALL_BANNER",
    "BUILDING_PART_DECORATIVE_TALL_PRUNED_HEDGE", "BUILDING_PART_DECORATIVE_TERRACOTTA_BEECH_PLANTER",
    "BUILDING_PART_DECORATIVE_TERRACOTTA_BENCH", "BUILDING_PART_DECORATIVE_TERRACOTTA_FLOWER_VASE",
    "BUILDING_PART_DECORATIVE_TOWERING_PRUNED_HEDGE", "BUILDING_PART_DECORATIVE_TWIN_LANTERN_POST",
    "BUILDING_PART_DECORATIVE_TWIN_TORCH_POST", "BUILDING_PART_DECORATIVE_WALL_BANNER",
    "BUILDING_PART_DECORATIVE_WALL_FOUNTAIN", "BUILDING_PART_DECORATIVE_WALL_TORCH",
    "BUILDING_PART_DECORATIVE_WOODEN_TORCH_STAND", "BUILDING_PART_DECORATIVE_YOUNG_OAK_PLANTER",
}
local EXTRA_CANDIDATES = {
    "BUILDING_PART_VILLAGE_FENCE_ELEGANT_FENCE", "BUILDING_PART_VILLAGE_FENCE_GRACEFUL_FENCE",
    "BUILDING_PART_VILLAGE_FENCE_HEDGE", "BUILDING_PART_VILLAGE_FENCE_STONE_FENCE",
    "BUILDING_PART_VILLAGE_FENCE_WATTLE_FENCE", "BUILDING_PART_VILLAGE_FENCE_WOODEN_FENCE",
    "BUILDING_PART_VILLAGE_FORTIFICATIONS_CITY_WALL", "BUILDING_PART_VILLAGE_FORTIFICATIONS_FIELDSTONE_WALL",
    "BUILDING_PART_VILLAGE_FORTIFICATIONS_HEARTWOOD_WALL", "BUILDING_PART_VILLAGE_FORTIFICATIONS_VILLAGE_WALL",
    "BUILDING_PART_HEARTWOOD_GATE", "BUILDING_PART_VILLAGE_FENCE_ELEGANT_GATEWAY",
    "BUILDING_PART_VILLAGE_FENCE_GRACEFUL_GATEWAY", "BUILDING_PART_VILLAGE_FENCE_STONE_FENCE_GATE",
    "BUILDING_PART_VILLAGE_FENCE_WATTLE_FENCE_GATE", "BUILDING_PART_VILLAGE_FENCE_WOODEN_FENCE_GATE",
    "BUILDING_PART_VILLAGE_FORTIFICATIONS_CITY_GATEHOUSE",
    "BUILDING_PART_VILLAGE_FORTIFICATIONS_FIELDSTONE_GATEHOUSE",
    "BUILDING_PART_VILLAGE_FORTIFICATIONS_VILLAGE_GATEHOUSE", "BUILDING_PART_CITY_MARKET_CITY_BELFRY_ENTRANCE",
    "BUILDING_PART_CITY_MARKET_CITY_BELFRY_GATE", "BUILDING_PART_CITY_MARKET_MARKET_HALL_ENTRANCE",
    "BUILDING_PART_ELEGANT_CANOPY_GATE", "BUILDING_PART_ELEGANT_TAVERN_ENTRANCE", "BUILDING_PART_ELEGANT_TAVERN_GATE",
    "BUILDING_PART_ELEGANT_TAVERN_GATE_LEFT_SIDED", "BUILDING_PART_ELEGANT_TAVERN_GATE_RIGHT_SIDED",
    "BUILDING_PART_MANOR_HOUSE_ELEGANT_MANOR_ENTRANCE_ELEVATED",
    "BUILDING_PART_MANOR_HOUSE_ELEGANT_MANOR_ENTRANCE_SIMPLE", "BUILDING_PART_MANOR_HOUSE_LARGE_MANOR_ENTRANCE",
    "BUILDING_PART_MANOR_HOUSE_MANOR_GATE_SHORT", "BUILDING_PART_MANOR_HOUSE_MANOR_GATE_STONE",
    "BUILDING_PART_MANOR_HOUSE_MANOR_GATE_TALL", "BUILDING_PART_MANOR_HOUSE_SIMPLE_MANOR_ENTRANCE",
    "BUILDING_PART_MANOR_HOUSE_SIMPLE_STONE_ENTRANCE", "BUILDING_PART_TAVERN_SIMPLE_TAVERN_ENTRANCE",
    "BUILDING_PART_TAVERN_THATCHED_CANOPY_ENTRANCE", "BUILDING_PART_TAVERN_WELCOMING_ENTRANCE",
}
local decorationParts = nil
local function getDecorationParts()
    if decorationParts then return decorationParts end
    decorationParts = {}
    local missing = {}
    local all = {}
    for _, id in ipairs(DECORATION_CANDIDATES) do all[#all + 1] = id end
    for _, id in ipairs(EXTRA_CANDIDATES) do all[#all + 1] = id end
    for _, id in ipairs(all) do
        local ok, a = pcall(function() return foundation.findAsset(id) end)
        if ok and a then decorationParts[#decorationParts + 1] = id else missing[#missing + 1] = id end
    end
    fes:log("[FES] decorations: " .. #decorationParts .. " of " .. #all .. " parts found (" .. #DECORATION_CANDIDATES .. " decorations + " .. #EXTRA_CANDIDATES .. " walls, gates and doors)")
    if #missing > 0 then fes:logWarning("[FES] decorations NOT FOUND, skipped: " .. table.concat(missing, ", ")) end
    return decorationParts
end
local function registerBuilding(def)
    def.BuildingType = BUILD_TAB -- every building of the mod goes to the same tab, whatever its own definition says
    for k, v in pairs(DECORATION_FLAGS) do def[k] = v end
    local parts = {}
    local hasLantern = false
    for _, p in ipairs(def.AssetBuildingPartList or {}) do
        parts[#parts + 1] = p
        if p == WALL_LANTERN then hasLantern = true end
    end
    if not hasLantern then parts[#parts + 1] = WALL_LANTERN end -- once per building, whether or not the building lists it itself
    for _, p in ipairs(getDecorationParts()) do parts[#parts + 1] = p end
    def.AssetBuildingPartList = parts
    fes:registerAsset(def)
end

local PILE_FILE = "models/GranaryA04.fbx"
local layouts = {}
for i, kind in ipairs({ "CRATES", "BARREL", "BASKET", "FLOUR", "BOAR", "UNSTACK", "CHEESE", "RACK", "SMALL BASKET" }) do
    local id = "FES_PILE_" .. kind:gsub(" ", "_")
    fes:registerAssetId(PILE_FILE .. "/Prefab/A04Distribution/A04_" .. kind:gsub(" ", "_"), id)
    fes:registerPrefabComponent(id, { DataType = "COMP_RESOURCE_STOCKPILE", ResourceStockpileVisualMode = "WAREHOUSE_SPAWN",
        DefaultResourceVisual = "PREFAB_RESOURCE_VISUAL_CRATE" })
    layouts[i] = { ResourceLayoutType = kind, ResourceStockpile = id }
end
fes:registerAssetProcessor(PILE_FILE, { DataType = "BUILDING_ASSET_PROCESSOR" })
fes:registerAsset({ DataType = "RESOURCE_LAYOUT_SETUP", Id = "FES_LAYOUT", DefaultStockpile = "FES_PILE_CRATES",
    SlotLayoutList = layouts })
fes:registerAsset({ DataType = "INTERACTIVE_LOCATION_SETUP", Id = "FES_WAIT", PurposeList = { "WAITING_FOR_WORK" } })

-- Both buildings are unlocked by the game's own Storage Improvement advance: the building is added to that advance's action list, so the
-- "New Buildings Available!" panel and the "Will unlock" list show it next to the game's own buildings.
local ADV = { STORAGE_IMPROVEMENT = "UNLOCKABLE_COMMON_STORAGE_IMPROVEMENT" }
local function triggersOf(advanceKeys)
    local t = {}
    for _, key in ipairs(advanceKeys) do t[#t + 1] = { id = ADV[key] } end
    return t
end
local function autoUnlock(unlockId, buildingId, partIds, triggers)
    local n, names = 0, ""
    for _, t in ipairs(triggers) do
        local ok, found = pcall(function() return foundation.findAsset(t.id) end)
        if ok and found then
            n = n + 1
            names = names .. (names == "" and "" or ", ") .. t.id
            local action = { DataType = "GAME_ACTION_UNLOCK_BUILDING_LIST", BuildingProgressData = {
                AssetBuildingList = { buildingId },
                AdditionalBuildingUnlockList = { { DataType = "PROGRESS_UNLOCK_BUILDING_PART", OwnerBuilding = buildingId,
                    AssetBuildingPartList = partIds } } } }
            fes:overrideAsset({ Id = t.id, ActionList = { Action = "APPEND", action } })
        else
            fes:logWarning("[FES] auto-unlock: trigger " .. t.id .. " NOT FOUND, skipped (" .. buildingId .. ")")
        end
    end
    if n == 0 then
        fes:overrideAsset({ Id = "PROGRESS_TIER_COMMON_T1", UnlockableList = { Action = "APPEND", unlockId } })
        fes:logWarning("[FES] auto-unlock: no trigger found, " .. buildingId .. " unlocked from the start")
    else
        fes:log("[FES] auto-unlock: " .. buildingId .. " appears with: " .. names)
    end
end
local EXTRA_TOOLS = 2
local function costOf(kind)
    local needed, upkeep
    if kind == "warehouse" then
        needed = { { Resource = "STONE", Quantity = 10 }, { Resource = "PLANK", Quantity = 15 }, { Resource = "TOOL", Quantity = EXTRA_TOOLS } }
        upkeep = 2
    else
        needed = { { Resource = "STONE", Quantity = 5 }, { Resource = "WOOD", Quantity = 15 }, { Resource = "TOOL", Quantity = EXTRA_TOOLS } }
        upkeep = 1
    end
    return { ResourceNeededList = { { Collection = needed } },
             BuildRightTaxes = { Collection = { { Resource = "GOLD_COINS", Quantity = 10 } } },
             UpkeepCost = { Collection = { { Resource = "GOLD_COINS", Quantity = upkeep } } } }
end

-- Walkable inside (0.1.2): villagers enter each part through its door. One NAVIGABLE_PRIVATE polygon per part (floor, it contains every
-- slot), joined to the outside by the PATH_A nodes of the model, and a COLLIDER mesh with the PLATFORM flag so they walk on the planks.
-- Polygon X has the opposite sign of the FBX X.
-- Entrances: Warehouse A at the back, where its gate is drawn open; Warehouse C through its open front; the others at their front door.
do
    local PARTS = {
        { key = "A", file = "RSWH_A", slots = 8, workers = 4, width = 12.0, depth = 9.95,
          floor = { { 5.3, -4.3 }, { -5.3, -4.3 }, { -5.3, 4.3 }, { 5.3, 4.3 } } },
        { key = "B", file = "RSWH_B", slots = 4, workers = 4, width = 20.08, depth = 5.86,
          floor = { { 9.6, 2.65 }, { -9.6, 2.65 }, { -9.6, 1 }, { -8.67, 1 }, { -8.67, -0.9 }, { -6.77, -0.9 }, { -6.77, 1 }, { -4.33, 1 }, { -4.33, -0.9 }, { -2.43, -0.9 }, { -2.43, 1 }, { 0.01, 1 }, { 0.01, -0.9 }, { 1.91, -0.9 }, { 1.91, 1 }, { 4.35, 1 }, { 4.35, -0.9 }, { 6.25, -0.9 }, { 6.25, 1 }, { 7.6, 1 }, { 7.6, -2.3 }, { 9.6, -2.3 } } },
        { key = "C", file = "RSWH_C", slots = 2, workers = 2, width = 11.4, depth = 5.86,
          floor = { { 5.25, 2.65 }, { -5.25, 2.65 }, { -5.25, 1 }, { -4.33, 1 }, { -4.33, -0.9 }, { -2.43, -0.9 }, { -2.43, 1 }, { 0.01, 1 }, { 0.01, -0.9 }, { 1.91, -0.9 }, { 1.91, 1 }, { 3.3, 1 }, { 3.3, -2.3 }, { 5.25, -2.3 } } },
    }
    local matLayouts = {}
    for i, l in ipairs(layouts) do matLayouts[i] = l end
    local POS_FILE = "models/RSPositions.fbx"
    for _, kind in ipairs({ "TRUNKS", "PLANKS", "STONES", "POLISHSTONE" }) do
        local pid = "FES_MAT_PILE_" .. kind
        fes:registerAssetId(POS_FILE .. "/Prefab/RSMaterialPositions/RS_" .. kind, pid)
        fes:registerPrefabComponent(pid, { DataType = "COMP_RESOURCE_STOCKPILE", ResourceStockpileVisualMode = "WAREHOUSE_SPAWN",
            DefaultResourceVisual = "PREFAB_RESOURCE_VISUAL_CRATE" })
        matLayouts[#matLayouts + 1] = { ResourceLayoutType = kind, ResourceStockpile = pid }
    end
    fes:registerAssetProcessor(POS_FILE, { DataType = "BUILDING_ASSET_PROCESSOR" })
    fes:registerAsset({ DataType = "RESOURCE_LAYOUT_SETUP", Id = "FES_MAT_LAYOUT", DefaultStockpile = "FES_PILE_CRATES",
        SlotLayoutList = matLayouts })

    local partIds, required = {}, {}
    for _, p in ipairs(PARTS) do
        local id = "FES_WH_" .. p.key
        local prefix = "W" .. p.key
        local file = "models/" .. p.file .. ".fbx"
        local path = file .. "/Prefab/Warehouse" .. p.key .. "Part"
        local root = id .. "_PREFAB"
        fes:registerAssetId(path, root)
        fes:registerAssetProcessor(file, { DataType = "BUILDING_ASSET_PROCESSOR" })
        fes:configurePrefabFlagList(path, { "PLATFORM" })
        local slots = {}
        for n = 1, p.slots do
            local loc = id .. "_SLOT_" .. n
            fes:registerAssetId(path .. "/" .. prefix .. "_Stock_" .. n, loc)
            slots[n] = { WarehouseSlotLocator = loc, ResourceLayoutSetup = "FES_MAT_LAYOUT",
                         MinDistanceToReachResource = (n > 4) and 4 or 2 } -- 2 like the game's warehouse; 5 to 8 are upstairs
        end
        for n = 1, p.workers do
            local wait = id .. "_WAIT_" .. n
            fes:registerAssetId(path .. "/" .. prefix .. "Wait" .. n, wait)
            fes:registerPrefabComponent(wait, { DataType = "COMP_INTERACTIVE_LOCATION",
                InteractiveLocationSetup = "FES_WAIT", Privacy = "BUILDING" })
        end
        fes:registerPrefabComponent(root, { DataType = "COMP_WAREHOUSE_SETUPER", WarehouseSlotSetupList = slots })
        fes:registerAsset({
            DataType = "BUILDING_FUNCTION_WORKER_CAPACITY_EXTENDER", Id = id .. "_WORKER", Name = "FES_WH_WORKER_NAME",
            Description = "DESC_WORKER_CAPACITY_EXTENDER", WorkerCapacity = p.workers,
            DescriptionControlString = "FES_WH_WORKER_LABEL",
        })
        fes:registerAsset({
            DataType = "BUILDING_PART", Id = id .. "_PART", Name = id .. "_NAME", Description = "FES_WAREHOUSE_DESC",
            AssetBuildingFunction = id .. "_WORKER", Category = "RESOURCE_DEPOT", IsOnlyAttached = false,
            HasMaximumInstancePerBuilding = false,
            Cost = costOf("warehouse"),
            ConstructorData = { DataType = "BUILDING_CONSTRUCTOR_DEFAULT", CoreObjectPrefab = root },
            BuildingZone = { ZoneEntryList = {
                { Polygon = polygon.createRectangle({ p.width, p.depth }), Type = { DEFAULT = true } },
                { Polygon = p.floor, Type = { NAVIGABLE_PRIVATE = true } },
                { Polygon = polygon.createRectangle({ p.width + 0.6, p.depth + 0.85 }), Type = { GRASS_CLEAR = true } } } }
        })
        partIds[#partIds + 1] = id .. "_PART"
        required[#required + 1] = { DataType = "MONUMENT_REQUIRED_PART_PAIR", Min = 0, Max = 0,
            OptionalSpecificBuildingPart = id .. "_PART" }
    end
    fes:registerAsset({
        DataType = "BUILDING_FUNCTION_WAREHOUSE", Id = "FES_WAREHOUSE_FUNCTION", Name = "FES_WAREHOUSE_NAME",
        Description = "FES_WAREHOUSE_DESC", WorkerCapacity = 0, SocketCount = 14, SocketCapacity = 100,
        AllowedResourceTypeList = { { ResourceType = "RESOURCE", ShowInDescription = true },
            { ResourceType = "MATERIAL", ShowInDescription = true }, { ResourceType = "GOODS", ShowInDescription = true },
            { ResourceType = "LUXURY_GOODS", ShowInDescription = true } },
        DefaultResourceVisual = "PREFAB_RESOURCE_VISUAL_CRATE",
        RelatedJob = { Job = "JOB_TRANSPORTER", Behavior = "BEHAVIOR_TRANSPORTER" }
    })
    registerBuilding({
        DataType = "BUILDING", Id = "FES_WAREHOUSE", Name = "FES_WAREHOUSE_NAME", Description = "FES_WAREHOUSE_DESC",
        BuildingType = BUILDING_TYPE.LOGISTICS, AssetCoreBuildingPart = partIds[1], AssetBuildingFunction = "FES_WAREHOUSE_FUNCTION",
        AssetBuildingPartList = partIds, RequiredPartList = required, IsDestructible = true, IsEditable = true,
        IsClearTrees = true, IsPartsDestructible = true, IsPickingEnabled = true, IsManuallyUnlocked = true
    })
    fes:registerAsset({
        DataType = "UNLOCKABLE", Id = "FES_WAREHOUSE_UNLOCK", Name = "FES_WAREHOUSE_NAME", Description = "FES_WAREHOUSE_DESC",
        DataCost = { DataInfluenceCostList = {}, ResourceCollection = { { Resource = "GOLD_COINS", Quantity = 1 } } },
        PrerequisiteUnlockableList = {},
        ActionList = { { DataType = "GAME_ACTION_UNLOCK_BUILDING_LIST", BuildingProgressData = {
            AssetBuildingList = { "FES_WAREHOUSE" },
            AdditionalBuildingUnlockList = { { DataType = "PROGRESS_UNLOCK_BUILDING_PART", OwnerBuilding = "FES_WAREHOUSE",
                AssetBuildingPartList = partIds } } } } }
    })
    autoUnlock("FES_WAREHOUSE_UNLOCK", "FES_WAREHOUSE", partIds, triggersOf({ "STORAGE_IMPROVEMENT" }))
    fes:log("[FES] extended warehouse A+B+C registered")
end

do
    local PARTS = {
        { key = "A", file = "RSGR_A", prefab = "GranaryAPart", slots = { "StockL", "StockR", "StockLoft", "StockRear" },
          waits = { "RSLWait1", "RSLWait2", "RSLWait3", "RSLWait4" }, reach = { 3.5, 3.5, 5.0, 5.0 },
          zone = { 8.9, 6.9 }, grass = { 9.2, 7.5 },
          floor = { { 4, -2.9 }, { -4, -2.9 }, { -4, 3.3 }, { 4, 3.3 } } },
        { key = "B", file = "RSGR_B", prefab = "GranaryBPart", slots = { "B_Stock_1", "B_Stock_2" }, waits = { "BWait1", "BWait2" },
          reach = { 2, 2 }, zone = { 13.15, 4.99 }, grass = { 13.6, 5.74 },
          floor = { { 6.2, 2.35 }, { 4.3, 2.35 }, { 4.3, -0.5 }, { 3, -0.5 }, { 3, 1.1 }, { 1.1, 1.1 }, { 1.1, -0.5 }, { -1.1, -0.5 }, { -1.1, 1.1 }, { -3, 1.1 }, { -3, -0.5 }, { -3.9, -0.5 }, { -3.9, -2.3 }, { 6.2, -2.3 } } },
        { key = "C", file = "RSGR_C", prefab = "GranaryCPart", slots = { "C_Stock_1" }, waits = { "CWait1" },
          reach = { 2 }, zone = { 6.32, 4.94 }, grass = { 6.77, 5.69 },
          -- the stairs belong to the zone: otherwise the ground under them is walkable and villagers cut across them
          outline = { { 3.16, 6 }, { 0.85, 6 }, { 0.85, 2.47 }, { -3.16, 2.47 }, { -3.16, -2.47 }, { 3.16, -2.47 } },
          floor = { { 2.9, -2.2 }, { -2.9, -2.2 }, { -2.9, 2.2 }, { 2.9, 2.2 } } },
    }
    local partIds, required = {}, {}
    local totalSlots = 0
    for _, p in ipairs(PARTS) do
        local id = "FES_GR_" .. p.key
        local file = "models/" .. p.file .. ".fbx"
        local path = file .. "/Prefab/" .. p.prefab
        local root = id .. "_PREFAB"
        fes:registerAssetId(path, root)
        fes:registerAssetProcessor(file, { DataType = "BUILDING_ASSET_PROCESSOR" })
        fes:configurePrefabFlagList(path, { "PLATFORM" })
        local slots = {}
        for n = 1, #p.slots do
            local loc, wait = id .. "_SLOT_" .. n, id .. "_WAIT_" .. n
            fes:registerAssetId(path .. "/" .. p.slots[n], loc)
            fes:registerAssetId(path .. "/" .. p.waits[n], wait)
            fes:registerPrefabComponent(wait, { DataType = "COMP_INTERACTIVE_LOCATION",
                InteractiveLocationSetup = "FES_WAIT", Privacy = "BUILDING" })
            slots[n] = { WarehouseSlotLocator = loc, ResourceLayoutSetup = "FES_LAYOUT", MinDistanceToReachResource = p.reach[n] }
        end
        totalSlots = totalSlots + #p.slots
        fes:registerPrefabComponent(root, { DataType = "COMP_WAREHOUSE_SETUPER", WarehouseSlotSetupList = slots })
        fes:registerAsset({
            DataType = "BUILDING_FUNCTION_WORKER_CAPACITY_EXTENDER", Id = id .. "_WORKER", Name = "FES_GR_WORKER_NAME",
            Description = "DESC_WORKER_CAPACITY_EXTENDER", WorkerCapacity = #p.slots,
            DescriptionControlString = "FES_GR_WORKER_LABEL",
        })
        fes:registerAsset({
            DataType = "BUILDING_PART", Id = id .. "_PART", Name = id .. "_NAME", Description = "FES_GRANARY_DESC",
            AssetBuildingFunction = id .. "_WORKER", Category = "RESOURCE_DEPOT", IsOnlyAttached = false,
            HasMaximumInstancePerBuilding = false,
            Cost = costOf("granary"),
            ConstructorData = { DataType = "BUILDING_CONSTRUCTOR_DEFAULT", CoreObjectPrefab = root },
            BuildingZone = { ZoneEntryList = {
                { Polygon = p.outline or polygon.createRectangle(p.zone), Type = { DEFAULT = true } },
                { Polygon = p.floor, Type = { NAVIGABLE_PRIVATE = true } },
                { Polygon = polygon.createRectangle(p.grass), Type = { GRASS_CLEAR = true } } } }
        })
        partIds[#partIds + 1] = id .. "_PART"
        required[#required + 1] = { DataType = "MONUMENT_REQUIRED_PART_PAIR", Min = 0, Max = 0,
            OptionalSpecificBuildingPart = id .. "_PART" }
    end
    local allowed = {}
    for i, t in ipairs({ "FOOD", "FOOD_ADVANCED", "RESOURCE_FOOD", "LUXURY_FOOD", "TAVERN_DRINK" }) do
        allowed[i] = { ResourceType = t, ShowInDescription = true }
    end
    fes:registerAsset({
        DataType = "BUILDING_FUNCTION_WAREHOUSE", Id = "FES_GRANARY_FUNCTION", Name = "FES_GRANARY_NAME",
        Description = "FES_GRANARY_DESC", WorkerCapacity = 0, SocketCount = totalSlots, SocketCapacity = 100,
        AllowedResourceTypeList = allowed,
        DefaultResourceVisual = "PREFAB_RESOURCE_VISUAL_CRATE",
        RelatedJob = { Job = "JOB_TRANSPORTER", Behavior = "BEHAVIOR_TRANSPORTER" }
    })
    registerBuilding({
        DataType = "BUILDING", Id = "FES_GRANARY", Name = "FES_GRANARY_NAME", Description = "FES_GRANARY_DESC",
        BuildingType = BUILDING_TYPE.LOGISTICS, AssetCoreBuildingPart = partIds[1], AssetBuildingFunction = "FES_GRANARY_FUNCTION",
        AssetBuildingPartList = partIds, RequiredPartList = required, IsDestructible = true, IsEditable = true,
        IsClearTrees = true, IsPartsDestructible = true, IsPickingEnabled = true, IsManuallyUnlocked = true
    })
    fes:registerAsset({
        DataType = "UNLOCKABLE", Id = "FES_GRANARY_UNLOCK", Name = "FES_GRANARY_NAME", Description = "FES_GRANARY_DESC",
        DataCost = { DataInfluenceCostList = {}, ResourceCollection = { { Resource = "GOLD_COINS", Quantity = 1 } } },
        PrerequisiteUnlockableList = {},
        ActionList = { { DataType = "GAME_ACTION_UNLOCK_BUILDING_LIST", BuildingProgressData = {
            AssetBuildingList = { "FES_GRANARY" },
            AdditionalBuildingUnlockList = { { DataType = "PROGRESS_UNLOCK_BUILDING_PART", OwnerBuilding = "FES_GRANARY",
                AssetBuildingPartList = partIds } } } } }
    })
    autoUnlock("FES_GRANARY_UNLOCK", "FES_GRANARY", partIds, triggersOf({ "STORAGE_IMPROVEMENT" }))
    fes:log("[FES] extended granary A+B+C registered (" .. totalSlots .. " slots in total)")
end
