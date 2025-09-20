local L0_1, L1_1
L0_1 = Internal
function L1_1()
  local L0_2, L1_2
  L0_2 = {}
  L0_2.origen_inventory = "https://cfx-nui-origen_inventory/html/images/"
  L0_2.ox_inventory = "https://cfx-nui-ox_inventory/web/images/"
  L0_2["ps-inventory"] = "https://cfx-nui-ps-inventory/html/images/"
  L0_2["new-ps-inventory"] = "https://cfx-nui-ps-inventory/html/images/"
  L0_2["qb-inventory"] = "https://cfx-nui-qb-inventory/html/images/"
  L0_2["new-qb-inventory"] = "https://cfx-nui-qb-inventory/html/images/"
  L0_2.core_inventory = "https://cfx-nui-core_inventory/html/img/"
  L0_2["codem-inventory"] = "https://cfx-nui-codem-inventory/html/itemimages/"
  L0_2["qs-inventory"] = "https://cfx-nui-qs-inventory/html/images/"
  L0_2.ak47_inventory = "https://cfx-nui-ak47_inventory/html/img/items/"
  L0_2["tgiann-inventory"] = "https://cfx-nui-tgiann-inventory/html/inventory_images/images/"
  L1_2 = Config
  L1_2 = L1_2.Inventory
  L1_2 = L0_2[L1_2]
  if not L1_2 then
    L1_2 = Custom
    L1_2 = L1_2.GetInventoryPath
    L1_2 = L1_2()
  end
  return L1_2
end
L0_1.GetInventoryPath = L1_1
L0_1 = Internal
function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = Config
  L4_2 = L4_2.Inventory
  if "qb-inventory" ~= L4_2 then
    L4_2 = Config
    L4_2 = L4_2.Inventory
    if "origen_inventory" ~= L4_2 then
      L4_2 = Config
      L4_2 = L4_2.Inventory
      if "qs-inventory" ~= L4_2 then
        L4_2 = Config
        L4_2 = L4_2.Inventory
        if "codem-inventory" ~= L4_2 then
          goto lbl_46
        end
      end
    end
  end
  L4_2 = newQBInventory
  if L4_2 then
    L4_2 = {}
    L4_2.label = A1_2
    L4_2.slots = A2_2
    L4_2.maxweight = A3_2
    L5_2 = TriggerServerEvent
    L6_2 = "origen_ilegal:server:openNewQBStash"
    L7_2 = A0_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L4_2 = TriggerServerEvent
  L5_2 = "inventory:server:OpenInventory"
  L6_2 = "stash"
  L7_2 = A0_2
  L8_2 = {}
  L8_2.slots = A2_2
  L8_2.maxweight = A3_2
  L8_2.label = A1_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = TriggerEvent
  L5_2 = "inventory:client:SetCurrentStash"
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  goto lbl_89
  ::lbl_46::
  L4_2 = Config
  L4_2 = L4_2.Inventory
  if "ox_inventory" == L4_2 then
    L4_2 = lib
    L4_2 = L4_2.callback
    L4_2 = L4_2.await
    L5_2 = "origen_ilegal:RegisterStash"
    L6_2 = false
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = false
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    if L4_2 then
      L5_2 = exports
      L5_2 = L5_2.ox_inventory
      L6_2 = L5_2
      L5_2 = L5_2.openInventory
      L7_2 = "stash"
      L8_2 = {}
      L8_2.id = A0_2
      L8_2.owner = false
      L5_2(L6_2, L7_2, L8_2)
    end
  else
    L4_2 = Config
    L4_2 = L4_2.Inventory
    if "core_inventory" == L4_2 then
      L4_2 = TriggerServerEvent
      L5_2 = "core_inventory:server:openInventory"
      L6_2 = A0_2
      L7_2 = "big_storage"
      L4_2(L5_2, L6_2, L7_2)
    else
      L4_2 = OpenStash
      L5_2 = A0_2
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = true
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
  end
  ::lbl_89::
end
L0_1.OpenStash = L1_1
L0_1 = Internal
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = Config
  L0_2 = L0_2.Inventory
  if "ox_inventory" == L0_2 then
    L0_2 = {}
    L1_2 = exports
    L1_2 = L1_2.ox_inventory
    L2_2 = L1_2
    L1_2 = L1_2.GetPlayerItems
    L1_2 = L1_2(L2_2)
    L2_2 = pairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = L7_2.name
      if "photo" == L8_2 then
        L8_2 = L7_2.metadata
        if L8_2 then
          L8_2 = L7_2.metadata
          L7_2.info = L8_2
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L0_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
    return L0_2
  else
    L0_2 = FW_GetPlayerData
    L0_2 = L0_2()
    L1_2 = data
    L1_2 = #L1_2
    if 0 == L1_2 then
      L1_2 = L0_2.items
      return L1_2
    else
      L1_2 = {}
      L2_2 = pairs
      L3_2 = L0_2.items
      L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
      for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
        L8_2 = InSmallArray
        L9_2 = L7_2.name
        L10_2 = data
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L1_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
      return L1_2
    end
  end
