local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = false
L1_1 = nil
L2_1 = {}
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:OpenGangMenu"
function L5_1()
  local L0_2, L1_2, L2_2
  L0_2 = L0_1
  if not L0_2 then
    L0_2 = TogglePause
    L1_2 = true
    L2_2 = false
    L0_2(L1_2, L2_2)
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "close"
function L5_1()
  local L0_2, L1_2
  L0_2 = L0_1
  if L0_2 then
    L0_2 = TogglePause
    L1_2 = false
    L0_2(L1_2)
    L0_2 = true
    L0_1 = L0_2
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 100
    L0_2(L1_2)
    L0_2 = false
    L0_1 = L0_2
  end
end
L3_1(L4_1, L5_1)
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = SetNuiFocusKeepInput
  L3_2 = false
  L2_2(L3_2)
  L2_2 = DisableAllControlActions
  L3_2 = 0
  L2_2(L3_2)
  L2_2 = Citizen
  L2_2 = L2_2.Wait
  L3_2 = 1
  L2_2(L3_2)
  if nil ~= A0_2 then
    L0_1 = A0_2
  else
    L2_2 = L0_1
    L2_2 = not L2_2
    L0_1 = L2_2
  end
  L2_2 = L0_1
  if L2_2 then
    L2_2 = Citizen
    L2_2 = L2_2.CreateThread
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3
      while true do
        L0_3 = L0_1
        if not L0_3 then
          break
        end
        L0_3 = DisableAllControlActions
        L1_3 = 0
        L0_3(L1_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 249
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 1
        L2_3 = 249
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 2
        L2_3 = 249
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 1
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 2
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 142
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 18
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 322
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 106
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 114
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 176
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 177
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 222
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 223
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 225
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 257
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 24
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 25
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 192
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 37
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 289
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 288
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 45
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 140
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 141
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 44
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 23
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 47
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = Wait
        L1_3 = 0
        L0_3(L1_3)
      end
      while true do
        L0_3 = IsControlPressed
        L1_3 = 0
        L2_3 = 200
        L0_3 = L0_3(L1_3, L2_3)
        if not L0_3 then
          L0_3 = IsDisabledControlPressed
          L1_3 = 0
          L2_3 = 200
          L0_3 = L0_3(L1_3, L2_3)
          if not L0_3 then
            break
          end
        end
        L0_3 = Citizen
        L0_3 = L0_3.Wait
        L1_3 = 0
        L0_3(L1_3)
        L0_3 = DisableControlAction
        L1_3 = 0
        L2_3 = 200
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
      end
      L0_3 = DisableControlAction
      L1_3 = 0
      L2_3 = 200
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
    end
    L2_2(L3_2)
    L2_2 = RequestAnimDict
    L3_2 = "amb@code_human_in_bus_passenger_idles@female@tablet@idle_a"
    L2_2(L3_2)
    while true do
      L2_2 = HasAnimDictLoaded
      L3_2 = "amb@code_human_in_bus_passenger_idles@female@tablet@idle_a"
      L2_2 = L2_2(L3_2)
      if L2_2 then
        break
      end
      L2_2 = Wait
      L3_2 = 500
      L2_2(L3_2)
    end
    L2_2 = "prop_cs_tablet"
    L3_2 = IsPedInAnyVehicle
    L4_2 = PlayerPedId
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2()
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    if not L3_2 then
      L3_2 = TaskPlayAnim
      L4_2 = PlayerPedId
      L4_2 = L4_2()
      L5_2 = "amb@code_human_in_bus_passenger_idles@female@tablet@idle_a"
      L6_2 = "idle_a"
      L7_2 = 2.0
      L8_2 = 3.0
      L9_2 = -1
      L10_2 = 51
      L11_2 = 0
      L12_2 = false
      L13_2 = false
      L14_2 = false
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L3_2 = CreateObject
      L4_2 = GetHashKey
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      L5_2 = 0
      L6_2 = 0
      L7_2 = 0
      L8_2 = true
      L9_2 = true
      L10_2 = true
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L1_1 = L3_2
      L3_2 = AttachEntityToEntity
      L4_2 = L1_1
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L6_2 = GetPedBoneIndex
      L7_2 = PlayerPedId
      L7_2 = L7_2()
      L8_2 = 28422
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = -0.05
      L8_2 = 0.0
      L9_2 = 0.0
      L10_2 = 0.0
      L11_2 = 0.0
      L12_2 = 0.0
      L13_2 = true
      L14_2 = true
      L15_2 = 0
      L16_2 = true
      L17_2 = true
      L18_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    end
    L3_2 = SendNUIMessage
    L4_2 = {}
    L4_2.open = true
    L3_2(L4_2)
    L3_2 = SetNuiFocus
    L4_2 = true
    L5_2 = true
    L3_2(L4_2, L5_2)
    L3_2 = SetNuiFocusKeepInput
    L4_2 = A1_2
    L3_2(L4_2)
  else
    L2_2 = L1_1
    if nil ~= L2_2 then
      L2_2 = ClearPedSecondaryTask
      L3_2 = PlayerPedId
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2()
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L2_2 = DetachEntity
      L3_2 = L1_1
      L4_2 = false
      L5_2 = false
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = DeleteEntity
      L3_2 = L1_1
      L2_2(L3_2)
    end
    L2_2 = SetNuiFocus
    L3_2 = false
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
end
TogglePause = L3_1
L3_1 = RegisterNUICallback
L4_1 = "SetWaypointinCoords"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNewWaypoint
  L3_2 = A0_2.x
  L4_2 = A0_2.y
  L2_2(L3_2, L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "GetClosestPlayers"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = FW_GetPlayersFromCoords
  L3_2 = GetEntityCoords
  L4_2 = PlayerPedId
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2()
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = 10
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = GetPlayerServerId
    L8_2 = L2_2[L6_2]
    L7_2 = L7_2(L8_2)
    L2_2[L6_2] = L7_2
  end
  L3_2 = lib
  L3_2 = L3_2.callback
  L3_2 = L3_2.await
  L4_2 = "origen_ilegal:server:GetClosestPlayers"
  L5_2 = false
  L6_2 = L2_2
  L7_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "GetCoords"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = GetEntityCoords
  L3_2 = PlayerPedId
  L3_2, L4_2, L5_2, L6_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A1_2
  L4_2 = {}
  L5_2 = L2_2.x
  L4_2.x = L5_2
  L5_2 = L2_2.y
  L4_2.y = L5_2
  L5_2 = L2_2.z
  L4_2.z = L5_2
  L5_2 = GetEntityHeading
  L6_2 = PlayerPedId
  L6_2 = L6_2()
  L5_2 = L5_2(L6_2)
  L4_2.w = L5_2
  L3_2(L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = exports
L4_1 = "SendNUIMessage"
L5_1 = SendNUIMessage
L3_1(L4_1, L5_1)
L3_1 = exports
L4_1 = "TogglePause"
L5_1 = TogglePause
L3_1(L4_1, L5_1)
L3_1 = exports
L4_1 = "InTablet"
function L5_1()
  local L0_2, L1_2
  L0_2 = L0_1
  return L0_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "showGameMenu"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = ActivateFrontendMenu
  L2_2 = GetHashKey
  L3_2 = A0_2.menu
  L2_2 = L2_2(L3_2)
  L3_2 = 0
  L4_2 = -1
  L1_2(L2_2, L3_2, L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:ForceNotification"
function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "ForceNotification"
  L2_2.notify = A0_2
  L1_2(L2_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "focuson"
function L5_1()
  local L0_2, L1_2, L2_2
  L0_2 = SetNuiFocus
  L1_2 = true
  L2_2 = true
  L0_2(L1_2, L2_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "focusoff"
function L5_1()
  local L0_2, L1_2, L2_2
  L0_2 = SetNuiFocus
  L1_2 = false
  L2_2 = false
  L0_2(L1_2, L2_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:UpdateRobRequest"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.action = "UpdateRobRequest"
  L3_2.robid = A0_2
  L3_2.data = A1_2
  L2_2(L3_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "GetDataDarkMarket"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A0_2 = L2_2
  L2_2 = Framework
  L2_2 = L2_2.Functions
  L2_2 = L2_2.TriggerCallback
  L3_2 = "origen_darkMarket:GetDataDarkMarket"
  function L4_2(A0_3, A1_3)
    A0_2.camos = A0_3
    A0_2.items = A1_3
  end
  L2_2(L3_2, L4_2)
  while true do
    L2_2 = A0_2.camos
    if nil ~= L2_2 then
      L2_2 = A0_2.items
      if nil ~= L2_2 then
        break
      end
    end
    L2_2 = Wait
    L3_2 = 0
    L2_2(L3_2)
  end
  L2_2 = A1_2
  L3_2 = A0_2
  L2_2(L3_2)
end
L3_1(L4_1, L5_1)
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0
  L3_2 = #A1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A1_2[L5_2]
    if L6_2 == A0_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end
InSmallArray = L3_1
L3_1 = RegisterNUICallback
L4_1 = "GetInventorya"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Internal
  L2_2 = L2_2.GetPlayerItems
  L2_2 = L2_2()
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "GetAdminCamoList"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2 = nil
  L2_2 = Framework
  L2_2 = L2_2.Functions
  L2_2 = L2_2.TriggerCallback
  L3_2 = "origen_darkMarket:server:GetAdminCamoList"
  function L4_2(A0_3)
    local L1_3
    A0_2 = A0_3
  end
  L2_2(L3_2, L4_2)
  while nil == A0_2 do
    L2_2 = Wait
    L3_2 = 0
    L2_2(L3_2)
  end
  L2_2 = A1_2
  L3_2 = A0_2
  L2_2(L3_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "UpdateCamoStock"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = TriggerServerEvent
  L3_2 = "origen_darkMarket:server:UpdateCamoStock"
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = {}
  L2_2(L3_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "PurchaseCamouflage"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = nil
  L3_2 = exports
  L3_2 = L3_2.origen_darkweb
  L4_2 = L3_2
  L3_2 = L3_2.GetConfig
  L3_2 = L3_2(L4_2)
  L4_2 = Framework
  L4_2 = L4_2.Functions
  L4_2 = L4_2.TriggerCallback
  L5_2 = "origen_darkMarket:server:buyCamo"
  function L6_2(A0_3)
    local L1_3
    L2_2 = A0_3
  end
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
  while nil == L2_2 do
    L4_2 = Wait
    L5_2 = 0
    L4_2(L5_2)
  end
  L4_2 = A1_2
  L5_2 = L2_2
  L4_2(L5_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "PurchaseItemDarkMarket"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = nil
  L3_2 = Framework
  L3_2 = L3_2.Functions
  L3_2 = L3_2.TriggerCallback
  L4_2 = "origen_darkMarket:server:buyItem"
  function L5_2(A0_3)
    local L1_3
    L2_2 = A0_3
  end
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  while nil == L2_2 do
    L3_2 = Wait
    L4_2 = 0
    L3_2(L4_2)
  end
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:ShowTerritories"
function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = SendNUIMessage
  L5_2 = {}
  L5_2.action = "ShowTerritories"
  L5_2.territories = A0_2
  L5_2.discovered = A1_2
  L5_2.color = A2_2
  L5_2.radius = A3_2
  L4_2(L5_2)
  L4_2 = SetNuiFocus
  L5_2 = true
  L6_2 = true
  L4_2(L5_2, L6_2)
end
L3_1(L4_1, L5_1)
