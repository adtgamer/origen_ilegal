local L0_1, L1_1, L2_1, L3_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Config
  L2_2 = L2_2.Framework
  if "qb-core" == L2_2 then
    L2_2 = Framework
    L2_2 = L2_2.Functions
    L2_2 = L2_2.GetPlayer
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = false
      L4_2 = 0
      return L3_2, L4_2
    end
    L3_2 = L2_2.Functions
    L3_2 = L3_2.GetItemByName
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L4_2 = true
    if L3_2 then
      L5_2 = L3_2.amount
      if L5_2 then
        goto lbl_26
      end
    end
    L5_2 = 0
    ::lbl_26::
    return L4_2, L5_2
  else
    L2_2 = Config
    L2_2 = L2_2.Framework
    if "esx" == L2_2 then
      L2_2 = Framework
      L2_2 = L2_2.GetPlayerFromId
      L3_2 = A0_2
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        L3_2 = false
        L4_2 = 0
        return L3_2, L4_2
      end
      L3_2 = L2_2.getInventoryItem
      L4_2 = A1_2
      L3_2 = L3_2(L4_2)
      L4_2 = true
      if L3_2 then
        L5_2 = L3_2.count
        if L5_2 then
          goto lbl_51
        end
      end
      L5_2 = 0
      ::lbl_51::
      return L4_2, L5_2
    end
  end
  L2_2 = false
  L3_2 = 0
  return L2_2, L3_2
end
L1_1 = Internal
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Config
  L2_2 = L2_2.CustomInventory
  if L2_2 then
    L2_2 = Custom
    L2_2 = L2_2.HasItem
    L3_2 = A0_2
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  L2_2 = Config
  L2_2 = L2_2.Inventory
  if "ox_inventory" == L2_2 then
    L2_2 = exports
    L2_2 = L2_2.ox_inventory
    L3_2 = L2_2
    L2_2 = L2_2.Search
    L4_2 = A0_2
    L5_2 = "count"
    L6_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L3_2 = L2_2 > 0
    L4_2 = L2_2
    return L3_2, L4_2
  else
    L2_2 = Config
    L2_2 = L2_2.Inventory
    if "qs-inventory" == L2_2 then
      L2_2 = exports
      L2_2 = L2_2["qs-inventory"]
      L3_2 = L2_2
      L2_2 = L2_2.GetItemTotalAmount
      L4_2 = A0_2
      L5_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L3_2 = L2_2 > 0
      L4_2 = L2_2
      return L3_2, L4_2
    else
      L2_2 = Config
      L2_2 = L2_2.Inventory
      if "codem-inventory" == L2_2 then
        L2_2 = exports
        L2_2 = L2_2["codem-inventory"]
        L3_2 = L2_2
        L2_2 = L2_2.GetItemsTotalAmount
        L4_2 = source
        L5_2 = A1_2
        L2_2 = L2_2(L3_2, L4_2, L5_2)
        L3_2 = L2_2 > 0
        L4_2 = L2_2
        return L3_2, L4_2
      else
        L2_2 = Config
        L2_2 = L2_2.Inventory
        if "origen_inventory" == L2_2 then
          L2_2 = exports
          L2_2 = L2_2.origen_inventory
          L3_2 = L2_2
          L2_2 = L2_2.GetItemTotalAmount
          L4_2 = A0_2
          L5_2 = A1_2
          L2_2 = L2_2(L3_2, L4_2, L5_2)
          L3_2 = L2_2 > 0
          L4_2 = L2_2
          return L3_2, L4_2
        else
          L2_2 = Config
          L2_2 = L2_2.Inventory
          if "core_inventory" == L2_2 then
            L2_2 = exports
            L2_2 = L2_2.core_inventory
            L3_2 = L2_2
            L2_2 = L2_2.getItemCount
            L4_2 = A0_2
            L5_2 = A1_2
            L2_2 = L2_2(L3_2, L4_2, L5_2)
            L3_2 = L2_2 > 0
            L4_2 = L2_2
            return L3_2, L4_2
          end
        end
      end
    end
  end
  L2_2 = L0_1
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end
L1_1.HasItem = L2_1
L1_1 = Internal
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = Config
  L3_2 = L3_2.Framework
  if "qb-core" == L3_2 then
    L3_2 = Framework
    L3_2 = L3_2.Functions
    L3_2 = L3_2.GetPlayer
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.Functions
    L4_2 = L4_2.RemoveItem
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    return L4_2
  else
    L3_2 = Config
    L3_2 = L3_2.Framework
    if "esx" == L3_2 then
      L3_2 = Framework
      L3_2 = L3_2.GetPlayerFromId
      L4_2 = A0_2
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2.removeInventoryItem
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L4_2 = true
      return L4_2
    end
  end
  L3_2 = true
  return L3_2
