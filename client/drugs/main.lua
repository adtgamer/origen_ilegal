local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = false
L1_1 = false
L2_1 = {}
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:selldrug"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = LocalPlayer
  L1_2 = L1_2.state
  L1_2 = L1_2.IsBusy
  if L1_2 then
    L1_2 = debugPrint
    L2_2 = "Already busy"
    return L1_2(L2_2)
  end
  L1_2 = LocalPlayer
  L1_2 = L1_2.state
  L1_2.IsBusy = true
  L1_2 = CantSellDrugs
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = LocalPlayer
    L1_2 = L1_2.state
    L1_2.IsBusy = false
    return
  end
  L1_2 = GetEntityCoords
  L2_2 = PlayerPedId
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L2_2()
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L2_2 = FW_GetClosestPed
  L3_2 = L1_2
  L4_2 = {}
  L5_2 = GetEntityModel
  L6_2 = PlayerPedId
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2()
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = PlayerPedId
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2()
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L4_2[8] = L12_2
  L4_2[9] = L13_2
  L4_2[10] = L14_2
  L4_2[11] = L15_2
  L4_2[12] = L16_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = Config
  L4_2 = L4_2.SellDistance
  if L3_2 < L4_2 and 0 ~= L2_2 and -1 ~= L2_2 then
    L4_2 = L0_1
    if L4_2 then
      L4_2 = L0_1
      if L2_2 == L4_2 then
        goto lbl_224
      end
    end
    L4_2 = IsEntityPositionFrozen
    L5_2 = PlayerPedId
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L5_2()
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    if not L4_2 then
      L4_2 = IsEntityPositionFrozen
      L5_2 = L0_1
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L4_2 = IsPedInAnyVehicle
        L5_2 = L2_2
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = GetEntityHealth
          L5_2 = L2_2
          L4_2 = L4_2(L5_2)
          if not (L4_2 <= 0) then
            L4_2 = IsPedAPlayer
            L5_2 = L2_2
            L4_2 = L4_2(L5_2)
            if not L4_2 then
              L4_2 = IsEntityPositionFrozen
              L5_2 = L2_2
              L4_2 = L4_2(L5_2)
              if not L4_2 then
                L4_2 = IsEntityPositionFrozen
                L5_2 = L2_2
                L4_2 = L4_2(L5_2)
                if 1 ~= L4_2 then
                  goto lbl_95
                end
              end
            end
          end
        end
        L4_2 = debugPrint
        L5_2 = "Ped is in a vehicle, dead, player or frozen"
        L4_2(L5_2)
        L4_2 = LocalPlayer
        L4_2 = L4_2.state
        L4_2.IsBusy = false
        do return end
        ::lbl_95::
        L4_2 = Config
        L4_2 = L4_2.BlacklistNPC
        L4_2 = L4_2.enable
        if L4_2 then
          L4_2 = GetEntityModel
          L5_2 = L2_2
          L4_2 = L4_2(L5_2)
          L5_2 = debugPrint
          L6_2 = "Ped model: "
          L7_2 = L4_2
          L6_2 = L6_2 .. L7_2
          L5_2(L6_2)
          L5_2 = Config
          L5_2 = L5_2.BlacklistNPC
          L5_2 = L5_2.models
          L5_2 = L5_2[L4_2]
          if L5_2 then
            L5_2 = debugPrint
            L6_2 = "Ped is blacklisted"
            L5_2(L6_2)
            L5_2 = LocalPlayer
            L5_2 = L5_2.state
            L5_2.IsBusy = false
            return
          end
        end
        L4_2 = L2_1
        L4_2 = L4_2[L2_2]
        if L4_2 then
          L4_2 = LocalPlayer
          L4_2 = L4_2.state
          L4_2.IsBusy = false
          return
        end
        L4_2 = L2_1
        L4_2[L2_2] = true
        L4_2 = math
        L4_2 = L4_2.random
        L5_2 = 1
        L6_2 = 100
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = Config
        L5_2 = L5_2.Drugs
        L5_2 = L5_2.Sell
        L5_2 = L5_2[A0_2]
        L5_2 = L5_2.Chance
        if L4_2 <= L5_2 then
          L5_2 = SellToPed
          L6_2 = L2_2
          L7_2 = L1_2
          L8_2 = A0_2
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = Internal
          L5_2 = L5_2.ShowNotification
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.sell_failed
          L5_2(L6_2)
          L5_2 = Config
          L5_2 = L5_2.Drugs
          L5_2 = L5_2.Sell
          L5_2 = L5_2[A0_2]
          L5_2 = L5_2.Chance
          L5_2 = L5_2 / 2
          if L4_2 >= L5_2 then
            L5_2 = GetPlayersLastVehicle
            L5_2 = L5_2()
            L6_2 = GetEntityCoords
            L7_2 = PlayerPedId
            L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2()
            L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
            if 0 ~= L5_2 then
              L7_2 = GetEntityCoords
              L8_2 = L5_2
              L7_2 = L7_2(L8_2)
              L7_2 = L7_2 - L6_2
              L7_2 = #L7_2
              if not (L7_2 > 30) then
                goto lbl_199
              end
            end
            L7_2 = Lang
            L8_2 = Config
            L8_2 = L8_2.Locales
            L7_2 = L7_2[L8_2]
            L7_2 = L7_2.general
            L7_2 = L7_2.dispatch_selldrugs_tittle
            L8_2 = "DRUGS"
            L9_2 = TriggerEvent
            L10_2 = "origen_ilegal:sendDispatch"
            L11_2 = L7_2
            L12_2 = nil
            L13_2 = L8_2
            L14_2 = L6_2
            L15_2 = false
            L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
            goto lbl_220
            ::lbl_199::
            L7_2 = Lang
            L8_2 = Config
            L8_2 = L8_2.Locales
            L7_2 = L7_2[L8_2]
            L7_2 = L7_2.general
            L7_2 = L7_2.dispatch_selldrugs_tittle
            L8_2 = Lang
            L9_2 = Config
            L9_2 = L9_2.Locales
            L8_2 = L8_2[L9_2]
            L8_2 = L8_2.general
            L8_2 = L8_2.dispatch_selldrugs_message
            L9_2 = "DRUGS"
            L10_2 = TriggerEvent
            L11_2 = "origen_ilegal:sendDispatch"
            L12_2 = L7_2
            L13_2 = L8_2
            L14_2 = L9_2
            L15_2 = L6_2
            L16_2 = L5_2
            L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
          end
          ::lbl_220::
          L5_2 = LocalPlayer
          L5_2 = L5_2.state
          L5_2.IsBusy = false
        end
    end
  end
  ::lbl_224::
  else
    L4_2 = LocalPlayer
    L4_2 = L4_2.state
    L4_2.IsBusy = false
  end
