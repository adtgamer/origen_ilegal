local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = {}
Config = L0_1
L0_1 = {}
Internal = L0_1
L0_1 = {}
Custom = L0_1
L0_1 = {}
Framework = L0_1
L0_1 = IsDuplicityVersion
L0_1 = L0_1()
L1_1 = GetCurrentResourceName
L1_1 = L1_1()
L2_1 = GetResourceMetadata
L3_1 = L1_1
L4_1 = "version"
L5_1 = 0
L2_1 = L2_1(L3_1, L4_1, L5_1)
if not L2_1 then
  L2_1 = "1.0.0"
end
L3_1 = {}
L4_1 = {}
L5_1 = "qb-core"
L6_1 = "es_extended"
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.framework = L4_1
L4_1 = {}
L5_1 = "qb-clothing"
L6_1 = "illenium-appearance"
L7_1 = "vms_clothestore"
L8_1 = "crm-appearance"
L9_1 = "esx_clotheshop"
L10_1 = "codem-appearance", "0r-clothing"
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1
L4_1[4] = L8_1
L4_1[5] = L9_1
L4_1[6] = L10_1
L3_1.clothing = L4_1
L4_1 = {}
L5_1 = "qb-phone"
L6_1 = "qs-smartphone"
L7_1 = "qs-smartphone-pro"
L8_1 = "lb-phone"
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1
L4_1[4] = L8_1
L3_1.phone = L4_1
L4_1 = {}
L5_1 = "ox_inventory"
L6_1 = "qs-inventory"
L7_1 = "origen_inventory"
L8_1 = "codem-inventory"
L9_1 = "qb-inventory"
L10_1 = "core_inventory"
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1
L4_1[4] = L8_1
L4_1[5] = L9_1
L4_1[6] = L10_1
L3_1.inventory = L4_1
L4_1 = {}
L5_1 = "myFuel"
L6_1 = "LegacyFuel", "cdn-fuel"
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.fuel = L4_1
function L4_1(A0_2)
  local state = GetResourceState(A0_2)
  -- Consider both 'starting' and 'started' as available
  return state == "started" or state == "starting"
end
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L4_1
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      return L6_2
    end
  end
  L1_2 = nil
  return L1_2
end
L6_1 = {}
L7_1 = pairs
L8_1 = L3_1
L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
  L13_1 = L5_1
  L14_1 = L12_1
  L13_1 = L13_1(L14_1)
  L6_1[L11_1] = L13_1
end
L7_1 = L6_1.framework
if "es_extended" == L7_1 then
  L7_1 = "esx"
  if L7_1 then
    goto lbl_90
  end
end
L7_1 = L6_1.framework
::lbl_90::
L6_1.framework = L7_1
L7_1 = L6_1.framework
if not L7_1 then
  L7_1 = "^1No framework resource found"
end
L6_1.framework = L7_1
L7_1 = L6_1.clothing
if not L7_1 then
  L7_1 = "^1No clothing resource found | You can set your own clothing resource in config/framework.lua"
end
L6_1.clothing = L7_1
L7_1 = L6_1.inventory
if not L7_1 then
  L7_1 = "^1No inventory resource found | You can set your own inventory resource in config/framework.lua"
end
L6_1.inventory = L7_1
L7_1 = L6_1.phone
if not L7_1 then
  L7_1 = "^3No phone resource found"
end
L6_1.phone = L7_1
L7_1 = L6_1.fuel
if not L7_1 then
  L7_1 = "^3No fuel resource found | Configure your own fuel function in custom/client/garage.lua in function Custom.SetFuel"
end
L6_1.fuel = L7_1
do
  -- Prefer explicit Config.Clothes / Config.Fuel if set and running
  if type(Config.Clothes) == "string" then
    local s = GetResourceState(Config.Clothes)
    if s == "started" or s == "starting" then
      L6_1.clothing = Config.Clothes
    end
  end
  if type(Config.Fuel) == "string" then
    local s = GetResourceState(Config.Fuel)
    if s == "started" or s == "starting" then
      L6_1.fuel = Config.Fuel
    end
  end
