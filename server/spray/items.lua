local L0_1, L1_1, L2_1
L0_1 = Config
L0_1 = L0_1.ox_inventory_qb
if L0_1 then
  L0_1 = exports
  L1_1 = "graffiti"
  function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
    L7_2 = GetGang
    L8_2 = PlayerGangData
    L9_2 = L6_2.PlayerData
    L9_2 = L9_2.citizenid
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.gang_id
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.Data
    L8_2 = L8_2.logo
    if L8_2 then
      L8_2 = Internal
      L8_2 = L8_2.RemoveItem
      L9_2 = L5_2
      L10_2 = "graffiti"
      L11_2 = 1
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = TriggerClientEvent
      L9_2 = "origen_ilegal:client:usespray"
      L10_2 = L5_2
      L11_2 = L7_2.Data
      L11_2 = L11_2.logo
      L8_2(L9_2, L10_2, L11_2)
    else
      L8_2 = TriggerClientEvent
      L9_2 = "origen_ilegal:ShowNotification"
      L10_2 = L5_2
      L11_2 = Lang
      L12_2 = Config
      L12_2 = L12_2.Locales
      L11_2 = L11_2[L12_2]
      L11_2 = L11_2.notifications
      L11_2 = L11_2.no_logo
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L0_1(L1_1, L2_1)
else
  L0_1 = FW_CreateUseableItem
  L1_1 = "graffiti"
  function L2_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L2_2 = FW_GetPlayer
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = PlayerGangData
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = TriggerClientEvent
      L4_2 = "origen_ilegal:ShowNotification"
      L5_2 = A0_2
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.not_gang
      L3_2(L4_2, L5_2, L6_2)
      return
    end
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.Data
    L4_2 = L4_2.logo
    if L4_2 then
      L4_2 = Internal
      L4_2 = L4_2.RemoveItem
      L5_2 = A0_2
      L6_2 = "graffiti"
      L7_2 = 1
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = TriggerClientEvent
      L5_2 = "origen_ilegal:client:usespray"
      L6_2 = A0_2
      L7_2 = L3_2.Data
      L7_2 = L7_2.logo
      L4_2(L5_2, L6_2, L7_2)
    else
      L4_2 = TriggerClientEvent
      L5_2 = "origen_ilegal:ShowNotification"
      L6_2 = A0_2
      L7_2 = Lang
      L8_2 = Config
      L8_2 = L8_2.Locales
      L7_2 = L7_2[L8_2]
      L7_2 = L7_2.notifications
      L7_2 = L7_2.no_logo
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L0_1(L1_1, L2_1)
end
L0_1 = Config
L0_1 = L0_1.ox_inventory_qb
if L0_1 then
  L0_1 = exports
  L1_1 = "graffiti_cleaner"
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
    L7_2 = GetGang
    L8_2 = PlayerGangData
    L9_2 = L6_2.PlayerData
    L9_2 = L9_2.citizenid
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.gang_id
    L7_2 = L7_2(L8_2)
    L8_2 = TriggerClientEvent
    L9_2 = "origen_ilegal:client:usespraycleaner"
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
  end
  L0_1(L1_1, L2_1)
else
  L0_1 = FW_CreateUseableItem
  L1_1 = "graffiti_cleaner"
  function L2_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
    L2_2 = FW_GetPlayer
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = PlayerGangData
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L3_2 = TriggerClientEvent
      L4_2 = "origen_ilegal:ShowNotification"
      L5_2 = A0_2
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.not_gang
      L3_2(L4_2, L5_2, L6_2)
      return
    end
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    L4_2 = TriggerClientEvent
    L5_2 = "origen_ilegal:client:usespraycleaner"
    L6_2 = A0_2
    L4_2(L5_2, L6_2)
  end
  L0_1(L1_1, L2_1)
end