end
L1_1.RemoveItem = L2_1
L1_1 = Internal
function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = Config
  L4_2 = L4_2.Inventory
  if "ox_inventory" == L4_2 then
    L4_2 = exports
    L4_2 = L4_2.ox_inventory
    L5_2 = L4_2
    L4_2 = L4_2.AddItem
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    return L4_2
  else
    L4_2 = Config
    L4_2 = L4_2.Inventory
    if "origen_inventory" == L4_2 then
      L4_2 = exports
      L4_2 = L4_2.origen_inventory
      L5_2 = L4_2
      L4_2 = L4_2.AddItem
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      return L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    else
      L4_2 = Config
      L4_2 = L4_2.Framework
      if "qb-core" == L4_2 then
        L4_2 = Framework
        L4_2 = L4_2.Functions
        L4_2 = L4_2.GetPlayer
        L5_2 = A0_2
        L4_2 = L4_2(L5_2)
        L5_2 = L4_2.Functions
        L5_2 = L5_2.AddItem
        L6_2 = A1_2
        L7_2 = A2_2
        L5_2 = L5_2(L6_2, L7_2)
        return L5_2
      else
        L4_2 = Config
        L4_2 = L4_2.Framework
        if "esx" == L4_2 then
          L4_2 = Framework
          L4_2 = L4_2.GetPlayerFromId
          L5_2 = A0_2
          L4_2 = L4_2(L5_2)
          L5_2 = L4_2.addInventoryItem
          L6_2 = A1_2
          L7_2 = A2_2
          L5_2(L6_2, L7_2)
          L5_2 = true
          return L5_2
        end
      end
    end
  end