end
L7_1 = Config
L8_1 = L6_1.framework
L7_1.Framework = L8_1
L7_1 = Config
L8_1 = L6_1.inventory
L7_1.Inventory = L8_1
L7_1 = Config
L8_1 = L6_1.clothing
L7_1.Clothes = L8_1
L7_1 = Config
L8_1 = L6_1.phone
L7_1.Phone = L8_1
L7_1 = Config
L8_1 = L6_1.fuel
L7_1.Fuel = L8_1
newQBInventory = false
L7_1 = Config
if "qb-inventory" == L7_1 then
  L7_1 = GetResourceMetadata
  L8_1 = "qb-inventory"
  L9_1 = "version"
  L10_1 = 0
  L7_1 = L7_1(L8_1, L9_1, L10_1)
  -- Guard: if no metadata, treat version as 0
  if type(L7_1) ~= "string" then
    L7_1 = "0"
  end
  L8_1 = tonumber
  L9_1 = string
  L9_1 = L9_1.match
  L10_1 = L7_1
  L11_1 = "%d+%.?%d*"
  L9_1, L10_1, L11_1, L12_1, L13_1, L14_1 = L9_1(L10_1, L11_1)
  L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1)
  L7_1 = L8_1
  L8_1 = tonumber
  L9_1 = L7_1
  L8_1 = L8_1(L9_1)
  if L8_1 and L8_1 >= 2.0 then
    newQBInventory = true
  end
end
L7_1 = Config
L7_1 = L7_1.Framework
if "qb-core" == L7_1 then
  L7_1 = exports
  L7_1 = L7_1["qb-core"]
  L8_1 = L7_1
  L7_1 = L7_1.GetCoreObject
  L7_1 = L7_1(L8_1)
  Framework = L7_1
else
  L7_1 = Config
  L7_1 = L7_1.Framework
  if "esx" == L7_1 then
    L7_1 = exports
    L7_1 = L7_1.es_extended
    L8_1 = L7_1
    L7_1 = L7_1.getSharedObject
    L7_1 = L7_1(L8_1)
    Framework = L7_1
  end
end
function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Config
  L1_2 = L1_2.Debug
  if L1_2 then
    L1_2 = print
    L2_2 = "[^2Origen Debug^7] "
    L3_2 = A0_2
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
  end