end
L3_1(L4_1, L5_1)
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = L0_1
  if L3_2 then
    L3_2 = LocalPlayer
    L3_2 = L3_2.state
    L3_2.IsBusy = false
    return
  end
  L3_2 = debugPrint
  L4_2 = "Selling drugs to ped: "
  L5_2 = A0_2
  L4_2 = L4_2 .. L5_2
  L3_2(L4_2)
  L0_1 = A0_2
  L3_2 = Citizen
  L3_2 = L3_2.CreateThread
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = nil
    while true do
      L1_3 = L1_1
      if L1_3 then
        break
      end
      L1_3 = Citizen
      L1_3 = L1_3.Wait
      L2_3 = 0
      L1_3(L2_3)
      L1_3 = origen_notify
      if L1_3 then
        L1_3 = notificacion
        if not L1_3 then
          L1_3 = exports
          L1_3 = L1_3.origen_notify
          L2_3 = L1_3
          L1_3 = L1_3.CreateHelp
          L3_3 = Lang
          L4_3 = Config
          L4_3 = L4_3.Locales
          L3_3 = L3_3[L4_3]
          L3_3 = L3_3.drawtext
          L3_3 = L3_3.origen_notify
          L3_3 = L3_3.E
          L4_3 = Lang
          L5_3 = Config
          L5_3 = L5_3.Locales
          L4_3 = L4_3[L5_3]
          L4_3 = L4_3.drawtext
          L4_3 = L4_3.origen_notify
          L4_3 = L4_3.cancel
          L1_3 = L1_3(L2_3, L3_3, L4_3)
          notificacion = L1_3
        end
      else
        L1_3 = Config
        L1_3 = L1_3.CustomNotify
        if L1_3 then
          L0_3 = true
          L1_3 = ShowHelpNotification
          L2_3 = Lang
          L3_3 = Config
          L3_3 = L3_3.Locales
          L2_3 = L2_3[L3_3]
          L2_3 = L2_3.drawtext
          L2_3 = L2_3.cancel
          L1_3(L2_3)
        else
          L1_3 = Config
          L1_3 = L1_3.Framework
          if "qb-core" == L1_3 then
            if not L0_3 then
              L1_3 = exports
              L1_3 = L1_3["qb-core"]
              L2_3 = L1_3
              L1_3 = L1_3.DrawText
              L3_3 = Lang
              L4_3 = Config
              L4_3 = L4_3.Locales
              L3_3 = L3_3[L4_3]
              L3_3 = L3_3.drawtext
              L3_3 = L3_3.cancel
              L1_3(L2_3, L3_3)
              L0_3 = true
            end
          else
            L1_3 = Config
            L1_3 = L1_3.Framework
            if "esx" == L1_3 then
              L0_3 = true
              L1_3 = Framework
              L1_3 = L1_3.ShowHelpNotification
              L2_3 = Lang
              L3_3 = Config
              L3_3 = L3_3.Locales
              L2_3 = L2_3[L3_3]
              L2_3 = L2_3.drawtext
              L2_3 = L2_3.cancel
              L1_3(L2_3)
            end
          end
        end
      end
      L1_3 = IsControlJustPressed
      L2_3 = 0
      L3_3 = 38
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L1_3 = true
        L1_1 = L1_3
        L1_3 = SetEntityAsNoLongerNeeded
        L2_3 = L0_1
        L1_3(L2_3)
        L1_3 = ClearPedTasks
        L2_3 = PlayerPedId
        L2_3, L3_3, L4_3, L5_3, L6_3, L7_3 = L2_3()
        L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
        L1_3 = ClearPedTasks
        L2_3 = L0_1
        L1_3(L2_3)
        L1_3 = FreezeEntityPosition
        L2_3 = PlayerPedId
        L2_3 = L2_3()
        L3_3 = false
        L1_3(L2_3, L3_3)
        L1_3 = FW_GetPlayerData
        L1_3 = L1_3()
        L2_3 = "Unknown"
        L3_3 = TriggerServerEvent
        L4_3 = "origen_police:server:AddNewEvidence"
        L5_3 = {}
        L5_3.type = "Drug"
        L6_3 = GetItemData
        L7_3 = A2_2
        L6_3 = L6_3(L7_3)
        L6_3 = L6_3.label
        L5_3.model = L6_3
        L6_3 = L1_3.citizenid
        if not L6_3 then
          L6_3 = nil
        end
        L5_3.adn = L6_3
        L6_3 = GetEntityCoords
        L7_3 = PlayerPedId
        L7_3 = L7_3()
        L6_3 = L6_3(L7_3)
        L5_3.coords = L6_3
        L3_3(L4_3, L5_3)
        L4_3 = A0_2
        L3_3 = L2_1
        L3_3[L4_3] = nil
      end
    end
    L1_3 = notificacion
    if L1_3 then
      L1_3 = exports
      L1_3 = L1_3.origen_notify
      L2_3 = L1_3
      L1_3 = L1_3.RemoveHelp
      L3_3 = notificacion
      L1_3(L2_3, L3_3)
      notificacion = nil
    end
    if L0_3 then
      L1_3 = Config
      L1_3 = L1_3.Framework
      if "qb-core" == L1_3 then
        L1_3 = exports
        L1_3 = L1_3["qb-core"]
        L2_3 = L1_3
        L1_3 = L1_3.HideText
        L1_3(L2_3)
        L0_3 = false
      end
    end
  end
  L3_2(L4_2)
  L3_2 = TaskLookAtEntity
  L4_2 = L0_1
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = 5500.0
  L7_2 = 2048
  L8_2 = 3
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = TaskTurnPedToFaceEntity
  L4_2 = L0_1
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = 5500
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = TaskLookAtEntity
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L0_1
  L6_2 = 5500.0
  L7_2 = 2048
  L8_2 = 3
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = TaskTurnPedToFaceEntity
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L0_1
  L6_2 = 5500
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = FreezeEntityPosition
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = FW_GetPlayersFromCoords
  L4_2 = A1_2
  L5_2 = 100
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = GetPlayerServerId
    L9_2 = L3_2[L7_2]
    L8_2 = L8_2(L9_2)
    L3_2[L7_2] = L8_2
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = GetPlayerServerId
  L7_2 = PlayerId
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2()
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L4_2 = NetworkGetNetworkIdFromEntity
  L5_2 = L0_1
  L4_2 = L4_2(L5_2)
  L5_2 = Citizen
  L5_2 = L5_2.Wait
  L6_2 = 1000
  L5_2(L6_2)
  L5_2 = L1_1
  if not L5_2 then
    L5_2 = SetEntityAsMissionEntity
    L6_2 = L0_1
    L7_2 = true
    L5_2(L6_2, L7_2)
    while true do
      L5_2 = HasAnimDictLoaded
      L6_2 = "mp_safehousevagos@"
      L5_2 = L5_2(L6_2)
      if L5_2 then
        break
      end
      L5_2 = RequestAnimDict
      L6_2 = "mp_safehousevagos@"
      L5_2(L6_2)
      L5_2 = Wait
      L6_2 = 5
      L5_2(L6_2)
    end
    while true do
      L5_2 = HasAnimDictLoaded
      L6_2 = "mp_common"
      L5_2 = L5_2(L6_2)
      if L5_2 then
        break
      end
      L5_2 = RequestAnimDict
      L6_2 = "mp_common"
      L5_2(L6_2)
      L5_2 = Wait
      L6_2 = 5
      L5_2(L6_2)
    end
    L5_2 = TaskPlayAnim
    L6_2 = PlayerPedId
    L6_2 = L6_2()
    L7_2 = "mp_safehousevagos@"
    L8_2 = "package_dropoff"
    L9_2 = 8.0
    L10_2 = 8.0
    L11_2 = 10000
    L12_2 = 50
    L13_2 = 0
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L5_2 = Citizen
    L5_2 = L5_2.Wait
    L6_2 = 2200
    L5_2(L6_2)
  end
  L5_2 = L1_1
  if not L5_2 then
    L5_2 = TriggerServerEvent
    L6_2 = "origen_ilegal:server:SyncPedAnim"
    L7_2 = L3_2
    L8_2 = L4_2
    L9_2 = "mp_common"
    L10_2 = "givetake1_a"
    L11_2 = 8.0
    L12_2 = 8.0
    L13_2 = 10000
    L14_2 = 50
    L15_2 = 0
    L16_2 = false
    L17_2 = false
    L18_2 = false
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L5_2 = Citizen
    L5_2 = L5_2.Wait
    L6_2 = 2500
    L5_2(L6_2)
  end
  L5_2 = L1_1
  if not L5_2 then
    L5_2 = TriggerServerEvent
    L6_2 = "origen_ilegal:server:SyncPedAnim"
    L7_2 = L3_2
    L8_2 = L4_2
    L9_2 = "mp_safehousevagos@"
    L10_2 = "package_dropoff"
    L11_2 = 8.0
    L12_2 = 8.0
    L13_2 = 10000
    L14_2 = 50
    L15_2 = 0
    L16_2 = false
    L17_2 = false
    L18_2 = false
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L5_2 = Citizen
    L5_2 = L5_2.Wait
    L6_2 = 2200
    L5_2(L6_2)
  end
  L5_2 = L1_1
  if not L5_2 then
    L5_2 = TaskPlayAnim
    L6_2 = PlayerPedId
    L6_2 = L6_2()
    L7_2 = "mp_common"
    L8_2 = "givetake1_a"
    L9_2 = 8.0
    L10_2 = 8.0
    L11_2 = 10000
    L12_2 = 50
    L13_2 = 0
    L14_2 = false
    L15_2 = false
    L16_2 = false
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L5_2 = Citizen
    L5_2 = L5_2.Wait
    L6_2 = 2500
    L5_2(L6_2)
  end
  L5_2 = SetEntityAsNoLongerNeeded
  L6_2 = L0_1
  L5_2(L6_2)
  L5_2 = ClearPedTasks
  L6_2 = PlayerPedId
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2()
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L5_2 = ClearPedTasks
  L6_2 = L0_1
  L5_2(L6_2)
  L5_2 = L1_1
  if not L5_2 then
    L5_2 = FW_GetPlayerData
    L5_2 = L5_2()
    L6_2 = math
    L6_2 = L6_2.random
    L7_2 = Config
    L7_2 = L7_2.Drugs
    L7_2 = L7_2.Sell
    L7_2 = L7_2[A2_2]
    L7_2 = L7_2.Price
    L7_2 = L7_2[1]
    L8_2 = Config
    L8_2 = L8_2.Drugs
    L8_2 = L8_2.Sell
    L8_2 = L8_2[A2_2]
    L8_2 = L8_2.Price
    L8_2 = L8_2[2]
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Config
    L7_2 = L7_2.Drugs
    L7_2 = L7_2.TerritoriesVeriation
    L7_2 = L7_2.enable
    if L7_2 then
      L7_2 = exports
      L7_2 = L7_2.origen_ilegal
      L8_2 = L7_2
      L7_2 = L7_2.GetMainCoords
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L7_2 - A1_2
        L8_2 = #L8_2
        if L8_2 then
          goto lbl_241
        end
      end
      L8_2 = 500
      ::lbl_241::
      L9_2 = Config
      L9_2 = L9_2.Gangs
      L9_2 = L9_2.TerritoryRadius
      if L8_2 < L9_2 then
        L9_2 = Config
        L9_2 = L9_2.Drugs
        L9_2 = L9_2.TerritoriesVeriation
        L9_2 = L9_2.ownTerritoryMultiplier
        L6_2 = L6_2 * L9_2
      else
        L9_2 = GetSprays
        L9_2 = L9_2()
        L10_2 = 1
        L11_2 = #L9_2
        L12_2 = 1
        for L13_2 = L10_2, L11_2, L12_2 do
          L14_2 = L9_2[L13_2]
          L14_2 = L14_2.coords
          L14_2 = L14_2.xyz
          L14_2 = L14_2 - A1_2
          L14_2 = #L14_2
          L15_2 = Config
          L15_2 = L15_2.Gangs
          L15_2 = L15_2.TerritoryRadius
          if L14_2 < L15_2 then
            L15_2 = L9_2[L13_2]
            L15_2 = L15_2.gang
            L16_2 = exports
            L16_2 = L16_2.origen_ilegal
            L17_2 = L16_2
            L16_2 = L16_2.GetGangID
            L16_2 = L16_2(L17_2)
            if L15_2 ~= L16_2 then
              L15_2 = Config
              L15_2 = L15_2.Drugs
              L15_2 = L15_2.TerritoriesVeriation
              L15_2 = L15_2.enemyTerritoryMultiplier
              L6_2 = L6_2 * L15_2
              break
          end
          else
            L15_2 = Config
            L15_2 = L15_2.Gangs
            L15_2 = L15_2.TerritoryRadius
            L15_2 = L15_2 * 1.5
            if L14_2 < L15_2 then
              L15_2 = L9_2[L13_2]
              L15_2 = L15_2.gang
              L16_2 = exports
              L16_2 = L16_2.origen_ilegal
              L17_2 = L16_2
              L16_2 = L16_2.GetGangID
              L16_2 = L16_2(L17_2)
              if L15_2 == L16_2 then
                L15_2 = Config
                L15_2 = L15_2.Drugs
                L15_2 = L15_2.TerritoriesVeriation
                L15_2 = L15_2.ownTerritoryMultiplier
                L6_2 = L6_2 * L15_2
                break
              end
            end
          end
        end
      end
    end
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L6_2 = L7_2
    L7_2 = TriggerServerEvent
    L8_2 = "origen_ilegal:server:selled_drug"
    L9_2 = A2_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L5_2 = true
  L1_1 = L5_2
  L5_2 = Citizen
  L5_2 = L5_2.Wait
  L6_2 = 100
  L5_2(L6_2)
  L5_2 = false
  L1_1 = L5_2
  L5_2 = false
  L0_1 = L5_2
  L5_2 = FreezeEntityPosition
  L6_2 = PlayerPedId
  L6_2 = L6_2()
  L7_2 = false
  L5_2(L6_2, L7_2)
  L5_2 = LocalPlayer
  L5_2 = L5_2.state
  L5_2.IsBusy = false