end
L0_1.GetPlayerItems = L1_1
L0_1 = Internal
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = Config
  L2_2 = L2_2.Inventory
  if "ox_inventory" == L2_2 then
    L2_2 = exports
    L2_2 = L2_2.ox_inventory
    L3_2 = L2_2
    L2_2 = L2_2.openNearbyInventory
    L2_2(L3_2)
  else
    L2_2 = Config
    L2_2 = L2_2.Inventory
    if "qs-inventory" == L2_2 then
      L2_2 = TriggerServerEvent
      L3_2 = "inventory:server:OpenInventory"
      L4_2 = "otherplayer"
      L5_2 = A0_2
      L2_2(L3_2, L4_2, L5_2)
    else
      L2_2 = Config
      L2_2 = L2_2.Inventory
      if "qb-inventory" ~= L2_2 then
        L2_2 = Config
        L2_2 = L2_2.Inventory
        if "origen_inventory" ~= L2_2 then
          goto lbl_46
        end
      end
      L2_2 = newQBInventory
      if L2_2 then
        L2_2 = TriggerServerEvent
        L3_2 = "origen_ilegal:server:openPlayerInventoryNewQB"
        L4_2 = A0_2
        L2_2(L3_2, L4_2)
        return
      end
      L2_2 = TriggerServerEvent
      L3_2 = "inventory:server:OpenInventory"
      L4_2 = "otherplayer"
      L5_2 = A0_2
      L2_2(L3_2, L4_2, L5_2)
      goto lbl_71
      ::lbl_46::
      L2_2 = Config
      L2_2 = L2_2.Inventory
      if "codem-inventory" == L2_2 then
        L2_2 = TriggerServerEvent
        L3_2 = "codem-inventory:server:robplayer"
        L4_2 = A0_2
        L2_2(L3_2, L4_2)
      else
        L2_2 = Config
        L2_2 = L2_2.Inventory
        if "core_inventory" == L2_2 then
          L2_2 = TriggerServerEvent
          L3_2 = "core_inventory:server:openInventory"
          L4_2 = A0_2
          L5_2 = "otherplayer"
          L6_2 = nil
          L7_2 = nil
          L8_2 = true
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
        else
          L2_2 = openPlayerInventory
          L3_2 = A0_2
          L4_2 = A1_2
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
  ::lbl_71::
end
L0_1.OpenPlayerInventory = L1_1
L0_1 = Internal
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Config
  L1_2 = L1_2.Inventory
  if "origen_inventory" ~= L1_2 then
    L1_2 = Config
    L1_2 = L1_2.Inventory
    if "codem-inventory" ~= L1_2 then
      goto lbl_18
    end
  end
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = "origen_ilegal:server:haveItem"
  L3_2 = false
  L4_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  do return L1_2 end
  goto lbl_34
  ::lbl_18::
  L1_2 = FW_GetPlayerData
  L1_2 = L1_2()
  L2_2 = pairs
  L3_2 = L1_2.items
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 == A0_2 then
      L8_2 = true
      return L8_2
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_34::
end
L0_1.HasItem = L1_1
L0_1 = Internal
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = Config
  L2_2 = L2_2.Inventory
  L3_2 = ":server:GetStashItems"
  L2_2 = L2_2 .. L3_2
  L3_2 = false
  L4_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  return L1_2
end
L0_1.GetStashItems = L1_1
L0_1 = Internal
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Config
  L1_2 = L1_2.Framework
  if "qb-core" == L1_2 then
    L1_2 = Config
    L1_2 = L1_2.Inventory
    if "codem-inventory" ~= L1_2 then
      L1_2 = Config
      L1_2 = L1_2.Inventory
      if "core_inventory" ~= L1_2 then
        L1_2 = Framework
        L1_2 = L1_2.Shared
        L1_2 = L1_2.Items
        L1_2 = L1_2[A0_2]
        return L1_2
      end
    end
  end
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = "origen_ilegal:GetItemData"
  L3_2 = false
  L4_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  return L1_2
end
L0_1.GetItemData = L1_1