end
debugPrint = L7_1
if L0_1 then
  L7_1 = {}
  function L8_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = A0_2.source
    if not L1_2 then
      L1_2 = A0_2.PlayerData
      L1_2 = L1_2.source
    end
    L2_2 = A0_2.identifier
    if not L2_2 then
      L2_2 = A0_2.PlayerData
      L2_2 = L2_2.citizenid
    end
    L3_2 = L7_1
    L3_2 = L3_2[L1_2]
    if L3_2 then
      L3_2 = L7_1
      L3_2 = L3_2[L1_2]
      return L3_2
    end
    L3_2 = GetPlayerPhone
    L4_2 = L1_2
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L7_1
    L4_2[L1_2] = L3_2
    return L3_2
  end
  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = Config
    L1_2 = L1_2.Framework
    if "qb-core" == L1_2 then
      L1_2 = Framework
      L1_2 = L1_2.Functions
      L1_2 = L1_2.GetPlayer
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      while not L1_2 do
        L2_2 = Wait
        L3_2 = 1000
        L2_2(L3_2)
        L2_2 = Framework
        L2_2 = L2_2.Functions
        L2_2 = L2_2.GetPlayer
        L3_2 = A0_2
        L2_2 = L2_2(L3_2)
        L1_2 = L2_2
      end
      L2_2 = L1_2.PlayerData
      L3_2 = L8_1
      L4_2 = L1_2
      L3_2 = L3_2(L4_2)
      L2_2.phone = L3_2
      return L1_2
    else
      L1_2 = Config
      L1_2 = L1_2.Framework
      if "esx" == L1_2 then
        L1_2 = INTERNAL_QBCORE_PLAYER_TO_ESX_PLAYER
        L2_2 = Framework
        L2_2 = L2_2.GetPlayerFromId
        L3_2 = A0_2
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        L1_2 = L1_2(L2_2, L3_2, L4_2)
        while not L1_2 do
          L2_2 = Wait
          L3_2 = 1000
          L2_2(L3_2)
          L2_2 = INTERNAL_QBCORE_PLAYER_TO_ESX_PLAYER
          L3_2 = Framework
          L3_2 = L3_2.GetPlayerFromId
          L4_2 = A0_2
          L3_2, L4_2 = L3_2(L4_2)
          L2_2 = L2_2(L3_2, L4_2)
          L1_2 = L2_2
        end
        L2_2 = L1_2.PlayerData
        L3_2 = L8_1
        L4_2 = L1_2
        L3_2 = L3_2(L4_2)
        L2_2.phone = L3_2
        return L1_2
      end
    end
  end
  FW_GetPlayer = L9_1
  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = Config
    L1_2 = L1_2.Framework
    if "qb-core" == L1_2 then
      L1_2 = Framework
      L1_2 = L1_2.Functions
      L1_2 = L1_2.GetPlayerByCitizenId
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = L1_2.PlayerData
        L3_2 = L8_1
        L4_2 = L1_2
        L3_2 = L3_2(L4_2)
        L2_2.phone = L3_2
      end
      return L1_2
    else
      L1_2 = Config
      L1_2 = L1_2.Framework
      if "esx" == L1_2 then
        L1_2 = INTERNAL_QBCORE_PLAYER_TO_ESX_PLAYER
        L2_2 = Framework
        L2_2 = L2_2.GetPlayerFromIdentifier
        L3_2 = A0_2
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        L1_2 = L1_2(L2_2, L3_2, L4_2)
        if L1_2 then
          L2_2 = L1_2.PlayerData
          L3_2 = L8_1
          L4_2 = L1_2
          L3_2 = L3_2(L4_2)
          L2_2.phone = L3_2
        end
        return L1_2
      end
    end
  end
  FW_GetPlayerFromCitizenid = L9_1
  function L9_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    if A0_2 then
      L1_2 = {}
      L2_2 = A0_2.source
      L1_2.source = L2_2
      function L2_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3
        L3_3 = A0_2.addAccountMoney
        L4_3 = A0_3
        L5_3 = A1_3
        L6_3 = A2_3
        L3_3(L4_3, L5_3, L6_3)
      end
      L1_2.addAccountMoney = L2_2
      function L2_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3, L7_3
        L3_3 = RemoveItem
        L4_3 = A0_2
        L5_3 = A0_3
        L6_3 = A1_3
        L7_3 = A2_3
        L3_3(L4_3, L5_3, L6_3, L7_3)
      end
      L1_2.removeInventoryItem = L2_2
      function L2_2(A0_3)
        local L1_3, L2_3
        L1_3 = A0_2.getAccount
        L2_3 = A0_3
        return L1_3(L2_3)
      end
      L1_2.getAccount = L2_2
      function L2_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_2.removeAccountMoney
        L3_3 = A0_3
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      L1_2.removeAccountMoney = L2_2
      L2_2 = {}
      function L3_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_2.set
        L3_3 = A0_3
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      L2_2.Set = L3_2
      function L3_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_2.setMeta
        L3_3 = A0_3
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      L2_2.SetMetaData = L3_2
      function L3_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_2.setJob
        L3_3 = A0_3
        L4_3 = A1_3
        L2_3(L3_3, L4_3)
      end
      L2_2.SetJob = L3_2
      function L3_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3
        L3_3 = A0_2.getMoney
        L3_3 = L3_3()
        if A1_3 <= L3_3 then
          L3_3 = Config
          L3_3 = L3_3.Framework
          if "esx" == L3_3 and "cash" == A0_3 then
            L3_3 = Config
            A0_3 = L3_3.ESXMoneyAccount
          end
          L3_3 = A0_2.removeAccountMoney
          L4_3 = A0_3
          L5_3 = A1_3
          L6_3 = A2_3
          L3_3(L4_3, L5_3, L6_3)
          L3_3 = true
          return L3_3
        else
          L3_3 = false
          return L3_3
        end
      end
      L2_2.RemoveMoney = L3_2
      function L3_2(A0_3)
        local L1_3, L2_3
        L1_3 = A0_2.hasItem
        L2_3 = A0_3
        L1_3 = L1_3(L2_3)
        if L1_3 then
          return L1_3
        else
          L2_3 = false
          return L2_3
        end
      end
      L2_2.GetItemByName = L3_2
      function L3_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3
        L3_3 = Config
        L3_3 = L3_3.Framework
        if "esx" == L3_3 and "cash" == A0_3 then
          L3_3 = Config
          A0_3 = L3_3.ESXMoneyAccount
        end
        L3_3 = A0_2.addAccountMoney
        L4_3 = A0_3
        L5_3 = A1_3
        L6_3 = A2_3
        L3_3(L4_3, L5_3, L6_3)
      end
      L2_2.AddMoney = L3_2
      function L3_2(A0_3, A1_3, A2_3, A3_3)
        local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L4_3 = AddItem
        L5_3 = A0_2
        L6_3 = A0_3
        L7_3 = A1_3
        L8_3 = A2_3
        L9_3 = A3_3
        L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      end
      L2_2.AddItem = L3_2
      L1_2.Functions = L2_2
      L2_2 = {}
      L3_2 = A0_2.identifier
      L2_2.citizenid = L3_2
      L3_2 = Framework
      L3_2 = L3_2.GetIdentifier
      L4_2 = A0_2.source
      L5_2 = "license"
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.license = L3_2
      L3_2 = {}
      L4_2 = A0_2.get
      L5_2 = "firstName"
      L4_2 = L4_2(L5_2)
      L3_2.firstname = L4_2
      L4_2 = A0_2.get
      L5_2 = "lastName"
      L4_2 = L4_2(L5_2)
      L3_2.lastname = L4_2
      L3_2.phone = "XXXXXX"
      L3_2.account = "XXXXXXXXX"
      L4_2 = A0_2.get
      L5_2 = "dateofbirth"
      L4_2 = L4_2(L5_2)
      L3_2.birthdate = L4_2
      L3_2.nationality = "XXXXXXXXX"
      L4_2 = A0_2.get
      L5_2 = "sex"
      L4_2 = L4_2(L5_2)
      if "m" == L4_2 then
        L4_2 = 0
        if L4_2 then
          goto lbl_68
        end
      end
      L4_2 = 1
      ::lbl_68::
      L3_2.gender = L4_2
      L2_2.charinfo = L3_2
      L3_2 = {}
      L4_2 = A0_2.job
      L4_2 = L4_2.name
      L3_2.name = L4_2
      L4_2 = A0_2.job
      L4_2 = L4_2.label
      L3_2.label = L4_2
      L4_2 = {}
      L5_2 = A0_2.job
      L5_2 = L5_2.grade
      L4_2.level = L5_2
      L5_2 = A0_2.job
      L5_2 = L5_2.grade_label
      L4_2.label = L5_2
      L5_2 = A0_2.job
      L5_2 = L5_2.grade_label
      L4_2.name = L5_2
      L3_2.grade = L4_2
      L4_2 = A0_2.job
      L4_2 = L4_2.grade_name
      L4_2 = "boss" == L4_2
      L3_2.isboss = L4_2
      L2_2.job = L3_2
      L3_2 = A0_2.metadata
      L2_2.metadata = L3_2
      L3_2 = A0_2.source
      L2_2.source = L3_2
      L3_2 = A0_2.coords
      L2_2.position = L3_2
      L1_2.PlayerData = L2_2
      return L1_2
    else
      return A0_2
    end
  end
  INTERNAL_QBCORE_PLAYER_TO_ESX_PLAYER = L9_1
  function L9_1(...)
    local L0_2, L1_2
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.CreateUseableItem
      L1_2 = ...
      L0_2(L1_2)
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.RegisterUsableItem
        L1_2 = ...
        L0_2(L1_2)
      end
    end
  end
  FW_CreateUseableItem = L9_1
  function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, ...)
    local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
    L6_2 = Config
    L6_2 = L6_2.Framework
    if "qb-core" == L6_2 then
      L6_2 = Framework
      L6_2 = L6_2.Commands
      L6_2 = L6_2.Add
      L7_2 = A0_2
      L8_2 = A1_2
      L9_2 = A2_2
      L10_2 = A3_2
      L11_2 = A4_2
      L12_2 = A5_2
      L13_2 = ...
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    else
      L6_2 = Config
      L6_2 = L6_2.Framework
      if "esx" == L6_2 then
        if not A5_2 then
          A5_2 = "user"
        end
        function L6_2(A0_3, A1_3, A2_3)
          local L3_3, L4_3, L5_3, L6_3
          L3_3 = A4_2
          L4_3 = A0_3.source
          L5_3 = A1_3
          L6_3 = A2_3
          L3_3(L4_3, L5_3, L6_3)
        end
        L7_2 = 1
        L8_2 = #A2_2
        L9_2 = 1
        for L10_2 = L7_2, L8_2, L9_2 do
          L11_2 = A2_2[L10_2]
          L11_2.type = "any"
          L11_2 = A2_2[L10_2]
          L12_2 = A2_2[L10_2]
          L12_2 = L12_2.label
          L11_2.help = L12_2
        end
        L7_2 = Framework
        L7_2 = L7_2.RegisterCommand
        L8_2 = A0_2
        L9_2 = A5_2
        L10_2 = L6_2
        L11_2 = false
        L12_2 = {}
        L12_2.help = A1_2
        L12_2.arguments = A2_2
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      end
    end
  end
  FW_CommandsAdd = L9_1
  function L9_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = Config
    L2_2 = L2_2.Framework
    if "qb-core" == L2_2 then
      L2_2 = Framework
      L2_2 = L2_2.Functions
      L2_2 = L2_2.GetIdentifier
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    else
      L2_2 = Config
      L2_2 = L2_2.Framework
      if "esx" == L2_2 then
        L2_2 = Framework
        L2_2 = L2_2.GetIdentifier
        L3_2 = A0_2
        L4_2 = A1_2
        return L2_2(L3_2, L4_2)
      end
    end
  end
  FW_GetIdentifier = L9_1
  L9_1 = CreateThread
  function L10_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L0_2 = Wait
    L1_2 = 5000
    L0_2(L1_2)
    L0_2 = GetResourceMetadata
    L1_2 = L1_1
    L2_2 = "version"
    L3_2 = 0
    L0_2 = L0_2(L1_2, L2_2, L3_2)
    if not L0_2 then
      L0_2 = "1.0.0"
    end
    L1_2 = false
    function L2_2(A0_3)
      local L1_3, L2_3
      L1_3 = tonumber
      L2_3 = A0_3
      return L1_3(L2_3)
    end
    L3_2 = PerformHttpRequest
    L4_2 = "https://raw.githubusercontent.com/ElOrigenCompanyES/ScriptsVersions/master/"
    L5_2 = L1_1
    L6_2 = ".txt"
    L4_2 = L4_2 .. L5_2 .. L6_2
    function L5_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      if not A1_3 then
        L3_3 = ""
        return L3_3
      end
      L3_3 = json
      L3_3 = L3_3.decode
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      L4_3 = L2_2
      L5_3 = L3_3.version
      L6_3 = L5_3
      L5_3 = L5_3.gsub
      L7_3 = "%."
      L8_3 = ""
      L5_3, L6_3, L7_3, L8_3, L9_3 = L5_3(L6_3, L7_3, L8_3)
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      L5_3 = L2_2
      L6_3 = L0_2
      L7_3 = L6_3
      L6_3 = L6_3.gsub
      L8_3 = "%."
      L9_3 = ""
      L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3, L8_3, L9_3)
      L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
      if L4_3 > L5_3 then
        L6_3 = true
        L1_2 = L6_3
      end
      L6_3 = CreateThread
      function L7_3()
        -- Late override: after config/*.lua has loaded
        if type(Config.Clothes) == "string" then
          local s = GetResourceState(Config.Clothes)
          if s == "started" or s == "starting" then
            L6_1.clothing = Config.Clothes
          end
        end
        if type(Config.Fuel) == "string" then
          local s = GetResourceState(Config.Fuel)
          if s == "started" or s == "starting" then
            L6_1.fuel = Config.Fuel
          end
        end

        local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4
        L0_4 = print
        L1_4 = "^3========================================================^0"
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "^3["
        L2_4 = L1_1
        L3_4 = "]^0"
        L1_4 = L1_4 .. L2_4 .. L3_4
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "* Framework: ^3"
        L2_4 = L6_1.framework
        L3_4 = "^0"
        L1_4 = L1_4 .. L2_4 .. L3_4
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "* Inventory: ^3"
        L2_4 = L6_1.inventory
        if "qb-inventory" == L2_4 then
          L2_4 = newQBInventory
          if L2_4 then
            L2_4 = "qb-inventory New Version"
            if L2_4 then
              goto lbl_31
            end
          end
          L2_4 = "qb-inventory"
          if L2_4 then
            goto lbl_31
          end
        end
        L2_4 = L6_1.inventory
        ::lbl_31::
        L3_4 = "^0"
        L1_4 = L1_4 .. L2_4 .. L3_4
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "* Clothing: ^3"
        L2_4 = L6_1.clothing
        L3_4 = "^0"
        L1_4 = L1_4 .. L2_4 .. L3_4
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "* Phone: ^3"
        L2_4 = L6_1.phone
        L3_4 = "^0"
        L1_4 = L1_4 .. L2_4 .. L3_4
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "* Fuel: ^3"
        L2_4 = L6_1.fuel
        L3_4 = "^0"
        L1_4 = L1_4 .. L2_4 .. L3_4
        L0_4(L1_4)
        L0_4 = print
        L1_4 = "* Version: ^3"
        L2_4 = L0_2
        L3_4 = "^0 "
        L4_4 = L1_2
        if L4_4 then
          L4_4 = "^1 New Version Available^0"
          if L4_4 then
            goto lbl_63
          end
        end
        L4_4 = "^2 Latest Version^0"
        ::lbl_63::
        L1_4 = L1_4 .. L2_4 .. L3_4 .. L4_4
        L0_4(L1_4)
        L0_4 = L1_2
        if L0_4 then
          L0_4 = L3_3.updates
          if L0_4 then
            L0_4 = print
            L1_4 = "* Notes"
            L0_4(L1_4)
            L0_4 = ipairs
            L1_4 = L3_3.updates
            L0_4, L1_4, L2_4, L3_4 = L0_4(L1_4)
            for L4_4, L5_4 in L0_4, L1_4, L2_4, L3_4 do
              L6_4 = print
              L7_4 = "^2   - "
              L8_4 = L5_4
              L9_4 = "^0"
              L7_4 = L7_4 .. L8_4 .. L9_4
              L6_4(L7_4)
            end
          end
        end
        L0_4 = print
        L1_4 = "^3========================================================^0"
        L0_4(L1_4)
      end
      L6_3(L7_3)
    end
    L6_2 = "GET"
    L7_2 = ""
    L8_2 = {}
    L8_2["Content-Type"] = "application/json"
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L9_1(L10_1)
else
  function L7_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.GetPlayerData
      return L0_2()
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.GetPlayerData
        L0_2 = L0_2()
        L1_2 = {}
        L2_2 = L0_2.identifier
        L1_2.citizenid = L2_2
        L2_2 = L0_2.inventory
        L1_2.items = L2_2
        L2_2 = L0_2.job
        if L2_2 then
          L2_2 = {}
          L3_2 = L0_2.job
          L3_2 = L3_2.name
          L2_2.name = L3_2
          L3_2 = L0_2.job
          L3_2 = L3_2.label
          L2_2.label = L3_2
          L3_2 = {}
          L4_2 = L0_2.job
          L4_2 = L4_2.grade
          L3_2.level = L4_2
          L4_2 = L0_2.job
          L4_2 = L4_2.grade_label
          L3_2.name = L4_2
          L2_2.grade = L3_2
          L3_2 = L0_2.job
          L3_2 = L3_2.grade_name
          L3_2 = "boss" == L3_2
          L2_2.isboss = L3_2
          L3_2 = GetResourceState
          L4_2 = "origen_police"
          L3_2 = L3_2(L4_2)
          if "started" == L3_2 then
            L3_2 = exports
            L3_2 = L3_2.origen_police
            L4_2 = L3_2
            L3_2 = L3_2.GetPoliceDuty
            L3_2 = L3_2(L4_2)
            if L3_2 then
              goto lbl_63
            end
          end
          L3_2 = false
          ::lbl_63::
          L2_2.onduty = L3_2
          if L2_2 then
            goto lbl_67
          end
        end
        L2_2 = false
        ::lbl_67::
        L1_2.job = L2_2
        L2_2 = {}
        L3_2 = L0_2.firstName
        L2_2.firstname = L3_2
        L3_2 = L0_2.lastName
        L2_2.lastname = L3_2
        L2_2.account = "XXXXXXXXX"
        L3_2 = L0_2.dateofbirth
        L2_2.birthdate = L3_2
        L2_2.nationality = "XXXXXXXXX"
        L3_2 = L0_2.sex
        if "m" == L3_2 then
          L3_2 = 0
          if L3_2 then
            goto lbl_85
          end
        end
        L3_2 = 1
        ::lbl_85::
        L2_2.gender = L3_2
        L1_2.charinfo = L2_2
        L2_2 = L0_2.metadata
        L1_2.metadata = L2_2
        L2_2 = L0_2.coords
        L1_2.position = L2_2
        return L1_2
      end
    end
  end
  FW_GetPlayerData = L7_1
  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = Config
    L2_2 = L2_2.Framework
    if "qb-core" == L2_2 then
      L2_2 = Framework
      L2_2 = L2_2.Functions
      L2_2 = L2_2.GetPlayersFromCoords
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    else
      L2_2 = Config
      L2_2 = L2_2.Framework
      if "esx" == L2_2 then
        L2_2 = Framework
        L2_2 = L2_2.Game
        L2_2 = L2_2.GetPlayersInArea
        L3_2 = A0_2
        L4_2 = A1_2
        return L2_2(L3_2, L4_2)
      end
    end
  end
  FW_GetPlayersFromCoords = L7_1
  function L7_1(A0_2)
    local L1_2, L2_2
    L1_2 = Config
    L1_2 = L1_2.Framework
    if "qb-core" == L1_2 then
      L1_2 = Framework
      L1_2 = L1_2.Functions
      L1_2 = L1_2.GetClosestVehicle
      L2_2 = A0_2
      return L1_2(L2_2)
    else
      L1_2 = Config
      L1_2 = L1_2.Framework
      if "esx" == L1_2 then
        L1_2 = Framework
        L1_2 = L1_2.Game
        L1_2 = L1_2.GetClosestVehicle
        L2_2 = A0_2
        return L1_2(L2_2)
      end
    end
  end
  FW_GetClosestVehicle = L7_1
  function L7_1()
    local L0_2, L1_2
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.GetObjects
      return L0_2()
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.Game
        L0_2 = L0_2.GetObjects
        return L0_2()
      end
    end
  end
  FW_GetObjects = L7_1
  function L7_1()
    local L0_2, L1_2
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.GetPeds
      return L0_2()
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.Game
        L0_2 = L0_2.GetPeds
        return L0_2()
      end
    end
  end
  Fw_GetPeds = L7_1
  function L7_1()
    local L0_2, L1_2
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.GetVehicles
      return L0_2()
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.Game
        L0_2 = L0_2.GetVehicles
        return L0_2()
      end
    end
  end
  FW_GetVehicles = L7_1
  function L7_1(A0_2, A1_2, A2_2, A3_2)
    local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L4_2 = Config
    L4_2 = L4_2.Framework
    if "qb-core" == L4_2 then
      L4_2 = Framework
      L4_2 = L4_2.Functions
      L4_2 = L4_2.SpawnVehicle
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L4_2 = Config
      L4_2 = L4_2.Framework
      if "esx" == L4_2 then
        L4_2 = Framework
        L4_2 = L4_2.Game
        L4_2 = L4_2.SpawnVehicle
        L5_2 = A0_2
        L6_2 = A2_2
        L7_2 = 0.0
        L8_2 = A1_2
        L9_2 = A3_2
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      end
    end
  end
  FW_SpawnVehicle = L7_1
  function L7_1(A0_2)
    local L1_2, L2_2
    L1_2 = Config
    L1_2 = L1_2.Framework
    if "qb-core" == L1_2 then
      L1_2 = Framework
      L1_2 = L1_2.Functions
      L1_2 = L1_2.GetClosestPlayer
      L2_2 = A0_2
      return L1_2(L2_2)
    else
      L1_2 = Config
      L1_2 = L1_2.Framework
      if "esx" == L1_2 then
        L1_2 = Framework
        L1_2 = L1_2.Game
        L1_2 = L1_2.GetClosestPlayer
        L2_2 = A0_2
        return L1_2(L2_2)
      end
    end
  end
  FW_GetClosestPlayer = L7_1
  function L7_1(...)
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L0_2 = GetGamePool
    L1_2 = "CPed"
    L0_2 = L0_2(L1_2)
    L1_2 = {}
    L2_2 = 1
    L3_2 = #L0_2
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = #L1_2
      L6_2 = L6_2 + 1
      L7_2 = L0_2[L5_2]
      L1_2[L6_2] = L7_2
    end
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = GetEntityCoords
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L4_2 = -1
    L5_2 = -1
    L6_2 = 1
    L7_2 = #L1_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = GetEntityCoords
      L11_2 = L1_2[L9_2]
      L10_2 = L10_2(L11_2)
      L11_2 = L10_2 - L3_2
      L11_2 = #L11_2
      if -1 == L4_2 or L4_2 > L11_2 then
        L12_2 = L1_2[L9_2]
        if L12_2 ~= L2_2 then
          L5_2 = L1_2[L9_2]
          L4_2 = L11_2
        end
      end
    end
    L6_2 = L5_2
    L7_2 = L4_2
    return L6_2, L7_2
  end
  FW_GetClosestPed = L7_1
  function L7_1()
    local L0_2, L1_2
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.GetVehicleInDirection
      return L0_2()
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.Game
        L0_2 = L0_2.GetVehicleInDirection
        return L0_2()
      end
    end
  end
  FW_GetVehicleInDirection = L7_1
  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    if A1_2 then
      L2_2 = 10
      L2_2 = L2_2 ^ A1_2
      L3_2 = math
      L3_2 = L3_2.floor
      L4_2 = A0_2 * L2_2
      L4_2 = L4_2 + 0.5
      L3_2 = L3_2(L4_2)
      L3_2 = L3_2 / L2_2
      return L3_2
    else
      L2_2 = math
      L2_2 = L2_2.floor
      L3_2 = A0_2 + 0.5
      return L2_2(L3_2)
    end
  end
  FW_Round = L7_1
  L7_1 = RegisterNUICallback
  L8_1 = "GetConfig"
  function L9_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = {}
    L3_2 = Internal
    L3_2 = L3_2.GetInventoryPath
    L3_2 = L3_2()
    L2_2.inventoryPath = L3_2
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.nui
    L2_2.translate = L3_2
    L3_2 = A1_2
    L4_2 = L2_2
    L3_2(L4_2)
  end
  L7_1(L8_1, L9_1)
  L7_1 = Citizen
  L7_1 = L7_1.CreateThread
  function L8_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2
    L0_2 = TriggerEvent
    L1_2 = "chat:addSuggestion"
    L2_2 = "/"
    L3_2 = Config
    L3_2 = L3_2.AdminPanel
    L3_2 = L3_2.command
    L2_2 = L2_2 .. L3_2
    L3_2 = Config
    L3_2 = L3_2.AdminPanel
    L3_2 = L3_2.command_help
    L4_2 = {}
    L0_2(L1_2, L2_2, L3_2, L4_2)
  end
  L7_1(L8_1)
  origen_notify = false
  while true do
    L7_1 = Config
    L7_1 = L7_1.OrigenNotify
    if nil ~= L7_1 then
      break
    end
    L7_1 = Wait
    L8_1 = 100
    L7_1(L8_1)
  end
  L7_1 = Config
  L7_1 = L7_1.OrigenNotify
  if L7_1 then
    origen_notify = true
    notificacion = nil
  end
  L7_1 = AddEventHandler
  L8_1 = "onResourceStop"
  function L9_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = GetCurrentResourceName
    L1_2 = L1_2()
    if A0_2 == L1_2 then
      L1_2 = notificacion
      if L1_2 then
        L1_2 = exports
        L1_2 = L1_2.origen_notify
        L2_2 = L1_2
        L1_2 = L1_2.RemoveHelp
        L3_2 = notificacion
        L1_2(L2_2, L3_2)
        notificacion = nil
      end
    end
  end
  L7_1(L8_1, L9_1)
end


-- Client-side export: GetGangID (for menu.lua)
if not IsDuplicityVersion() then
  local function _get_gang_from_qb()
    local ok, pd = pcall(function()
      if Framework and Framework.Functions and Framework.Functions.GetPlayerData then
        return Framework.Functions.GetPlayerData()
      end
      if QBCore and QBCore.Functions and QBCore.Functions.GetPlayerData then
        return QBCore.Functions.GetPlayerData()
      end
      return nil
    end)
    if ok and pd and pd.gang and pd.gang.name and pd.gang.name ~= "none" then
      return pd.gang.name
    end
    return nil
  end

  local function _get_gang_from_internal()
    if Internal and Internal.GangID ~= nil then
      return Internal.GangID
    end
    return nil
  end

  local function _GetGangIDExport(...)
    local fw = Config and Config.Framework or "qb-core"
    if fw == "qb-core" then
      local gid = _get_gang_from_qb()
      if gid ~= nil then return gid end
    end
    -- Fallback to any internal cache (server may keep this updated via events)
    local gid2 = _get_gang_from_internal()
    return gid2
  end

  exports("GetGangID", _GetGangIDExport)
end