end
SellToPed = L3_1
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:SyncPedAnim"
function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2, A8_2, A9_2, A10_2)
  local L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L11_2 = type
  L12_2 = A0_2
  L11_2 = L11_2(L12_2)
  if "number" == L11_2 then
    L11_2 = NetworkDoesNetworkIdExist
    L12_2 = A0_2
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      goto lbl_80
    end
    L11_2 = NetworkGetEntityFromNetworkId
    L12_2 = A0_2
    L11_2 = L11_2(L12_2)
    while true do
      L12_2 = HasAnimDictLoaded
      L13_2 = A1_2
      L12_2 = L12_2(L13_2)
      if L12_2 then
        break
      end
      L12_2 = RequestAnimDict
      L13_2 = A1_2
      L12_2(L13_2)
      L12_2 = Citizen
      L12_2 = L12_2.Wait
      L13_2 = 10
      L12_2(L13_2)
    end
    L12_2 = TaskPlayAnim
    L13_2 = L11_2
    L14_2 = A1_2
    L15_2 = A2_2
    L16_2 = A3_2
    L17_2 = A4_2
    L18_2 = A5_2
    L19_2 = A6_2
    L20_2 = A7_2
    L21_2 = A8_2
    L22_2 = A9_2
    L23_2 = A10_2
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  else
    L11_2 = FW_GetClosestPed
    L12_2 = A0_2
    L11_2 = L11_2(L12_2)
    if L11_2 > 0 then
      L12_2 = GetEntityCoords
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      L12_2 = L12_2 - A0_2
      L12_2 = #L12_2
      if L12_2 < 1 then
        while true do
          L12_2 = HasAnimDictLoaded
          L13_2 = A1_2
          L12_2 = L12_2(L13_2)
          if L12_2 then
            break
          end
          L12_2 = RequestAnimDict
          L13_2 = A1_2
          L12_2(L13_2)
          L12_2 = Citizen
          L12_2 = L12_2.Wait
          L13_2 = 10
          L12_2(L13_2)
        end
        L12_2 = TaskPlayAnim
        L13_2 = L11_2
        L14_2 = A1_2
        L15_2 = A2_2
        L16_2 = A3_2
        L17_2 = A4_2
        L18_2 = A5_2
        L19_2 = A6_2
        L20_2 = A7_2
        L21_2 = A8_2
        L22_2 = A9_2
        L23_2 = A10_2
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      end
    end
  end
  ::lbl_80::
end
L3_1(L4_1, L5_1)
