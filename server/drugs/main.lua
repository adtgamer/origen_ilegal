local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = Config
L0_1 = L0_1.EnableDrugsSellSistem
if L0_1 then
  L0_1 = pairs
  L1_1 = Config
  L1_1 = L1_1.Drugs
  L1_1 = L1_1.Sell
  L0_1, L1_1, L2_1, L3_1 = L0_1(L1_1)
  for L4_1, L5_1 in L0_1, L1_1, L2_1, L3_1 do
    L6_1 = Config
    L6_1 = L6_1.ox_inventory_qb
    if L6_1 then
      L6_1 = exports
      L7_1 = L4_1
      function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
        local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
        L5_2 = A2_2.id
        L6_2 = GetPolices
        L6_2 = L6_2()
        L6_2 = #L6_2
        L7_2 = Config
        L7_2 = L7_2.Drugs
        L7_2 = L7_2.SellMinCops
        if L6_2 >= L7_2 then
          L6_2 = TriggerClientEvent
          L7_2 = "origen_ilegal:client:selldrug"
          L8_2 = L5_2
          L9_2 = L4_1
          L6_2(L7_2, L8_2, L9_2)
        else
          L6_2 = TriggerClientEvent
          L7_2 = "origen_ilegal:ShowNotification"
          L8_2 = L5_2
          L9_2 = Lang
          L10_2 = Config
          L10_2 = L10_2.Locales
          L9_2 = L9_2[L10_2]
          L9_2 = L9_2.notifications
          L9_2 = L9_2.no_cops
          L6_2(L7_2, L8_2, L9_2)
        end
      end
      L6_1(L7_1, L8_1)
    else
      L6_1 = FW_CreateUseableItem
      L7_1 = L4_1
      function L8_1(A0_2, A1_2)
        local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
        L2_2 = A0_2
        L3_2 = GetPolices
        L3_2 = L3_2()
        L3_2 = #L3_2
        L4_2 = Config
        L4_2 = L4_2.Drugs
        L4_2 = L4_2.SellMinCops
        if L3_2 >= L4_2 then
          L3_2 = TriggerClientEvent
          L4_2 = "origen_ilegal:client:selldrug"
          L5_2 = L2_2
          L6_2 = L4_1
          L3_2(L4_2, L5_2, L6_2)
        else
          L3_2 = TriggerClientEvent
          L4_2 = "origen_ilegal:ShowNotification"
          L5_2 = L2_2
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.no_cops
          L3_2(L4_2, L5_2, L6_2)
        end
      end
      L6_1(L7_1, L8_1)
    end
  end