end
L1_1.AddItem = L2_1
L1_1 = Internal
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = Config
  L1_2 = L1_2.Inventory
  if "ox_inventory" == L1_2 then
    L1_2 = pairs
    L2_2 = exports
    L2_2 = L2_2.ox_inventory
    L3_2 = L2_2
    L2_2 = L2_2.Items
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2)
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = L6_2.name
      L8_2 = L7_2
      L7_2 = L7_2.lower
      L7_2 = L7_2(L8_2)
      L9_2 = A0_2
      L8_2 = A0_2.lower
      L8_2 = L8_2(L9_2)
      if L7_2 == L8_2 then
        return L6_2
      end
    end
    L1_2 = nil
    return L1_2
  else
    L1_2 = Config
    L1_2 = L1_2.Inventory
    if "core_inventory" == L1_2 then
      L1_2 = exports
      L1_2 = L1_2.core_inventory
      L2_2 = L1_2
      L1_2 = L1_2.getItemsList
      L1_2 = L1_2(L2_2)
      L2_2 = pairs
      L3_2 = L1_2
      L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
      for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
        L8_2 = L7_2.name
        if L8_2 == A0_2 then
          return L7_2
        end
      end
      L2_2 = nil
      return L2_2
    else
      L1_2 = Config
      L1_2 = L1_2.Inventory
      if "codem-inventory" == L1_2 then
        L1_2 = false
        L2_2 = exports
        L2_2 = L2_2["codem-inventory"]
        L3_2 = L2_2
        L2_2 = L2_2.GetItemList
        L2_2 = L2_2(L3_2)
        L3_2 = pairs
        L4_2 = L2_2
        L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
        for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
          L9_2 = L8_2.name
          if L9_2 == A0_2 then
            L1_2 = L8_2
            break
          end
        end
        return L1_2
      else
        L1_2 = Config
        L1_2 = L1_2.Inventory
        if "qs-inventory" == L1_2 then
          L1_2 = pairs
          L2_2 = exports
          L2_2 = L2_2["qs-inventory"]
          L3_2 = L2_2
          L2_2 = L2_2.GetItemList
          L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2)
          L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
          for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
            L7_2 = L6_2.name
            L8_2 = L7_2
            L7_2 = L7_2.lower
            L7_2 = L7_2(L8_2)
            L9_2 = A0_2
            L8_2 = A0_2.lower
            L8_2 = L8_2(L9_2)
            if L7_2 == L8_2 then
              return L6_2
            end
          end
          L1_2 = nil
          return L1_2
        else
          L1_2 = Config
          L1_2 = L1_2.Framework
          if "qb-core" == L1_2 then
            L1_2 = Framework
            L1_2 = L1_2.Shared
            L1_2 = L1_2.Items
            L1_2 = L1_2[A0_2]
            return L1_2
          else
            L1_2 = Config
            L1_2 = L1_2.Framework
            if "esx" == L1_2 then
              L1_2 = Config
              L1_2 = L1_2.Inventory
              if "origen_inventory" == L1_2 then
                L1_2 = exports
                L1_2 = L1_2.origen_inventory
                L2_2 = L1_2
                L1_2 = L1_2.GetItemList
                L1_2 = L1_2(L2_2)
                L2_2 = pairs
                L3_2 = L1_2
                L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
                for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
                  L8_2 = L7_2.name
                  L9_2 = L8_2
                  L8_2 = L8_2.lower
                  L8_2 = L8_2(L9_2)
                  L10_2 = A0_2
                  L9_2 = A0_2.lower
                  L9_2 = L9_2(L10_2)
                  if L8_2 == L9_2 then
                    return L7_2
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end
L1_1.GetItemData = L2_1
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:GetItemData"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = Internal
  L2_2 = L2_2.GetItemData
  L3_2 = A1_2
  return L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:server:haveItem"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Internal
  L2_2 = L2_2.HasItem
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end
L1_1(L2_1, L3_1)
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:server:RemoveItem"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2.item_name
  L4_2 = A1_2.amount
  L5_2 = Internal
  L5_2 = L5_2.RemoveItem
  L6_2 = L2_2
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  return L5_2
end
L1_1(L2_1, L3_1)
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:server:GiveItems"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = Internal
    L9_2 = L9_2.AddItem
    L10_2 = L2_2
    L11_2 = L7_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L3_2 = true
  return L3_2
end
L1_1(L2_1, L3_1)
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:RegisterStash"
function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = GetResourceState
  L7_2 = "ox_inventory"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.find
  L8_2 = "start"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = exports
    L6_2 = L6_2.ox_inventory
    L7_2 = L6_2
    L6_2 = L6_2.RegisterStash
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = A4_2
    L12_2 = A5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L6_2 = GetResourceState
    L7_2 = "qs-inventory"
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2
    L6_2 = L6_2.find
    L8_2 = "start"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = exports
      L6_2 = L6_2["qs-inventory"]
      L7_2 = L6_2
      L6_2 = L6_2.RegisterStash
      L8_2 = A0_2
      L9_2 = A1_2
      L10_2 = A3_2
      L11_2 = A4_2
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
  L6_2 = true
  return L6_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerEvent
L2_1 = "origen_ilegal:Server:RemoveItem"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = source
  L3_2 = Internal
  L3_2 = L3_2.RemoveItem
  L4_2 = L2_2
  L5_2 = A0_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = "origen_ilegal:server:openNewQBStash"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = source
  L3_2 = exports
  L3_2 = L3_2["qb-inventory"]
  L4_2 = L3_2
  L3_2 = L3_2.OpenInventory
  L5_2 = L2_2
  L6_2 = A0_2
  L7_2 = A1_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = "origen_ilegal:server:openPlayerInventoryNewQB"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = source
  L2_2 = exports
  L2_2 = L2_2["qb-inventory"]
  L3_2 = L2_2
  L2_2 = L2_2.OpenInventoryById
  L4_2 = L1_2
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
end
L1_1(L2_1, L3_1)
