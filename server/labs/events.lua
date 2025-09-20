local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:EnterLab"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = GetLab
  L4_2 = A1_2.code
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = debugPrint
    L5_2 = "Lab exist and is not nil"
    L4_2(L5_2)
    L4_2 = L3_2.Functions
    L4_2 = L4_2.EnterPlayer
    L5_2 = L2_2
    L4_2(L5_2)
  else
    L4_2 = debugPrint
    L5_2 = "Lab does not exist"
    L4_2(L5_2)
    L4_2 = CreateLab
    L5_2 = A1_2
    L6_2 = true
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
    L4_2 = L3_2.Functions
    L4_2 = L4_2.EnterPlayer
    L5_2 = L2_2
    L4_2(L5_2)
  end
  L4_2 = L3_2.Guards
  if not L4_2 then
    L4_2 = L3_2.Data
    L4_2 = L4_2.ipl
    if L4_2 then
      L4_2 = L3_2.Data
      L4_2 = L4_2.ipl
      L4_2 = L4_2.security
      if L4_2 then
        L3_2.Guards = true
        L4_2 = L3_2.Data
        L4_2 = L4_2.ipl
        L5_2 = true
        return L4_2, L5_2
      end
    end
  end
  L4_2 = GetPlayerPed
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetEntityRoutingBucket
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.Data
  L6_2 = L6_2.ipl
  return L6_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:server:ExitLab"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = source
  L2_2 = GetLab
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Functions
    L3_2 = L3_2.ExitPlayer
    L4_2 = L1_2
    L3_2(L4_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:BuyUpgrade"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = GetLab
  L4_2 = A1_2.code
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2.upgrade
    if L4_2 then
      goto lbl_17
    end
  end
  L4_2 = Lang
  L5_2 = Config
  L5_2 = L5_2.Locales
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.notifications
  L4_2 = L4_2.error
  do return L4_2 end
  ::lbl_17::
  L4_2 = FW_GetPlayer
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = Config
  L5_2 = L5_2.Labs
  L6_2 = L3_2.Data
  L6_2 = L6_2.type
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.Prices
  L6_2 = A1_2.upgrade
  L5_2 = L5_2[L6_2]
  L6_2 = L3_2.Data
  L6_2 = L6_2.type
  if "meth" == L6_2 then
    L6_2 = A1_2.upgrade
    if "upgrade" == L6_2 then
      L6_2 = L3_2.Data
      L6_2 = L6_2.ipl
      L6_2 = L6_2.basic
      if not L6_2 then
        L6_2 = "No puedes comprar la mejora de maquinaria sin tener maquinaria"
        return L6_2
      end
    end
  end
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A0_3 then
      L1_3 = L3_2.Data
      L1_3 = L1_3.ipl
      L2_3 = A1_2.upgrade
      L1_3[L2_3] = true
      L1_3 = A1_2.upgrade
      if "security" == L1_3 then
        L3_2.Guards = true
      end
      L1_3 = L3_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = 1
      L2_3 = L3_2.Players
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = TriggerClientEvent
        L6_3 = "origen_ilegal:client:UpdateLabIPL"
        L7_3 = L3_2.Players
        L7_3 = L7_3[L4_3]
        L8_3 = "BuyUpgrade"
        L9_3 = A1_2.upgrade
        L10_3 = L3_2.Data
        L10_3 = L10_3.type
        L11_3 = L3_2.Data
        L11_3 = L11_3.code
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
      L1_3 = true
      return L1_3
    else
      L1_3 = Lang
      L2_3 = Config
      L2_3 = L2_3.Locales
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.notifications
      L1_3 = L1_3.nomoney
      return L1_3
    end
  end
  L7_2 = Config
  L7_2 = L7_2.PayWithBlackMoney
  L7_2 = L7_2.upgrades
  if L7_2 then
    L7_2 = Custom
    L7_2 = L7_2.RemoveBlackMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  else
    L7_2 = Custom
    L7_2 = L7_2.RemoveMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:OpenLabLaptop"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = GetLab
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_2.Data
  L5_2 = L5_2.type
  L6_2 = L4_2.Data
  L6_2 = L6_2.existences
  L7_2 = L4_2.Laptop
  if L7_2 then
    L7_2 = tonumber
    L8_2 = L4_2.Laptop
    L7_2 = L7_2(L8_2)
    L8_2 = GetPlayerPed
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = GetEntityCoords
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2 - A2_2
    L10_2 = #L10_2
    if L10_2 < 2.0 or L7_2 == L3_2 then
      L10_2 = debugPrint
      L11_2 = "Lab is reset because the player is near the laptop or is the same player"
      L10_2(L11_2)
      L4_2.Laptop = nil
    else
      L10_2 = false
      return L10_2
    end
  end
  L4_2.Laptop = L3_2
  L7_2 = L4_2.Data
  return L7_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:CloseLabLaptop"
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = GetLab
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2.Laptop = nil
  end
end
L0_1(L1_1, L2_1)
L0_1 = {}
L1_1 = 0
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:GetLabsCoords"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = os
  L2_2 = L2_2.time
  L2_2 = L2_2()
  L3_2 = L1_1
  L2_2 = L2_2 - L3_2
  if L2_2 < 60 then
    L2_2 = A1_2
    L3_2 = L0_1
    L2_2(L3_2)
    return
  end
  L2_2 = GetGangs
  L2_2 = L2_2()
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = 1
    L11_2 = L9_2.Data
    L11_2 = L11_2.territories
    L11_2 = #L11_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = 1
      L15_2 = L9_2.Data
      L15_2 = L15_2.territories
      L15_2 = L15_2[L13_2]
      L15_2 = L15_2.markers
      L15_2 = #L15_2
      L16_2 = 1
      for L17_2 = L14_2, L15_2, L16_2 do
        L18_2 = L9_2.Data
        L18_2 = L18_2.territories
        L18_2 = L18_2[L13_2]
        L18_2 = L18_2.markers
        L18_2 = L18_2[L17_2]
        L18_2 = L18_2.type
        if "weed" == L18_2 then
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = L3_2
          L20_2 = {}
          L21_2 = L9_2.Data
          L21_2 = L21_2.territories
          L21_2 = L21_2[L13_2]
          L21_2 = L21_2.markers
          L21_2 = L21_2[L17_2]
          L21_2 = L21_2.x
          L20_2.x = L21_2
          L21_2 = L9_2.Data
          L21_2 = L21_2.territories
          L21_2 = L21_2[L13_2]
          L21_2 = L21_2.markers
          L21_2 = L21_2[L17_2]
          L21_2 = L21_2.y
          L20_2.y = L21_2
          L21_2 = L9_2.Data
          L21_2 = L21_2.territories
          L21_2 = L21_2[L13_2]
          L21_2 = L21_2.markers
          L21_2 = L21_2[L17_2]
          L21_2 = L21_2.z
          L20_2.z = L21_2
          L21_2 = L9_2.Data
          L21_2 = L21_2.territories
          L21_2 = L21_2[L13_2]
          L21_2 = L21_2.markers
          L21_2 = L21_2[L17_2]
          L21_2 = L21_2.code
          L20_2.code = L21_2
          L21_2 = L9_2.Data
          L21_2 = L21_2.id
          L20_2.gang = L21_2
          L18_2(L19_2, L20_2)
        end
      end
    end
  end
  L0_1 = L3_2
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:BuyWeedModule"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = GetLab
  L4_2 = A1_2.code
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.error
    return L4_2
  end
  L4_2 = FW_GetPlayer
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.id
  if L5_2 then
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.weed
    L5_2 = L5_2.Prices
    L5_2 = L5_2.replant
    if L5_2 then
      goto lbl_32
    end
  end
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.weed
  L5_2 = L5_2.Prices
  L5_2 = L5_2.plant
  ::lbl_32::
  L6_2 = A1_2.id
  if not L6_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.ipl
    L6_2 = L6_2.plants
    L6_2 = #L6_2
    if L6_2 >= 9 then
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.maxmodule
      return L6_2
    end
  end
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A0_3 then
      L1_3 = A1_2.id
      if L1_3 then
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.plants
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.stage = "small"
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.plants
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L2_3 = os
        L2_3 = L2_3.time
        L2_3 = L2_3()
        L1_3.time = L2_3
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.plants
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.uncollectable = true
      else
        L1_3 = table
        L1_3 = L1_3.insert
        L2_3 = L3_2.Data
        L2_3 = L2_3.ipl
        L2_3 = L2_3.plants
        L3_3 = {}
        L3_3.stage = "small"
        L4_3 = os
        L4_3 = L4_3.time
        L4_3 = L4_3()
        L3_3.time = L4_3
        L3_3.uncollectable = true
        L1_3(L2_3, L3_3)
      end
      L1_3 = 1
      L2_3 = L3_2.Players
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = TriggerClientEvent
        L6_3 = "origen_ilegal:client:UpdateLabIPL"
        L7_3 = L3_2.Players
        L7_3 = L7_3[L4_3]
        L8_3 = "WeedPlants"
        L9_3 = L3_2.Data
        L9_3 = L9_3.ipl
        L9_3 = L9_3.plants
        L10_3 = "weed"
        L11_3 = L3_2.Data
        L11_3 = L11_3.code
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
      L1_3 = L3_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    else
      L1_3 = Lang
      L2_3 = Config
      L2_3 = L2_3.Locales
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.notifications
      L1_3 = L1_3.no_money
      return L1_3
    end
  end
  L7_2 = Config
  L7_2 = L7_2.PayWithBlackMoney
  L7_2 = L7_2.modules
  if L7_2 then
    L7_2 = Custom
    L7_2 = L7_2.RemoveBlackMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  else
    L7_2 = Custom
    L7_2 = L7_2.RemoveMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:CutWeed"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = tonumber
    L4_2 = L2_2.Data
    L4_2 = L4_2.ipl
    L4_2 = L4_2.dry
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = os
        L3_2 = L3_2.time
        L3_2 = L3_2()
        L4_2 = false
        L5_2 = L2_2.Data
        L5_2 = L5_2.ipl
        if L5_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.ipl
          L5_2 = L5_2.plants
          if L5_2 then
            L5_2 = L2_2.Data
            L5_2 = L5_2.ipl
            L5_2 = L5_2.plants
            L6_2 = A1_2.id
            L5_2 = L5_2[L6_2]
            if L5_2 then
              L5_2 = L2_2.Data
              L5_2 = L5_2.ipl
              L5_2 = L5_2.plants
              L6_2 = A1_2.id
              L5_2 = L5_2[L6_2]
              L5_2 = L5_2.stage
              if "cutted" ~= L5_2 then
                L5_2 = Config
                L5_2 = L5_2.Labs
                L5_2 = L5_2.weed
                L5_2 = L5_2.Amounts
                L5_2 = L5_2.Cut
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.plants
                L7_2 = A1_2.id
                L6_2 = L6_2[L7_2]
                L6_2 = L6_2.stage
                L5_2 = L5_2[L6_2]
                L5_2 = L5_2 + 0
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.ventilation
                if L6_2 then
                  L6_2 = Config
                  L6_2 = L6_2.Labs
                  L6_2 = L6_2.weed
                  L6_2 = L6_2.Amounts
                  L6_2 = L6_2.Upgrades
                  L6_2 = L6_2.Ventilation
                  L6_2 = L5_2 * L6_2
                  L6_2 = L6_2 / 100
                  L5_2 = L5_2 + L6_2
                end
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.ultraviolet
                if L6_2 then
                  L6_2 = Config
                  L6_2 = L6_2.Labs
                  L6_2 = L6_2.weed
                  L6_2 = L6_2.Amounts
                  L6_2 = L6_2.Upgrades
                  L6_2 = L6_2.Ultraviolet
                  L6_2 = L5_2 * L6_2
                  L6_2 = L6_2 / 100
                  L5_2 = L5_2 + L6_2
                end
                L6_2 = math
                L6_2 = L6_2.floor
                L7_2 = L5_2
                L6_2 = L6_2(L7_2)
                L5_2 = L6_2
                L6_2 = L2_2.Data
                L6_2 = L6_2.existences
                L6_2 = L6_2.cutted
                L6_2 = L6_2.amount
                L6_2 = L6_2 + L5_2
                L7_2 = L2_2.Data
                L7_2 = L7_2.existences
                L7_2 = L7_2.cutted
                L7_2 = L7_2.max
                if L6_2 <= L7_2 then
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.existences
                  L6_2 = L6_2.cutted
                  L7_2 = L2_2.Data
                  L7_2 = L7_2.existences
                  L7_2 = L7_2.cutted
                  L7_2 = L7_2.amount
                  L7_2 = L7_2 + L5_2
                  L6_2.amount = L7_2
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.ipl
                  L6_2 = L6_2.plants
                  L7_2 = A1_2.id
                  L6_2 = L6_2[L7_2]
                  L6_2.stage = "cutted"
                  L4_2 = true
                end
              end
              if L4_2 then
                L5_2 = 1
                L6_2 = L2_2.Players
                L6_2 = #L6_2
                L7_2 = 1
                for L8_2 = L5_2, L6_2, L7_2 do
                  L9_2 = TriggerClientEvent
                  L10_2 = "origen_ilegal:client:UpdateLabIPL"
                  L11_2 = L2_2.Players
                  L11_2 = L11_2[L8_2]
                  L12_2 = "WeedPlants"
                  L13_2 = L2_2.Data
                  L13_2 = L13_2.ipl
                  L13_2 = L13_2.plants
                  L14_2 = "weed"
                  L15_2 = L2_2.Data
                  L15_2 = L15_2.code
                  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
                end
                L5_2 = L2_2.Functions
                L5_2 = L5_2.Update
                L5_2()
              end
            end
          end
        end
        if L4_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.existences
          return L5_2
        else
          L5_2 = Lang
          L6_2 = Config
          L6_2 = L6_2.Locales
          L5_2 = L5_2[L6_2]
          L5_2 = L5_2.notifications
          L5_2 = L5_2.nospacestash
          return L5_2
        end
    end
  end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.inpackaging
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:DryWeed"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.dry
    if L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.dry
      if true == L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.package
        if not L3_2 then
          L3_2 = L2_2.Data
          L3_2 = L3_2.ipl
          L4_2 = os
          L4_2 = L4_2.time
          L4_2 = L4_2()
          L3_2.dry = L4_2
          L3_2 = L2_2.Functions
          L3_2 = L3_2.Update
          L3_2()
          L3_2 = L2_2.Data
          L3_2 = L3_2.ipl
          L3_2 = L3_2.dry
          return L3_2
      end
      else
        L3_2 = Lang
        L4_2 = Config
        L4_2 = L4_2.Locales
        L3_2 = L3_2[L4_2]
        L3_2 = L3_2.notifications
        L3_2 = L3_2.drying
        return L3_2
      end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.drymodule
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:PackageWeed"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = tonumber
    L4_2 = L2_2.Data
    L4_2 = L4_2.ipl
    L4_2 = L4_2.dry
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L3_2.package = L4_2
        L3_2 = L2_2.Functions
        L3_2 = L3_2.Update
        L3_2()
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.package
        return L3_2
    end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.drying
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:BuyMethWorker"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = GetLab
  L4_2 = A1_2.code
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.error
    return L4_2
  end
  L4_2 = FW_GetPlayer
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.id
  if L5_2 then
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.meth
    L5_2 = L5_2.Prices
    L5_2 = L5_2.renew
    if L5_2 then
      goto lbl_32
    end
  end
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.meth
  L5_2 = L5_2.Prices
  L5_2 = L5_2.worker
  ::lbl_32::
  L6_2 = L3_2.Data
  L6_2 = L6_2.ipl
  L6_2 = L6_2.basic
  if not L6_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.ipl
    L6_2 = L6_2.upgrade
    if not L6_2 then
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.nomachinery
      return L6_2
    end
  end
  L6_2 = A1_2.id
  if not L6_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.ipl
    L6_2 = L6_2.workers
    L6_2 = #L6_2
    if L6_2 >= 8 then
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.maxoperators
      return L6_2
    end
  end
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A0_3 then
      L1_3 = A1_2.id
      if L1_3 then
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.stage = "working"
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L2_3 = os
        L2_3 = L2_3.time
        L2_3 = L2_3()
        L1_3.time = L2_3
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.uncollectable = true
      else
        L1_3 = table
        L1_3 = L1_3.insert
        L2_3 = L3_2.Data
        L2_3 = L2_3.ipl
        L2_3 = L2_3.workers
        L3_3 = {}
        L3_3.stage = "working"
        L4_3 = os
        L4_3 = L4_3.time
        L4_3 = L4_3()
        L3_3.time = L4_3
        L3_3.uncollectable = true
        L1_3(L2_3, L3_3)
      end
      L1_3 = 1
      L2_3 = L3_2.Players
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = TriggerClientEvent
        L6_3 = "origen_ilegal:client:UpdateLabIPL"
        L7_3 = L3_2.Players
        L7_3 = L7_3[L4_3]
        L8_3 = "MethWorkers"
        L9_3 = L3_2.Data
        L9_3 = L9_3.ipl
        L9_3 = L9_3.workers
        L10_3 = "meth"
        L11_3 = L3_2.Data
        L11_3 = L11_3.code
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
      L1_3 = L3_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    else
      L1_3 = Lang
      L2_3 = Config
      L2_3 = L2_3.Locales
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.notifications
      L1_3 = L1_3.nomoney
      return L1_3
    end
  end
  L7_2 = Config
  L7_2 = L7_2.PayWithBlackMoney
  L7_2 = L7_2.modules
  if L7_2 then
    L7_2 = Custom
    L7_2 = L7_2.RemoveBlackMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  else
    L7_2 = Custom
    L7_2 = L7_2.RemoveMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:CollectMeth"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.cooking
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = os
        L3_2 = L3_2.time
        L3_2 = L3_2()
        L4_2 = false
        L5_2 = L2_2.Data
        L5_2 = L5_2.ipl
        if L5_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.ipl
          L5_2 = L5_2.workers
          if L5_2 then
            L5_2 = L2_2.Data
            L5_2 = L5_2.ipl
            L5_2 = L5_2.workers
            L6_2 = A1_2.id
            L5_2 = L5_2[L6_2]
            if L5_2 then
              L5_2 = L2_2.Data
              L5_2 = L5_2.ipl
              L5_2 = L5_2.workers
              L6_2 = A1_2.id
              L5_2 = L5_2[L6_2]
              L5_2 = L5_2.stage
              if "collected" ~= L5_2 then
                L5_2 = Config
                L5_2 = L5_2.Labs
                L5_2 = L5_2.meth
                L5_2 = L5_2.Amounts
                L5_2 = L5_2.Collect
                L5_2 = L5_2 + 0
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.upgrade
                if L6_2 then
                  L6_2 = Config
                  L6_2 = L6_2.Labs
                  L6_2 = L6_2.meth
                  L6_2 = L6_2.Amounts
                  L6_2 = L6_2.Upgrade
                  L6_2 = L5_2 * L6_2
                  L6_2 = L6_2 / 100
                  L5_2 = L5_2 + L6_2
                end
                L6_2 = math
                L6_2 = L6_2.floor
                L7_2 = L5_2
                L6_2 = L6_2(L7_2)
                L5_2 = L6_2
                L6_2 = L2_2.Data
                L6_2 = L6_2.existences
                L6_2 = L6_2.chemicals
                L6_2 = L6_2.amount
                L6_2 = L6_2 + L5_2
                L7_2 = L2_2.Data
                L7_2 = L7_2.existences
                L7_2 = L7_2.chemicals
                L7_2 = L7_2.max
                if L6_2 <= L7_2 then
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.existences
                  L6_2 = L6_2.chemicals
                  L7_2 = L2_2.Data
                  L7_2 = L7_2.existences
                  L7_2 = L7_2.chemicals
                  L7_2 = L7_2.amount
                  L7_2 = L7_2 + L5_2
                  L6_2.amount = L7_2
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.ipl
                  L6_2 = L6_2.workers
                  L7_2 = A1_2.id
                  L6_2 = L6_2[L7_2]
                  L6_2.stage = "collected"
                  L4_2 = true
                end
              end
              if L4_2 then
                L5_2 = 1
                L6_2 = L2_2.Players
                L6_2 = #L6_2
                L7_2 = 1
                for L8_2 = L5_2, L6_2, L7_2 do
                  L9_2 = TriggerClientEvent
                  L10_2 = "origen_ilegal:client:UpdateLabIPL"
                  L11_2 = L2_2.Players
                  L11_2 = L11_2[L8_2]
                  L12_2 = "MethWorkers"
                  L13_2 = L2_2.Data
                  L13_2 = L13_2.ipl
                  L13_2 = L13_2.workers
                  L14_2 = "meth"
                  L15_2 = L2_2.Data
                  L15_2 = L15_2.code
                  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
                end
                L5_2 = L2_2.Functions
                L5_2 = L5_2.Update
                L5_2()
              end
            end
          end
        end
        if L4_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.existences
          return L5_2
        else
          L5_2 = Lang
          L6_2 = Config
          L6_2 = L6_2.Locales
          L5_2 = L5_2[L6_2]
          L5_2 = L5_2.notifications
          L5_2 = L5_2.nospacestash
          return L5_2
        end
    end
  end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.inpackaging
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:CookMeth"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.cooking
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.workers
        L3_2 = #L3_2
        if L3_2 < 2 then
          L3_2 = Lang
          L4_2 = Config
          L4_2 = L4_2.Locales
          L3_2 = L3_2[L4_2]
          L3_2 = L3_2.notifications
          L3_2 = L3_2.nocooker
          return L3_2
        end
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L3_2.cooking = L4_2
        L3_2 = L2_2.Functions
        L3_2 = L3_2.Update
        L3_2()
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.cooking
        return L3_2
    end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.cooking
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:PackageMeth"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.cooking
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.workers
        L3_2 = #L3_2
        if L3_2 < 3 then
          L3_2 = Lang
          L4_2 = Config
          L4_2 = L4_2.Locales
          L3_2 = L3_2[L4_2]
          L3_2 = L3_2.notifications
          L3_2 = L3_2.nopacker
          return L3_2
        end
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L3_2.package = L4_2
        L3_2 = L2_2.Functions
        L3_2 = L3_2.Update
        L3_2()
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.package
        return L3_2
    end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.packaging
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:BuyCokeWorker"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = GetLab
  L4_2 = A1_2.code
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.error
    return L4_2
  end
  L4_2 = FW_GetPlayer
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.id
  if L5_2 then
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.coke
    L5_2 = L5_2.Prices
    L5_2 = L5_2.renew
    if L5_2 then
      goto lbl_32
    end
  end
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.coke
  L5_2 = L5_2.Prices
  L5_2 = L5_2.worker
  ::lbl_32::
  L6_2 = A1_2.id
  if not L6_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.ipl
    L6_2 = L6_2.workers
    L6_2 = #L6_2
    if L6_2 >= 9 then
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.maxworkers
      return L6_2
    end
  end
  L6_2 = A1_2.id
  if not L6_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.ipl
    L6_2 = L6_2.workers
    L6_2 = #L6_2
    if L6_2 >= 7 then
      L6_2 = L3_2.Data
      L6_2 = L6_2.ipl
      L6_2 = L6_2.upgrade
      if not L6_2 then
        L6_2 = Lang
        L7_2 = Config
        L7_2 = L7_2.Locales
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.notifications
        L6_2 = L6_2.maxoperatorscoke
        return L6_2
      end
    end
  end
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A0_3 then
      L1_3 = A1_2.id
      if L1_3 then
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.stage = "working"
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L2_3 = os
        L2_3 = L2_3.time
        L2_3 = L2_3()
        L1_3.time = L2_3
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.uncollectable = true
      else
        L1_3 = table
        L1_3 = L1_3.insert
        L2_3 = L3_2.Data
        L2_3 = L2_3.ipl
        L2_3 = L2_3.workers
        L3_3 = {}
        L3_3.stage = "working"
        L4_3 = os
        L4_3 = L4_3.time
        L4_3 = L4_3()
        L3_3.time = L4_3
        L3_3.uncollectable = true
        L1_3(L2_3, L3_3)
      end
      L1_3 = 1
      L2_3 = L3_2.Players
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = TriggerClientEvent
        L6_3 = "origen_ilegal:client:UpdateLabIPL"
        L7_3 = L3_2.Players
        L7_3 = L7_3[L4_3]
        L8_3 = "CokeWorkers"
        L9_3 = L3_2.Data
        L9_3 = L9_3.ipl
        L9_3 = L9_3.workers
        L10_3 = "coke"
        L11_3 = L3_2.Data
        L11_3 = L11_3.code
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
      L1_3 = L3_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    else
      L1_3 = Lang
      L2_3 = Config
      L2_3 = L2_3.Locales
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.notifications
      L1_3 = L1_3.nomoney
      return L1_3
    end
  end
  L7_2 = Config
  L7_2 = L7_2.PayWithBlackMoney
  L7_2 = L7_2.modules
  if L7_2 then
    L7_2 = Custom
    L7_2 = L7_2.RemoveBlackMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  else
    L7_2 = Custom
    L7_2 = L7_2.RemoveMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:CollectCoke"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.cooking
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = os
        L3_2 = L3_2.time
        L3_2 = L3_2()
        L4_2 = false
        L5_2 = L2_2.Data
        L5_2 = L5_2.ipl
        if L5_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.ipl
          L5_2 = L5_2.workers
          if L5_2 then
            L5_2 = L2_2.Data
            L5_2 = L5_2.ipl
            L5_2 = L5_2.workers
            L6_2 = A1_2.id
            L5_2 = L5_2[L6_2]
            if L5_2 then
              L5_2 = L2_2.Data
              L5_2 = L5_2.ipl
              L5_2 = L5_2.workers
              L6_2 = A1_2.id
              L5_2 = L5_2[L6_2]
              L5_2 = L5_2.stage
              if "collected" ~= L5_2 then
                L5_2 = Config
                L5_2 = L5_2.Labs
                L5_2 = L5_2.coke
                L5_2 = L5_2.Amounts
                L5_2 = L5_2.Collect
                L5_2 = L5_2 + 0
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.upgrade
                if L6_2 then
                  L6_2 = Config
                  L6_2 = L6_2.Labs
                  L6_2 = L6_2.coke
                  L6_2 = L6_2.Amounts
                  L6_2 = L6_2.Upgrade
                  L6_2 = L5_2 * L6_2
                  L6_2 = L6_2 / 100
                  L5_2 = L5_2 + L6_2
                end
                L6_2 = math
                L6_2 = L6_2.floor
                L7_2 = L5_2
                L6_2 = L6_2(L7_2)
                L5_2 = L6_2
                L6_2 = L2_2.Data
                L6_2 = L6_2.existences
                L6_2 = L6_2.cocaine_uncut
                L6_2 = L6_2.amount
                L6_2 = L6_2 + L5_2
                L7_2 = L2_2.Data
                L7_2 = L7_2.existences
                L7_2 = L7_2.cocaine_uncut
                L7_2 = L7_2.max
                if L6_2 <= L7_2 then
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.existences
                  L6_2 = L6_2.cocaine_uncut
                  L7_2 = L2_2.Data
                  L7_2 = L7_2.existences
                  L7_2 = L7_2.cocaine_uncut
                  L7_2 = L7_2.amount
                  L7_2 = L7_2 + L5_2
                  L6_2.amount = L7_2
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.ipl
                  L6_2 = L6_2.workers
                  L7_2 = A1_2.id
                  L6_2 = L6_2[L7_2]
                  L6_2.stage = "collected"
                  L4_2 = true
                end
              end
              if L4_2 then
                L5_2 = 1
                L6_2 = L2_2.Players
                L6_2 = #L6_2
                L7_2 = 1
                for L8_2 = L5_2, L6_2, L7_2 do
                  L9_2 = TriggerClientEvent
                  L10_2 = "origen_ilegal:client:UpdateLabIPL"
                  L11_2 = L2_2.Players
                  L11_2 = L11_2[L8_2]
                  L12_2 = "CokeWorkers"
                  L13_2 = L2_2.Data
                  L13_2 = L13_2.ipl
                  L13_2 = L13_2.workers
                  L14_2 = "coke"
                  L15_2 = L2_2.Data
                  L15_2 = L15_2.code
                  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
                end
                L5_2 = L2_2.Functions
                L5_2 = L5_2.Update
                L5_2()
              end
            end
          end
        end
        if L4_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.existences
          return L5_2
        else
          L5_2 = Lang
          L6_2 = Config
          L6_2 = L6_2.Locales
          L5_2 = L5_2[L6_2]
          L5_2 = L5_2.notifications
          L5_2 = L5_2.nospacestash
          return L5_2
        end
    end
  end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.inpackaging
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:CutCoke"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.cooking
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L3_2.cooking = L4_2
        L3_2 = L2_2.Functions
        L3_2 = L3_2.Update
        L3_2()
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.cooking
        return L3_2
    end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.cooking
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:PackageCoke"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.cooking
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.package
      if not L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.workers
        L3_2 = #L3_2
        if L3_2 < 2 then
          L3_2 = Lang
          L4_2 = Config
          L4_2 = L4_2.Locales
          L3_2 = L3_2[L4_2]
          L3_2 = L3_2.notifications
          L3_2 = L3_2.nopacker
          return L3_2
        end
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L3_2.package = L4_2
        L3_2 = L2_2.Functions
        L3_2 = L3_2.Update
        L3_2()
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.package
        return L3_2
    end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.packaging
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:BuyBunkerWorker"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = GetLab
  L4_2 = A1_2.code
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.error
    return L4_2
  end
  L4_2 = FW_GetPlayer
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.id
  if L5_2 then
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.bunker
    L5_2 = L5_2.Prices
    L5_2 = L5_2.renew
    if L5_2 then
      goto lbl_32
    end
  end
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.bunker
  L5_2 = L5_2.Prices
  L5_2 = L5_2.worker
  ::lbl_32::
  L6_2 = A1_2.id
  if not L6_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.ipl
    L6_2 = L6_2.workers
    L6_2 = #L6_2
    if L6_2 >= 10 then
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.maxbunkerworkers
      return L6_2
    end
  end
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A0_3 then
      L1_3 = A1_2.id
      if L1_3 then
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.stage = "working"
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L2_3 = os
        L2_3 = L2_3.time
        L2_3 = L2_3()
        L1_3.time = L2_3
        L1_3 = L3_2.Data
        L1_3 = L1_3.ipl
        L1_3 = L1_3.workers
        L2_3 = A1_2.id
        L1_3 = L1_3[L2_3]
        L1_3.uncollectable = true
      else
        L1_3 = table
        L1_3 = L1_3.insert
        L2_3 = L3_2.Data
        L2_3 = L2_3.ipl
        L2_3 = L2_3.workers
        L3_3 = {}
        L3_3.stage = "working"
        L4_3 = os
        L4_3 = L4_3.time
        L4_3 = L4_3()
        L3_3.time = L4_3
        L3_3.uncollectable = true
        L1_3(L2_3, L3_3)
      end
      L1_3 = 1
      L2_3 = L3_2.Players
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = TriggerClientEvent
        L6_3 = "origen_ilegal:client:UpdateLabIPL"
        L7_3 = L3_2.Players
        L7_3 = L7_3[L4_3]
        L8_3 = "BunkerWorkers"
        L9_3 = L3_2.Data
        L9_3 = L9_3.ipl
        L9_3 = L9_3.workers
        L10_3 = "bunker"
        L11_3 = L3_2.Data
        L11_3 = L11_3.code
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
      L1_3 = L3_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    else
      L1_3 = Lang
      L2_3 = Config
      L2_3 = L2_3.Locales
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3.notifications
      L1_3 = L1_3.nomoney
      return L1_3
    end
  end
  L7_2 = Config
  L7_2 = L7_2.PayWithBlackMoney
  L7_2 = L7_2.modules
  if L7_2 then
    L7_2 = Custom
    L7_2 = L7_2.RemoveBlackMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  else
    L7_2 = Custom
    L7_2 = L7_2.RemoveMoney
    L8_2 = L2_2
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L6_2
      L8_2 = true
      return L7_2(L8_2)
    else
      L7_2 = L6_2
      L8_2 = false
      return L7_2(L8_2)
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:CollectMaterials"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.building
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.mounting
      if not L3_2 then
        L3_2 = false
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L5_2 = L2_2.Data
        L5_2 = L5_2.ipl
        if L5_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.ipl
          L5_2 = L5_2.workers
          if L5_2 then
            L5_2 = L2_2.Data
            L5_2 = L5_2.ipl
            L5_2 = L5_2.workers
            L6_2 = A1_2.id
            L5_2 = L5_2[L6_2]
            if L5_2 then
              L5_2 = L2_2.Data
              L5_2 = L5_2.ipl
              L5_2 = L5_2.workers
              L6_2 = A1_2.id
              L5_2 = L5_2[L6_2]
              L5_2 = L5_2.stage
              if "collected" ~= L5_2 then
                L5_2 = Config
                L5_2 = L5_2.Labs
                L5_2 = L5_2.bunker
                L5_2 = L5_2.Amounts
                L5_2 = L5_2.Collect
                L5_2 = L5_2 + 0
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.upgrade
                if L6_2 then
                  L6_2 = Config
                  L6_2 = L6_2.Labs
                  L6_2 = L6_2.bunker
                  L6_2 = L6_2.Amounts
                  L6_2 = L6_2.Upgrade
                  L6_2 = L5_2 * L6_2
                  L6_2 = L6_2 / 100
                  L5_2 = L5_2 + L6_2
                end
                L6_2 = L2_2.Data
                L6_2 = L6_2.ipl
                L6_2 = L6_2.isolation
                if L6_2 then
                  L6_2 = Config
                  L6_2 = L6_2.Labs
                  L6_2 = L6_2.bunker
                  L6_2 = L6_2.Amounts
                  L6_2 = L6_2.Isolation
                  L6_2 = L5_2 * L6_2
                  L6_2 = L6_2 / 100
                  L5_2 = L5_2 + L6_2
                end
                L6_2 = math
                L6_2 = L6_2.floor
                L7_2 = L5_2
                L6_2 = L6_2(L7_2)
                L5_2 = L6_2
                L6_2 = L2_2.Data
                L6_2 = L6_2.existences
                L6_2 = L6_2.materials
                L6_2 = L6_2.amount
                L6_2 = L6_2 + L5_2
                L7_2 = L2_2.Data
                L7_2 = L7_2.existences
                L7_2 = L7_2.materials
                L7_2 = L7_2.max
                if L6_2 <= L7_2 then
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.existences
                  L6_2 = L6_2.materials
                  L7_2 = L2_2.Data
                  L7_2 = L7_2.existences
                  L7_2 = L7_2.materials
                  L7_2 = L7_2.amount
                  L7_2 = L7_2 + L5_2
                  L6_2.amount = L7_2
                  L6_2 = L2_2.Data
                  L6_2 = L6_2.ipl
                  L6_2 = L6_2.workers
                  L7_2 = A1_2.id
                  L6_2 = L6_2[L7_2]
                  L6_2.stage = "collected"
                  L3_2 = true
                end
              end
              if L3_2 then
                L5_2 = 1
                L6_2 = L2_2.Players
                L6_2 = #L6_2
                L7_2 = 1
                for L8_2 = L5_2, L6_2, L7_2 do
                  L9_2 = TriggerClientEvent
                  L10_2 = "origen_ilegal:client:UpdateLabIPL"
                  L11_2 = L2_2.Players
                  L11_2 = L11_2[L8_2]
                  L12_2 = "BunkerWorkers"
                  L13_2 = L2_2.Data
                  L13_2 = L13_2.ipl
                  L13_2 = L13_2.workers
                  L14_2 = "bunker"
                  L15_2 = L2_2.Data
                  L15_2 = L15_2.code
                  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
                end
                L5_2 = L2_2.Functions
                L5_2 = L5_2.Update
                L5_2()
              end
            end
          end
        end
        if L3_2 then
          L5_2 = L2_2.Data
          L5_2 = L5_2.existences
          return L5_2
        else
          L5_2 = Lang
          L6_2 = Config
          L6_2 = L6_2.Locales
          L5_2 = L5_2[L6_2]
          L5_2 = L5_2.notifications
          L5_2 = L5_2.nospacestash
          return L5_2
        end
    end
  end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.inpackaging
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:BuildParts"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Data
    L3_2 = L3_2.ipl
    L3_2 = L3_2.building
    if not L3_2 then
      L3_2 = L2_2.Data
      L3_2 = L3_2.ipl
      L3_2 = L3_2.mounting
      if not L3_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L4_2 = os
        L4_2 = L4_2.time
        L4_2 = L4_2()
        L3_2.building = L4_2
        L3_2 = L2_2.Functions
        L3_2 = L3_2.Update
        L3_2()
        L3_2 = L2_2.Data
        L3_2 = L3_2.ipl
        L3_2 = L3_2.building
        return L3_2
    end
    else
      L3_2 = Lang
      L4_2 = Config
      L4_2 = L4_2.Locales
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.notifications
      L3_2 = L3_2.building
      return L3_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "OsTime"
function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = os
  L2_2 = L2_2.time
  return L2_2()
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:MountWeapon"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = GetLab
  L3_2 = A1_2.code
  L2_2 = L2_2(L3_2)
  L3_2 = FW_GetPlayer
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L6_2 = L3_2.PlayerData
  L6_2 = L6_2.citizenid
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L2_2 and L4_2 then
    L5_2 = L2_2.Data
    L5_2 = L5_2.ipl
    L5_2 = L5_2.building
    if not L5_2 then
      L5_2 = L2_2.Data
      L5_2 = L5_2.ipl
      L5_2 = L5_2.mounting
      if not L5_2 then
        L5_2 = pairs
        L6_2 = L2_2.Data
        L6_2 = L6_2.existences
        L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
        for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
          L11_2 = L10_2.final
          if L11_2 then
            L11_2 = L10_2.amount
            if L11_2 > 0 then
              L11_2 = Lang
              L12_2 = Config
              L12_2 = L12_2.Locales
              L11_2 = L11_2[L12_2]
              L11_2 = L11_2.notifications
              L11_2 = L11_2.takeweapon
              return L11_2
            end
          end
        end
        L5_2 = false
        L6_2 = 1
        L7_2 = Config
        L7_2 = L7_2.BunkerWeapons
        L7_2 = #L7_2
        L8_2 = 1
        for L9_2 = L6_2, L7_2, L8_2 do
          L10_2 = Config
          L10_2 = L10_2.BunkerWeapons
          L10_2 = L10_2[L9_2]
          L10_2 = L10_2.weapon
          L11_2 = L10_2
          L10_2 = L10_2.upper
          L10_2 = L10_2(L11_2)
          L11_2 = A1_2.weapon
          L12_2 = L11_2
          L11_2 = L11_2.upper
          L11_2 = L11_2(L12_2)
          if L10_2 == L11_2 then
            L10_2 = Config
            L10_2 = L10_2.BunkerWeapons
            L5_2 = L10_2[L9_2]
            break
          end
        end
        if L5_2 then
          L6_2 = L5_2.level
          if 0 ~= L6_2 then
            L6_2 = L4_2.Data
            L6_2 = L6_2.skills
            L6_2 = L6_2.weapons
            if not L6_2 then
              do return Lang[Config.Locales].notifications.noxp end
            end
            L6_2 = L4_2.Data
            L6_2 = L6_2.skills
            L6_2 = L6_2.weapons
            L6_2 = L6_2.level
            L6_2 = L6_2 + 1
            L7_2 = L5_2.level
            if not (L6_2 >= L7_2) then
              do return Lang[Config.Locales].notifications.noxp end
            end
          end
          L6_2 = L2_2.Functions
          L6_2 = L6_2.RemoveExistence
          L7_2 = "parts"
          L8_2 = L5_2.parts
          L6_2 = L6_2(L7_2, L8_2)
          if L6_2 then
            L6_2 = L2_2.Data
            L6_2 = L6_2.ipl
            L7_2 = {}
            L8_2 = os
            L8_2 = L8_2.time
            L8_2 = L8_2()
            L7_2.time = L8_2
            L8_2 = L5_2.weapon
            L7_2.weapon = L8_2
            L8_2 = L5_2.needtime
            L7_2.needtime = L8_2
            L6_2.mounting = L7_2
            L6_2 = L2_2.Functions
            L6_2 = L6_2.Update
            L6_2()
            L6_2 = L4_2.Data
            L6_2 = L6_2.stats
            L6_2 = L6_2.weapons
            if L6_2 then
              L6_2 = L4_2.Functions
              L6_2 = L6_2.SetStat
              L7_2 = "weapons"
              L8_2 = {}
              L9_2 = L4_2.Data
              L9_2 = L9_2.stats
              L9_2 = L9_2.weapons
              L9_2 = L9_2.failed
              L8_2.failed = L9_2
              L9_2 = L4_2.Data
              L9_2 = L9_2.stats
              L9_2 = L9_2.weapons
              L9_2 = L9_2.success
              L9_2 = L9_2 + 1
              L8_2.success = L9_2
              L6_2(L7_2, L8_2)
            else
              L6_2 = L4_2.Functions
              L6_2 = L6_2.SetStat
              L7_2 = "weapons"
              L8_2 = {}
              L8_2.failed = 0
              L8_2.success = 1
              L6_2(L7_2, L8_2)
            end
            L6_2 = L4_2.Functions
            L6_2 = L6_2.AddExperience
            L7_2 = L5_2.experience
            L8_2 = "weapons"
            L6_2(L7_2, L8_2)
            L6_2 = L2_2.Data
            L6_2 = L6_2.ipl
            L6_2 = L6_2.mounting
            return L6_2
          else
            L6_2 = Lang
            L7_2 = Config
            L7_2 = L7_2.Locales
            L6_2 = L6_2[L7_2]
            L6_2 = L6_2.notifications
            L6_2 = L6_2.noparts
            do return L6_2 end
            goto lbl_195
            ::lbl_164::
            L6_2 = Lang
            L7_2 = Config
            L7_2 = L7_2.Locales
            L6_2 = L6_2[L7_2]
            L6_2 = L6_2.notifications
            L6_2 = L6_2.noxp
            return L6_2
          end
        else
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.noweapon
          return L6_2
        end
    end
    else
      L5_2 = Lang
      L6_2 = Config
      L6_2 = L6_2.Locales
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.notifications
      L5_2 = L5_2.building
      return L5_2
    end
  else
    L5_2 = Lang
    L6_2 = Config
    L6_2 = L6_2.Locales
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.notifications
    L5_2 = L5_2.noweapon
    return L5_2
  end
  ::lbl_195::
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:GetGangWeaponSkill"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.Data
    L4_2 = L4_2.skills
    L4_2 = L4_2.weapons
    if not L4_2 then
      L4_2 = {}
      L4_2.level = 0
      L4_2.experience = 0
    end
    return L4_2
  else
    L4_2 = false
    return L4_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = lib
L2_1 = L2_1.callback
L2_1 = L2_1.register
L3_1 = "origen_ilegal:server:collectLabItem"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2.code
  L4_2 = A1_2.count
  L5_2 = GetLab
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = Config
    L6_2 = L6_2.Labs
    L7_2 = L5_2.Data
    L7_2 = L7_2.type
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.final_item
    L8_2 = L5_2.Functions
    L8_2 = L8_2.CollectFinalItem
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2.success
    if L9_2 then
      L9_2 = Internal
      L9_2 = L9_2.AddItem
      L10_2 = L2_2
      L11_2 = L7_2
      L12_2 = L8_2.amount
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if not L9_2 then
        L10_2 = L5_2.Functions
        L10_2 = L10_2.AddExistence
        L11_2 = L8_2.itemName
        L12_2 = L8_2.amount
        L10_2(L11_2, L12_2)
        L10_2 = {}
        L10_2.success = false
        L11_2 = Lang
        L12_2 = Config
        L12_2 = L12_2.Locales
        L11_2 = L11_2[L12_2]
        L11_2 = L11_2.notifications
        L11_2 = L11_2.no_space_inventory
        L10_2.message = L11_2
        return L10_2
      end
    end
    return L8_2
  end
  L6_2 = {}
  L6_2.success = false
  L7_2 = Lang
  L8_2 = Config
  L8_2 = L8_2.Locales
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.notifications
  L7_2 = L7_2.error_lab_not_found
  L6_2.message = L7_2
  return L6_2
end
L2_1(L3_1, L4_1)