end
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:selled_drug"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = source
  L3_2 = Config
  L3_2 = L3_2.Drugs
  L3_2 = L3_2.Sell
  L3_2 = L3_2[A0_2]
  if not L3_2 then
    L4_2 = debugPrint
    L5_2 = "Drug not found "
    L6_2 = A0_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = math
  L4_2 = L4_2.random
  L5_2 = 1
  L6_2 = L3_2.Max
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.BlackMoney
  L6_2 = Internal
  L6_2 = L6_2.GetItemData
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  function L7_2(A0_3, A1_3, A2_3, A3_3, A4_3)
    local L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L5_3 = Internal
    L5_3 = L5_3.RemoveItem
    L6_3 = A0_3
    L7_3 = A1_3
    L8_3 = A2_3
    L5_3 = L5_3(L6_3, L7_3, L8_3)
    if not L5_3 then
      L6_3 = debugPrint
      L7_3 = "Error removing item "
      L8_3 = A1_3
      L9_3 = " from "
      L10_3 = A0_3
      L7_3 = L7_3 .. L8_3 .. L9_3 .. L10_3
      L6_3(L7_3)
      return
    end
    L6_3 = L5_2
    if L6_3 then
      L6_3 = debugPrint
      L7_3 = "Add black money "
      L8_3 = A2_3 * A3_3
      L9_3 = " to "
      L10_3 = A0_3
      L7_3 = L7_3 .. L8_3 .. L9_3 .. L10_3
      L6_3(L7_3)
      L6_3 = Custom
      L6_3 = L6_3.AddBlackMoney
      L7_3 = A0_3
      L8_3 = A2_3 * A3_3
      L6_3(L7_3, L8_3)
    else
      L6_3 = debugPrint
      L7_3 = "Add money "
      L8_3 = A2_3 * A3_3
      L9_3 = " to "
      L10_3 = A0_3
      L7_3 = L7_3 .. L8_3 .. L9_3 .. L10_3
      L6_3(L7_3)
      L6_3 = Custom
      L6_3 = L6_3.AddMoney
      L7_3 = A0_3
      L8_3 = A2_3 * A3_3
      L6_3(L7_3, L8_3)
    end
    L6_3 = onDrugSell
    L7_3 = A0_3
    L8_3 = A1_3
    L9_3 = A2_3
    L6_3(L7_3, L8_3, L9_3)
    L6_3 = Config
    L6_3 = L6_3.ExperiencieSystem
    L6_3 = L6_3.enable
    if L6_3 then
      L6_3 = math
      L6_3 = L6_3.random
      L7_3 = Config
      L7_3 = L7_3.ExperiencieSystem
      L7_3 = L7_3[A1_3]
      L7_3 = L7_3.min
      L8_3 = Config
      L8_3 = L8_3.ExperiencieSystem
      L8_3 = L8_3[A1_3]
      L8_3 = L8_3.max
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = debugPrint
      L8_3 = "Add experience x"
      L9_3 = L6_3
      L10_3 = " of "
      L11_3 = Config
      L11_3 = L11_3.ExperiencieSystem
      L11_3 = L11_3[A1_3]
      L11_3 = L11_3.type
      L12_3 = " to "
      L13_3 = A0_3
      L8_3 = L8_3 .. L9_3 .. L10_3 .. L11_3 .. L12_3 .. L13_3
      L7_3(L8_3)
      if L6_3 then
        L7_3 = Config
        L7_3 = L7_3.ExperiencieSystem
        L7_3 = L7_3[A1_3]
        if L7_3 then
          L7_3 = Config
          L7_3 = L7_3.ExperiencieSystem
          L7_3 = L7_3[A1_3]
          L7_3 = L7_3.type
          if L7_3 then
            L7_3 = addGangExperience
            L8_3 = A0_3
            L9_3 = L6_3
            L10_3 = Config
            L10_3 = L10_3.ExperiencieSystem
            L10_3 = L10_3[A1_3]
            L10_3 = L10_3.type
            L7_3(L8_3, L9_3, L10_3)
        end
      end
      else
        L7_3 = debugPrint
        L8_3 = "Error the experience system is not configured correctly"
        L7_3(L8_3)
      end
    end
    L6_3 = TriggerClientEvent
    L7_3 = "origen_ilegal:ShowNotification"
    L8_3 = A0_3
    L9_3 = Lang
    L10_3 = Config
    L10_3 = L10_3.Locales
    L9_3 = L9_3[L10_3]
    L9_3 = L9_3.notifications
    L9_3 = L9_3.selled_drug
    L10_3 = L9_3
    L9_3 = L9_3.format
    L11_3 = A2_3
    L12_3 = A4_3
    L13_3 = A2_3 * A3_3
    L9_3, L10_3, L11_3, L12_3, L13_3 = L9_3(L10_3, L11_3, L12_3, L13_3)
    L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
  end
  L8_2 = Internal
  L8_2 = L8_2.HasItem
  L9_2 = L2_2
  L10_2 = A0_2
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L10_2 = debugPrint
    L11_2 = "No item "
    L12_2 = A0_2
    L11_2 = L11_2 .. L12_2
    L10_2(L11_2)
    return
  end
  L10_2 = L4_2 or L10_2
  if not (L4_2 < L9_2) or not L4_2 then
    L10_2 = L9_2
  end
  L11_2 = L7_2
  L12_2 = L2_2
  L13_2 = A0_2
  L14_2 = L10_2
  L15_2 = A1_2
  L16_2 = L6_2.label
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
end
L0_1(L1_1, L2_1)
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L0_2 = GetResourceState
  L1_2 = "origen_police"
  L0_2 = L0_2(L1_2)
  if "started" == L0_2 then
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = {}
      L1_2 = pairs
      L2_2 = exports
      L2_2 = L2_2.origen_police
      L3_2 = L2_2
      L2_2 = L2_2.GetConfig
      L4_2 = "JobCategory"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2 = L2_2.police
      L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
      for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
        L7_2 = Framework
        L7_2 = L7_2.Functions
        L7_2 = L7_2.GetPlayersOnDuty
        L8_2 = L6_2.name
        L7_2, L8_2 = L7_2(L8_2)
        L9_2 = 1
        L10_2 = #L7_2
        L11_2 = 1
        for L12_2 = L9_2, L10_2, L11_2 do
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L0_2
          L15_2 = L7_2[L12_2]
          L13_2(L14_2, L15_2)
        end
      end
      return L0_2
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = exports
        L0_2 = L0_2.origen_police
        L1_2 = L0_2
        L0_2 = L0_2.GetPlayersInDuty
        L2_2 = "police"
        return L0_2(L1_2, L2_2)
      end
    end
  else
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "qb-core" == L0_2 then
      L0_2 = Framework
      L0_2 = L0_2.Functions
      L0_2 = L0_2.GetPlayersOnDuty
      L1_2 = "police"
      return L0_2(L1_2)
    else
      L0_2 = Config
      L0_2 = L0_2.Framework
      if "esx" == L0_2 then
        L0_2 = Framework
        L0_2 = L0_2.GetExtendedPlayers
        L1_2 = "job"
        L2_2 = "police"
        return L0_2(L1_2, L2_2)
      end
    end
  end
end
GetPolices = L0_1
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:SyncPedAnim"
function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2, A8_2, A9_2, A10_2, A11_2)
  local L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  if -1 == A0_2 then
    L12_2 = TriggerClientEvent
    L13_2 = "origen_ilegal:client:SyncPedAnim"
    L14_2 = -1
    L15_2 = A1_2
    L16_2 = A2_2
    L17_2 = A3_2
    L18_2 = A4_2
    L19_2 = A5_2
    L20_2 = A6_2
    L21_2 = A7_2
    L22_2 = A8_2
    L23_2 = A9_2
    L24_2 = A10_2
    L25_2 = A11_2
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  else
    L12_2 = 1
    L13_2 = #A0_2
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = TriggerClientEvent
      L17_2 = "origen_ilegal:client:SyncPedAnim"
      L18_2 = A0_2[L15_2]
      L19_2 = A1_2
      L20_2 = A2_2
      L21_2 = A3_2
      L22_2 = A4_2
      L23_2 = A5_2
      L24_2 = A6_2
      L25_2 = A7_2
      L26_2 = A8_2
      L27_2 = A9_2
      L28_2 = A10_2
      L29_2 = A11_2
      L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    end
  end
end
L0_1(L1_1, L2_1)
