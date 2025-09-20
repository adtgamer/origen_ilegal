Config.Drugs = {}

Config.SellDistance = 3.5 -- Distancia para vender

Config.EnableDrugsSellSistem = true -- Enable the drug selling system.

--@ Price = {min, max} Max = Maximum drugs that can be sold at once Chance = Probability of the drug being sold
--@ Max = Maximum drugs that can be sold at once
--@ Chance = Probability of the drug being sold (The lower this number, the harder it is to sell)
--@ BlackMoney = true/false - If true, it will give black money for the sale; otherwise, it's in cash
Config.Drugs.Sell = {
    ["packaged_weed"] = { Price = {70, 120}, Max = 5, Chance = 80, BlackMoney = false },
    ["cocaine_bag"] = { Price = {70, 120}, Max = 3, Chance = 80, BlackMoney = false },
    ["meth_bag"] = { Price = {70, 120}, Max = 2, Chance = 80, BlackMoney = false },
}

Config.Drugs.TerritoriesVeriation = {
    enable = false, --? Enables price variation in territories.
    ownTerritoryMultiplier = 0.5,  --? Multiplier for price in own territory
    enemyTerritoryMultiplier = 1.5, --? Multiplier for price in enemy territory
}

--- Configuration table for the experience system related to drugs.
--- @table ExperiencieSystem
--- @field enable boolean Whether the experience system is enabled or not.
--- @field type string The type of drug. (maria, coca, meta)
--- @field min number The minimum amount of experience gained when sell the drug.
--- @field max number The maximum amount of experience gained when sell the drug.
Config.ExperiencieSystem = {
    enable = true,
    ['packaged_weed'] = {type = 'maria', min = 1, max = 2},
    ['cocaine_bag'] = {type = 'coca', min = 1, max = 2},
    ['meth_bag'] = {type = 'meta', min = 1, max = 2},
}

Config.Drugs.SellMinCops = 0

Config.BlacklistNPC = {
    enable = true,
    models = {
        [1631478380] = true,
    },
}