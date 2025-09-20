local L0_1, L1_1, L2_1, L3_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2
  L2_2 = FW_GetPlayer
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = L1_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = Config
  L4_2 = L4_2.webhookPhoto
  if "" == L4_2 then
    L5_2 = print
    L6_2 = "You need to set a webhook in config/framework.lua"
    L5_2(L6_2)
    return
  end
  L5_2 = os
  L5_2 = L5_2.date
  L6_2 = "%H:%M - %d/%m/%Y"
  L5_2 = L5_2(L6_2)
  L6_2 = TriggerClientEvent
  L7_2 = "origen_ilegal:client:usecamera"
  L8_2 = L1_2
  L9_2 = L5_2
  L10_2 = L4_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end
L1_1 = exports
L2_1 = "OpenCamera"
L3_1 = L0_1
L1_1(L2_1, L3_1)
L1_1 = RegisterServerEvent
L2_1 = "origen_ilegal:server:savephoto"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = FW_GetPlayer
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Internal
  L2_2 = L2_2.AddItem
  L3_2 = source
  L4_2 = "photo"
  L5_2 = 1
  L6_2 = {}
  L6_2.url = A0_2
  L7_2 = L1_2.PlayerData
  L7_2 = L7_2.citizenid
  L8_2 = os
  L8_2 = L8_2.time
  L8_2 = L8_2()
  L7_2 = L7_2 .. L8_2
  L6_2.serie = L7_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L2_2 = TriggerClientEvent
    L3_2 = "origen_ilegal:ShowNotification"
    L4_2 = source
    L5_2 = Lang
    L6_2 = Config
    L6_2 = L6_2.Locales
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.notifications
    L5_2 = L5_2.no_space_inventory
    L2_2(L3_2, L4_2, L5_2)
  end
end
L1_1(L2_1, L3_1)
L1_1 = GetResourceState
L2_1 = "origen_police"
L1_1 = L1_1(L2_1)
if "missing" ~= L1_1 then
  return
end
L1_1 = Config
L1_1 = L1_1.ox_inventory_qb
if L1_1 then
  L1_1 = exports
  L2_1 = "instant_camera"
  function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2
    L5_2 = A2_2.id
    L6_2 = L0_1
    L7_2 = L5_2
    L6_2(L7_2)
  end
  L1_1(L2_1, L3_1)
else
  L1_1 = FW_CreateUseableItem
  L2_1 = "instant_camera"
  L3_1 = L0_1
  L1_1(L2_1, L3_1)
end
L1_1 = Config
L1_1 = L1_1.ox_inventory_qb
if L1_1 then
  L1_1 = exports
  L2_1 = "photo"
  function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L5_2 = A2_2.id
    L6_2 = FW_GetPlayer
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L7_2 = TriggerClientEvent
    L8_2 = "origen_ilegal:client:showphoto"
    L9_2 = L5_2
    L10_2 = A4_2.url
    L7_2(L8_2, L9_2, L10_2)
  end
  L1_1(L2_1, L3_1)
else
  L1_1 = FW_CreateUseableItem
  L2_1 = "photo"
  function L3_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = Config
    L3_2 = L3_2.Inventory
    if "ox_inventory" == L3_2 then
      L3_2 = {}
      A1_2 = L3_2
      L3_2 = A2_2.metadata
      A1_2.info = L3_2
    end
    L3_2 = TriggerClientEvent
    L4_2 = "origen_ilegal:client:showphoto"
    L5_2 = A0_2
    L6_2 = A1_2.info
    L6_2 = L6_2.url
    L3_2(L4_2, L5_2, L6_2)
  end
  L1_1(L2_1, L3_1)
end
