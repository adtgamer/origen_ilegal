local L0_1, L1_1, L2_1
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:UpdateLabIPL"
function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if "WeedPlants" == A0_2 then
    L4_2 = exports
    L4_2 = L4_2.bob74_ipl
    L5_2 = L4_2
    L4_2 = L4_2.GetBikerWeedFarmObject
    L4_2 = L4_2(L5_2)
    L5_2 = 1
    L6_2 = #A1_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = "Plant"
      L10_2 = L8_2
      L9_2 = L9_2 .. L10_2
      L9_2 = L4_2[L9_2]
      if L9_2 then
        L9_2 = A1_2[L8_2]
        L9_2 = L9_2.stage
        if "cutted" ~= L9_2 then
          L9_2 = "Plant"
          L10_2 = L8_2
          L9_2 = L9_2 .. L10_2
          L9_2 = L4_2[L9_2]
          L9_2 = L9_2.Set
          L10_2 = "Plant"
          L11_2 = L8_2
          L10_2 = L10_2 .. L11_2
          L10_2 = L4_2[L10_2]
          L10_2 = L10_2.Stage
          L11_2 = A1_2[L8_2]
          L11_2 = L11_2.stage
          L10_2 = L10_2[L11_2]
          L11_2 = "Plant"
          L12_2 = L8_2
          L11_2 = L11_2 .. L12_2
          L11_2 = L4_2[L11_2]
          L11_2 = L11_2.Light
          L11_2 = L11_2.basic
          L12_2 = true
          L9_2(L10_2, L11_2, L12_2)
        else
          L9_2 = "Plant"
          L10_2 = L8_2
          L9_2 = L9_2 .. L10_2
          L9_2 = L4_2[L9_2]
          L9_2 = L9_2.Clear
          L9_2()
        end
      end
    end
  elseif "BuyUpgrade" == A0_2 then
    if "weed" == A2_2 then
      L4_2 = exports
      L4_2 = L4_2.bob74_ipl
      L5_2 = L4_2
      L4_2 = L4_2.GetBikerWeedFarmObject
      L4_2 = L4_2(L5_2)
      if "ultraviolet" == A1_2 then
        L5_2 = L4_2.Style
        L5_2 = L5_2.Set
        L6_2 = L4_2.Style
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "cams" == A1_2 then
        L5_2 = L4_2.Security
        L5_2 = L5_2.Set
        L6_2 = L4_2.Security
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "ventilation" == A1_2 then
        L5_2 = L4_2.Details
        L5_2 = L5_2.Enable
        L6_2 = L4_2.Details
        L6_2 = L6_2.fans
        L7_2 = true
        L8_2 = true
        L5_2(L6_2, L7_2, L8_2)
      end
      if "dry" == A1_2 then
        L5_2 = L4_2.Details
        L5_2 = L5_2.Enable
        L6_2 = L4_2.Details
        L6_2 = L6_2.production
        L7_2 = true
        L8_2 = true
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = L4_2.Details
        L5_2 = L5_2.Enable
        L6_2 = L4_2.Details
        L6_2 = L6_2.drying
        L7_2 = true
        L8_2 = true
        L5_2(L6_2, L7_2, L8_2)
      end
      if "security" == A1_2 and A3_2 then
        L5_2 = 1
        L6_2 = Config
        L6_2 = L6_2.Labs
        L6_2 = L6_2.weed
        L6_2 = L6_2.Guards
        L6_2 = #L6_2
        L7_2 = 1
        for L8_2 = L5_2, L6_2, L7_2 do
          L9_2 = SpawnGuard
          L10_2 = A3_2
          L11_2 = Config
          L11_2 = L11_2.Labs
          L11_2 = L11_2.weed
          L11_2 = L11_2.Guards
          L11_2 = L11_2[L8_2]
          L9_2(L10_2, L11_2)
        end
      end
    elseif "meth" == A2_2 then
      L4_2 = exports
      L4_2 = L4_2.bob74_ipl
      L5_2 = L4_2
      L4_2 = L4_2.GetBikerMethLabObject
      L4_2 = L4_2(L5_2)
      if "cams" == A1_2 then
        L5_2 = L4_2.Security
        L5_2 = L5_2.Set
        L6_2 = L4_2.Security
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "basic" == A1_2 then
        L5_2 = L4_2.Style
        L5_2 = L5_2.Set
        L6_2 = L4_2.Style
        L6_2 = L6_2.basic
        L7_2 = true
        L5_2(L6_2, L7_2)
      elseif "upgrade" == A1_2 then
        L5_2 = L4_2.Style
        L5_2 = L5_2.Set
        L6_2 = L4_2.Style
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "security" == A1_2 and A3_2 then
        L5_2 = 1
        L6_2 = Config
        L6_2 = L6_2.Labs
        L6_2 = L6_2.meth
        L6_2 = L6_2.Guards
        L6_2 = #L6_2
        L7_2 = 1
        for L8_2 = L5_2, L6_2, L7_2 do
          L9_2 = SpawnGuard
          L10_2 = A3_2
          L11_2 = Config
          L11_2 = L11_2.Labs
          L11_2 = L11_2.meth
          L11_2 = L11_2.Guards
          L11_2 = L11_2[L8_2]
          L9_2(L10_2, L11_2)
        end
      end
    elseif "coke" == A2_2 then
      L4_2 = exports
      L4_2 = L4_2.bob74_ipl
      L5_2 = L4_2
      L4_2 = L4_2.GetBikerCocaineObject
      L4_2 = L4_2(L5_2)
      if "cams" == A1_2 then
        L5_2 = L4_2.Security
        L5_2 = L5_2.Set
        L6_2 = L4_2.Security
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "upgrade" == A1_2 then
        L5_2 = 1
        L6_2 = 2
        L7_2 = 1
        for L8_2 = L5_2, L6_2, L7_2 do
          L9_2 = L4_2.Details
          L9_2 = L9_2.Enable
          L10_2 = L4_2.Details
          L11_2 = "cokeUpgrade"
          L12_2 = L8_2
          L11_2 = L11_2 .. L12_2
          L10_2 = L10_2[L11_2]
          L11_2 = true
          L12_2 = false
          L9_2(L10_2, L11_2, L12_2)
        end
        L5_2 = L4_2.Style
        L5_2 = L5_2.Set
        L6_2 = L4_2.Style
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "security" == A1_2 then
        L5_2 = L4_2.Security
        L5_2 = L5_2.Set
        L6_2 = L4_2.Security
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
        if A3_2 then
          L5_2 = 1
          L6_2 = Config
          L6_2 = L6_2.Labs
          L6_2 = L6_2.coke
          L6_2 = L6_2.Guards
          L6_2 = #L6_2
          L7_2 = 1
          for L8_2 = L5_2, L6_2, L7_2 do
            L9_2 = SpawnGuard
            L10_2 = A3_2
            L11_2 = Config
            L11_2 = L11_2.Labs
            L11_2 = L11_2.coke
            L11_2 = L11_2.Guards
            L11_2 = L11_2[L8_2]
            L9_2(L10_2, L11_2)
          end
        end
      end
    elseif "bunker" == A2_2 then
      L4_2 = exports
      L4_2 = L4_2.bob74_ipl
      L5_2 = L4_2
      L4_2 = L4_2.GetGunrunningBunkerObject
      L4_2 = L4_2(L5_2)
      if "upgrade" == A1_2 then
        L5_2 = L4_2.Tier
        L5_2 = L5_2.Set
        L6_2 = L4_2.Tier
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "isolation" == A1_2 then
        L5_2 = L4_2.Style
        L5_2 = L5_2.Set
        L6_2 = L4_2.Style
        L6_2 = L6_2.yellow
        L7_2 = true
        L5_2(L6_2, L7_2)
      end
      if "security" == A1_2 then
        L5_2 = L4_2.Security
        L5_2 = L5_2.Set
        L6_2 = L4_2.Security
        L6_2 = L6_2.upgrade
        L7_2 = true
        L5_2(L6_2, L7_2)
        if A3_2 then
          L5_2 = 1
          L6_2 = Config
          L6_2 = L6_2.Labs
          L6_2 = L6_2.bunker
          L6_2 = L6_2.Guards
          L6_2 = #L6_2
          L7_2 = 1
          for L8_2 = L5_2, L6_2, L7_2 do
            L9_2 = SpawnGuard
            L10_2 = A3_2
            L11_2 = Config
            L11_2 = L11_2.Labs
            L11_2 = L11_2.bunker
            L11_2 = L11_2.Guards
            L11_2 = L11_2[L8_2]
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  elseif "MethWorkers" == A0_2 then
    L4_2 = RenewWorkers
    L5_2 = A1_2
    L6_2 = "mp_m_meth_01"
    L7_2 = "meth"
    L4_2(L5_2, L6_2, L7_2)
  elseif "CokeWorkers" == A0_2 then
    L4_2 = RenewWorkers
    L5_2 = A1_2
    L6_2 = "mp_f_cocaine_01"
    L7_2 = "coke"
    L4_2(L5_2, L6_2, L7_2)
  elseif "BunkerWorkers" == A0_2 then
    L4_2 = RenewWorkers
    L5_2 = A1_2
    L6_2 = "ig_chef2"
    L7_2 = "bunker"
    L4_2(L5_2, L6_2, L7_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:OpenLabLaptop"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = GetEntityCoords
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = lib
  L3_2 = L3_2.callback
  L3_2 = L3_2.await
  L4_2 = "origen_ilegal:server:OpenLabLaptop"
  L5_2 = false
  L6_2 = A0_2
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = SendNUIMessage
    L5_2 = {}
    L5_2.action = "OpenLabLaptop"
    L5_2.data = L3_2
    L6_2 = Config
    L6_2 = L6_2.Labs
    L7_2 = L3_2.type
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.Prices
    L5_2.prices = L6_2
    L6_2 = Config
    L6_2 = L6_2.Inventory
    L5_2.inventory = L6_2
    L4_2(L5_2)
    L4_2 = SetNuiFocus
    L5_2 = true
    L6_2 = true
    L4_2(L5_2, L6_2)
  else
    L4_2 = Internal
    L4_2 = L4_2.ShowNotification
    L5_2 = Lang
    L6_2 = Config
    L6_2 = L6_2.Locales
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.notifications
    L5_2 = L5_2.using_laptop
    L4_2(L5_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "CloseLabLaptop"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = TriggerServerEvent
  L3_2 = "origen_ilegal:server:CloseLabLaptop"
  L4_2 = A0_2.code
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:UpdateLabLaptop"
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "UpdateLabLaptop"
  L2_2.data = A0_2
  L1_2(L2_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "GetBunkerWeapons"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = Config
  L3_2 = L3_2.BunkerWeapons
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
