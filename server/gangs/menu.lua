local L0_1, L1_1, L2_1
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:cuffuncuffplayer"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = TriggerClientEvent
  L2_2 = "origen_ilegal:client:setcuffstate"
  L3_2 = A0_2
  L4_2 = source
  L1_2(L2_2, L3_2, L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:playcuffanim"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = TriggerClientEvent
  L3_2 = "origen_ilegal:client:playarrestanim"
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = TriggerClientEvent
  L3_2 = "origen_ilegal:client:playarrestedanim"
  L4_2 = source
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:dragplayer"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if not A0_2 then
    return
  end
  L2_2 = TriggerClientEvent
  L3_2 = "origen_ilegal:client:setdragstate"
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = source
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:vehicleinof"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = TriggerClientEvent
  L4_2 = "origen_ilegal:client:statevehicleinof"
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end
L0_1(L1_1, L2_1)
L0_1 = Config
L0_1 = L0_1.ox_inventory_qb
if L0_1 then
  L0_1 = exports
  L1_1 = "ilegal_cad"
  function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    L5_2 = A2_2.id
    L6_2 = FW_GetPlayer
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L7_2 = PlayerGangData
    L8_2 = L6_2.PlayerData
    L8_2 = L8_2.citizenid
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = TriggerClientEvent
      L8_2 = "origen_ilegal:ShowNotification"
      L9_2 = L5_2
      L10_2 = Lang
      L11_2 = Config
      L11_2 = L11_2.Locales
      L10_2 = L10_2[L11_2]
      L10_2 = L10_2.notifications
      L10_2 = L10_2.not_gang
      L7_2(L8_2, L9_2, L10_2)
      return
    end
    L7_2 = TriggerClientEvent
    L8_2 = "origen_ilegal:OpenGangMenu"
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L0_1(L1_1, L2_1)
else
  L0_1 = FW_CreateUseableItem
  L1_1 = "ilegal_cad"
  function L2_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2
    L2_2 = A0_2
    L3_2 = exports
    L3_2 = L3_2.origen_ilegal
    L4_2 = L3_2
    L3_2 = L3_2.GetGangID
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = TriggerClientEvent
      L4_2 = "origen_ilegal:OpenGangMenu"
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
  end
  L0_1(L1_1, L2_1)
end
