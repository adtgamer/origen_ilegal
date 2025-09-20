local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = RegisterKeyMapping
L1_1 = "gang_menu"
L2_1 = Lang
L3_1 = Config
L3_1 = L3_1.Locales
L2_1 = L2_1[L3_1]
L2_1 = L2_1.keybinds
L2_1 = L2_1.gang_menu
L3_1 = "keyboard"
L4_1 = Config
L4_1 = L4_1.KeyMenu
L0_1(L1_1, L2_1, L3_1, L4_1)
L0_1 = RegisterCommand
L1_1 = "gang_menu"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = canOpenGangMenu
  L2_2 = L2_2()
  if not L2_2 then
    return
  end
  L2_2 = IsNuiFocused
  L2_2 = L2_2()
  if L2_2 then
    return
  end
  L2_2 = FW_GetPlayerData
  L2_2 = L2_2()
  L3_2 = debugPrint
  L4_2 = exports
  L4_2 = L4_2.origen_ilegal
  L5_2 = L4_2
  L4_2 = L4_2.GetGangID
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = "No gang"
  end
  L3_2(L4_2)
  L3_2 = exports
  L3_2 = L3_2.origen_ilegal
  L4_2 = L3_2
  L3_2 = L3_2.GetGangID
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = exports
  L3_2 = L3_2.origen_ilegal
  L4_2 = L3_2
  L3_2 = L3_2.GetGangID
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = SendNUIMessage
    L4_2 = {}
    L4_2.action = "OpenMenu"
    L5_2 = exports
    L5_2 = L5_2.origen_ilegal
    L6_2 = L5_2
    L5_2 = L5_2.GetGangID
    L5_2 = L5_2(L6_2)
    L4_2.gang = L5_2
    L4_2.radio_script = "origen_ilegal"
    L3_2(L4_2)
    L3_2 = SetNuiFocus
    L4_2 = true
    L5_2 = true
    L3_2(L4_2, L5_2)
    L3_2 = Citizen
    L3_2 = L3_2.CreateThread
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = SetNuiFocusKeepInput
      L1_3 = true
      L0_3(L1_3)
      while true do
        L0_3 = IsNuiFocused
        L0_3 = L0_3()
        if not L0_3 then
          break
        end
        L0_3 = Citizen
        L0_3 = L0_3.Wait
        L1_3 = 0
        L0_3(L1_3)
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
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 22
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 30
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 31
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 32
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 33
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 34
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 35
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 59
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 71
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 72
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 76
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
        L0_3 = EnableControlAction
        L1_3 = 0
        L2_3 = 21
        L3_3 = true
        L0_3(L1_3, L2_3, L3_3)
      end
      L0_3 = SetNuiFocusKeepInput
      L1_3 = false
      L0_3(L1_3)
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
    L3_2(L4_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "focus"
function L2_1()
  local L0_2, L1_2, L2_2
  L0_2 = SetNuiFocus
  L1_2 = false
  L2_2 = false
  L0_2(L1_2, L2_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "close"
function L2_1()
  local L0_2, L1_2
  L0_2 = SetNuiFocus
  L1_2 = false
  L0_2(L1_2, L1_2)
  L0_2 = SetNuiFocusKeepInput
  L1_2 = false
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)

L0_1 = false
L1_1 = false
L2_1 = RegisterNetEvent
L3_1 = "origen_ilegal:client:cachear"
function L4_1()
  local L0_2, L1_2
  L0_2 = SearchClosest
  L0_2()
end
L2_1(L3_1, L4_1)
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L0_2 = FW_GetClosestPlayer
  L0_2, L1_2 = L0_2()
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  if -1 ~= L0_2 and L1_2 <= 3.0 and L1_2 > 0 then
    L3_2 = CanSearchPlayer
    L4_2 = L0_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      return
    end
    L3_2 = GetPlayerServerId
    L4_2 = L0_2
    L3_2 = L3_2(L4_2)
    L4_2 = Config
    L4_2 = L4_2.Framework
    if "qb-core" == L4_2 then
      L4_2 = Framework
      L4_2 = L4_2.Functions
      L4_2 = L4_2.Progressbar
      L5_2 = "search_player_inv"
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.general
      L6_2 = L6_2.searching
      L7_2 = 3000
      L8_2 = false
      L9_2 = true
      L10_2 = {}
      L10_2.disableMovement = false
      L10_2.disableCarMovement = false
      L10_2.disableMouse = false
      L10_2.disableCombat = true
      L11_2 = {}
      L11_2.animDict = "anim@gangops@facility@servers@bodysearch@"
      L11_2.anim = "player_search"
      L11_2.flags = 49
      L12_2 = {}
      L13_2 = {}
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = StopAnimTask
        L1_3 = PlayerPedId
        L1_3 = L1_3()
        L2_3 = "anim@gangops@facility@servers@bodysearch@"
        L3_3 = "player_search"
        L4_3 = 1.0
        L0_3(L1_3, L2_3, L3_3, L4_3)
        L0_3 = Internal
        L0_3 = L0_3.OpenPlayerInventory
        L1_3 = L3_2
        L2_3 = L0_2
        L0_3(L1_3, L2_3)
      end
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    else
      L4_2 = Config
      L4_2 = L4_2.Framework
      if "esx" == L4_2 then
        L4_2 = GetResourceState
        L5_2 = "esx_progressbar"
        L4_2 = L4_2(L5_2)
        if "missing" ~= L4_2 then
          L4_2 = RequestAnimDict
          L5_2 = "anim@gangops@facility@servers@bodysearch@"
          L4_2(L5_2)
          while true do
            L4_2 = HasAnimDictLoaded
            L5_2 = "anim@gangops@facility@servers@bodysearch@"
            L4_2 = L4_2(L5_2)
            if L4_2 then
              break
            end
            L4_2 = Citizen
            L4_2 = L4_2.Wait
            L5_2 = 0
            L4_2(L5_2)
          end
          L4_2 = TaskPlayAnim
          L5_2 = L2_2
          L6_2 = "anim@gangops@facility@servers@bodysearch@"
          L7_2 = "player_search"
          L8_2 = 8.0
          L9_2 = 8.0
          L10_2 = -1
          L11_2 = 49
          L12_2 = 0
          L13_2 = 0
          L14_2 = 0
          L15_2 = 0
          L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
          L4_2 = Citizen
          L4_2 = L4_2.CreateThread
          function L5_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
            L0_3 = Wait
            L1_3 = 3000
            L0_3(L1_3)
            L0_3 = pcall
            function L1_3()
              local L0_4, L1_4
              L0_4 = exports
              L0_4 = L0_4.esx_progressbar
              L1_4 = L0_4
              L0_4 = L0_4.CancelProgressbar
              L0_4(L1_4)
            end
            L0_3, L1_3 = L0_3(L1_3)
            L2_3 = Internal
            L2_3 = L2_3.OpenPlayerInventory
            L3_3 = L3_2
            L4_3 = L0_2
            L2_3(L3_3, L4_3)
            L2_3 = StopAnimTask
            L3_3 = PlayerPedId
            L3_3 = L3_3()
            L4_3 = "anim@gangops@facility@servers@bodysearch@"
            L5_3 = "player_search"
            L6_3 = 1.0
            L2_3(L3_3, L4_3, L5_3, L6_3)
          end
          L4_2(L5_2)
          L4_2 = Framework
          L4_2 = L4_2.Progressbar
          L5_2 = Lang
          L6_2 = Config
          L6_2 = L6_2.Locales
          L5_2 = L5_2[L6_2]
          L5_2 = L5_2.general
          L5_2 = L5_2.searching
          L6_2 = 3000
          L7_2 = {}
          L4_2(L5_2, L6_2, L7_2)
        else
          L4_2 = Citizen
          L4_2 = L4_2.Wait
          L5_2 = 3000
          L4_2(L5_2)
          L4_2 = Internal
          L4_2 = L4_2.OpenPlayerInventory
          L5_2 = L3_2
          L6_2 = L0_2
          L4_2(L5_2, L6_2)
        end
      end
    end
  else
    L3_2 = Internal
    L3_2 = L3_2.ShowNotification
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.no_players_near
    L3_2(L4_2)
  end
end
SearchClosest = L2_1
L2_1 = false
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:setcuffstate"
function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1
  L1_2 = not L1_2
  L2_1 = L1_2
  L1_2 = Citizen
  L1_2 = L1_2.CreateThread
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = TriggerServerEvent
    L1_3 = "origen_ilegal:server:playcuffanim"
    L2_3 = A0_2
    L3_3 = L2_1
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = GetPlayerPed
    L1_3 = GetPlayerFromServerId
    L2_3 = A0_2
    L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L1_3(L2_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L1_3 = SetEntityCoords
    L2_3 = PlayerPedId
    L2_3 = L2_3()
    L3_3 = GetEntityCoords
    L4_3 = L0_3
    L3_3 = L3_3(L4_3)
    L4_3 = GetEntityForwardVector
    L5_3 = L0_3
    L4_3 = L4_3(L5_3)
    L3_3 = L3_3 + L4_3
    L1_3(L2_3, L3_3)
    L1_3 = SetEntityHeading
    L2_3 = PlayerPedId
    L2_3 = L2_3()
    L3_3 = GetEntityHeading
    L4_3 = L0_3
    L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L3_3(L4_3)
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L1_3 = Citizen
    L1_3 = L1_3.Wait
    L2_3 = 5000
    L1_3(L2_3)
    while true do
      L1_3 = L2_1
      if not L1_3 then
        break
      end
      L1_3 = Citizen
      L1_3 = L1_3.Wait
      L2_3 = 0
      L1_3(L2_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 21
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 24
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 257
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 25
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 263
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 45
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 22
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 44
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 37
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 23
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 288
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 289
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 170
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 167
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 0
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 26
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 73
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 59
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 71
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 72
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 2
      L3_3 = 36
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 47
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 264
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 257
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 140
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 141
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 142
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 143
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 0
      L3_3 = 75
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = DisableControlAction
      L2_3 = 27
      L3_3 = 75
      L4_3 = true
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = IsEntityPlayingAnim
      L2_3 = PlayerPedId
      L2_3 = L2_3()
      L3_3 = "mp_arresting"
      L4_3 = "idle"
      L5_3 = 3
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if not L1_3 then
        L1_3 = TaskPlayAnim
        L2_3 = PlayerPedId
        L2_3 = L2_3()
        L3_3 = "mp_arresting"
        L4_3 = "idle"
        L5_3 = 8.0
        L6_3 = 8.0
        L7_3 = -1
        L8_3 = 51
        L9_3 = false
        L10_3 = false
        L11_3 = false
        L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
    end
  end
  L1_2(L2_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:playarrestanim"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = RequestAnimDict
  L2_2 = "mp_arrest_paired"
  L1_2(L2_2)
  while true do
    L1_2 = HasAnimDictLoaded
    L2_2 = "mp_arrest_paired"
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 1
    L1_2(L2_2)
  end
  L1_2 = RequestAnimDict
  L2_2 = "mp_arresting"
  L1_2(L2_2)
  while true do
    L1_2 = HasAnimDictLoaded
    L2_2 = "mp_arresting"
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 1
    L1_2(L2_2)
  end
  if A0_2 then
    L1_2 = TaskPlayAnim
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "mp_arrest_paired"
    L4_2 = "cop_p2_back_right"
    L5_2 = 8.0
    L6_2 = -8.0
    L7_2 = 3750
    L8_2 = 2
    L9_2 = 0
    L10_2 = 0
    L11_2 = 0
    L12_2 = 0
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L1_2 = TaskPlayAnim
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "mp_arresting"
    L4_2 = "a_uncuff"
    L5_2 = 8.0
    L6_2 = -8.0
    L7_2 = -1
    L8_2 = 2
    L9_2 = 0
    L10_2 = 0
    L11_2 = 0
    L12_2 = 0
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L1_2 = Citizen
  L1_2 = L1_2.Wait
  L2_2 = 3500
  L1_2(L2_2)
  L1_2 = ClearPedTasks
  L2_2 = PlayerPedId
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L2_2()
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:playarrestedanim"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = RequestAnimDict
  L2_2 = "mp_arrest_paired"
  L1_2(L2_2)
  while true do
    L1_2 = HasAnimDictLoaded
    L2_2 = "mp_arrest_paired"
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 1
    L1_2(L2_2)
  end
  L1_2 = RequestAnimDict
  L2_2 = "mp_arresting"
  L1_2(L2_2)
  while true do
    L1_2 = HasAnimDictLoaded
    L2_2 = "mp_arresting"
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 1
    L1_2(L2_2)
  end
  if A0_2 then
    L1_2 = TaskPlayAnim
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "mp_arrest_paired"
    L4_2 = "crook_p2_back_right"
    L5_2 = 8.0
    L6_2 = -8.0
    L7_2 = 3750
    L8_2 = 2
    L9_2 = 0
    L10_2 = 0
    L11_2 = 0
    L12_2 = 0
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 3500
    L1_2(L2_2)
    L1_2 = TaskPlayAnim
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "mp_arresting"
    L4_2 = "idle"
    L5_2 = 8.0
    L6_2 = -8.0
    L7_2 = -1
    L8_2 = 49
    L9_2 = 0.0
    L10_2 = false
    L11_2 = false
    L12_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L1_2 = TaskPlayAnim
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "mp_arresting"
    L4_2 = "b_uncuff"
    L5_2 = 8.0
    L6_2 = -8.0
    L7_2 = -1
    L8_2 = 2
    L9_2 = 0
    L10_2 = 0
    L11_2 = 0
    L12_2 = 0
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 3500
    L1_2(L2_2)
    L1_2 = ClearPedTasks
    L2_2 = PlayerPedId
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L2_2()
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:cuffuncuff"
function L5_1()
  local L0_2, L1_2
  L0_2 = handCuff
  function L1_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    if A0_3 then
      L1_3 = FW_GetClosestPlayer
      L1_3, L2_3 = L1_3()
      if -1 ~= L1_3 and L2_3 <= 3.0 and L2_3 > 0 then
        L3_3 = L1_1
        if not L3_3 then
          L3_3 = TriggerServerEvent
          L4_3 = "origen_ilegal:server:cuffuncuffplayer"
          L5_3 = GetPlayerServerId
          L6_3 = L1_3
          L5_3, L6_3 = L5_3(L6_3)
          L3_3(L4_3, L5_3, L6_3)
        else
          L3_3 = Internal
          L3_3 = L3_3.ShowNotification
          L4_3 = Lang
          L5_3 = Config
          L5_3 = L5_3.Locales
          L4_3 = L4_3[L5_3]
          L4_3 = L4_3.notifications
          L4_3 = L4_3.already_cuffed
          L3_3(L4_3)
        end
      else
        L3_3 = Internal
        L3_3 = L3_3.ShowNotification
        L4_3 = Lang
        L5_3 = Config
        L5_3 = L5_3.Locales
        L4_3 = L4_3[L5_3]
        L4_3 = L4_3.notifications
        L4_3 = L4_3.no_players_near
        L3_3(L4_3)
      end
    end
  end
  L0_2(L1_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:drag"
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = FW_GetClosestPlayer
  L0_2, L1_2 = L0_2()
  if -1 ~= L0_2 and L1_2 <= 3.0 and L1_2 > 0 then
    L2_2 = GetPlayerPed
    L3_2 = L0_2
    L2_2 = L2_2(L3_2)
    L3_2 = IsEntityAttachedToEntity
    L4_2 = L2_2
    L5_2 = PlayerPedId
    L5_2, L6_2, L7_2, L8_2 = L5_2()
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L3_2 = not L3_2
    if L3_2 then
      L4_2 = IsEntityPlayingAnim
      L5_2 = L2_2
      L6_2 = "mp_arresting"
      L7_2 = "idle"
      L8_2 = 3
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        goto lbl_31
      end
    end
    L4_2 = L1_1
    ::lbl_31::
    if L4_2 then
      L4_2 = TriggerServerEvent
      L5_2 = "origen_ilegal:server:dragplayer"
      L6_2 = GetPlayerServerId
      L7_2 = L0_2
      L6_2 = L6_2(L7_2)
      L7_2 = L3_2
      L4_2(L5_2, L6_2, L7_2)
      if L3_2 then
        L4_2 = GetPlayerServerId
        L5_2 = L0_2
        L4_2 = L4_2(L5_2)
        if L4_2 then
          goto lbl_46
        end
      end
      L4_2 = false
      ::lbl_46::
      L1_1 = L4_2
      L4_2 = Citizen
      L4_2 = L4_2.CreateThread
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
        L0_3 = RequestAnimDict
        L1_3 = "amb@world_human_drinking@coffee@male@base"
        L0_3(L1_3)
        while true do
          L0_3 = HasAnimDictLoaded
          L1_3 = "amb@world_human_drinking@coffee@male@base"
          L0_3 = L0_3(L1_3)
          if L0_3 then
            break
          end
          L0_3 = Citizen
          L0_3 = L0_3.Wait
          L1_3 = 10
          L0_3(L1_3)
        end
        while true do
          L0_3 = L1_1
          if not L0_3 then
            break
          end
          L0_3 = DoesEntityExist
          L1_3 = L2_2
          L0_3 = L0_3(L1_3)
          if not L0_3 then
            break
          end
          L0_3 = IsPedOnFoot
          L1_3 = L2_2
          L0_3 = L0_3(L1_3)
          if not L0_3 then
            break
          end
          L0_3 = IsPedDeadOrDying
          L1_3 = L2_2
          L2_3 = true
          L0_3 = L0_3(L1_3, L2_3)
          if L0_3 then
            break
          end
          L0_3 = Citizen
          L0_3 = L0_3.Wait
          L1_3 = 100
          L0_3(L1_3)
          L0_3 = IsEntityPlayingAnim
          L1_3 = PlayerPedId
          L1_3 = L1_3()
          L2_3 = "amb@world_human_drinking@coffee@male@base"
          L3_3 = "base"
          L4_3 = 3
          L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
          if not L0_3 then
            L0_3 = TaskPlayAnim
            L1_3 = PlayerPedId
            L1_3 = L1_3()
            L2_3 = "amb@world_human_drinking@coffee@male@base"
            L3_3 = "base"
            L4_3 = 8.0
            L5_3 = 8.0
            L6_3 = -1
            L7_3 = 49
            L8_3 = false
            L9_3 = false
            L10_3 = false
            L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
          end
        end
        L0_3 = false
        L1_1 = L0_3
        L0_3 = ClearPedTasks
        L1_3 = PlayerPedId
        L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L1_3()
        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
      end
      L4_2(L5_2)
    else
      L4_2 = Internal
      L4_2 = L4_2.ShowNotification
      L5_2 = Lang
      L6_2 = Config
      L6_2 = L6_2.Locales
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.notifications
      L5_2 = L5_2.not_cuffed
      L4_2(L5_2)
    end
  else
    L2_2 = Internal
    L2_2 = L2_2.ShowNotification
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.no_players_near
    L2_2(L3_2)
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:setdragstate"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L0_1 = A0_2
  L2_2 = L0_1
  if L2_2 then
    L2_2 = false
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetPlayerFromServerId
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L5_2 = GetPlayerPed
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L6_2 = AttachEntityToEntity
    L7_2 = L3_2
    L8_2 = L5_2
    L9_2 = 11816
    L10_2 = 0.28
    L11_2 = 0.43
    L12_2 = 0.0
    L13_2 = 0.0
    L14_2 = 0.0
    L15_2 = 0.0
    L16_2 = false
    L17_2 = false
    L18_2 = false
    L19_2 = false
    L20_2 = 2
    L21_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    L6_2 = Citizen
    L6_2 = L6_2.CreateThread
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
      while true do
        L0_3 = L0_1
        if not L0_3 then
          break
        end
        L0_3 = DoesEntityExist
        L1_3 = L5_2
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          break
        end
        L0_3 = IsPedOnFoot
        L1_3 = L5_2
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          break
        end
        L0_3 = IsPedDeadOrDying
        L1_3 = L5_2
        L2_3 = true
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          break
        end
        L0_3 = Citizen
        L0_3 = L0_3.Wait
        L1_3 = 100
        L0_3(L1_3)
        L0_3 = PlayerPedId
        L0_3 = L0_3()
        L3_2 = L0_3
        L0_3 = GetPlayerPed
        L1_3 = L4_2
        L0_3 = L0_3(L1_3)
        L5_2 = L0_3
        L0_3 = IsEntityAttachedToEntity
        L1_3 = L3_2
        L2_3 = L5_2
        L0_3 = L0_3(L1_3, L2_3)
        if not L0_3 then
          L0_3 = AttachEntityToEntity
          L1_3 = L3_2
          L2_3 = L5_2
          L3_3 = 11816
          L4_3 = 0.28
          L5_3 = 0.43
          L6_3 = 0.0
          L7_3 = 0.0
          L8_3 = 0.0
          L9_3 = 0.0
          L10_3 = false
          L11_3 = false
          L12_3 = false
          L13_3 = false
          L14_3 = 2
          L15_3 = true
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        end
        L0_3 = GetEntitySpeed
        L1_3 = L5_2
        L0_3 = L0_3(L1_3)
        L1_3 = 0.1
        if L0_3 > L1_3 then
          L0_3 = true
          L2_2 = L0_3
          L0_3 = TaskGoStraightToCoord
          L1_3 = L3_2
          L2_3 = GetEntityCoords
          L3_3 = L3_2
          L2_3 = L2_3(L3_3)
          L3_3 = GetEntityForwardVector
          L4_3 = L3_2
          L3_3 = L3_3(L4_3)
          L3_3 = L3_3 * 5.0
          L2_3 = L2_3 + L3_3
          L3_3 = GetEntitySpeed
          L4_3 = L5_2
          L3_3 = L3_3(L4_3)
          if L3_3 > 2.0 then
            L3_3 = 2.0
            if L3_3 then
              goto lbl_83
            end
          end
          L3_3 = 1.0
          ::lbl_83::
          L4_3 = -1
          L5_3 = GetEntityHeading
          L6_3 = L3_2
          L5_3 = L5_3(L6_3)
          L6_3 = 0.0
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
        else
          L0_3 = L2_2
          if L0_3 then
            L0_3 = false
            L2_2 = L0_3
            L0_3 = ClearPedTasks
            L1_3 = L3_2
            L0_3(L1_3)
          end
        end
      end
      L0_3 = false
      L0_1 = L0_3
      L0_3 = DetachEntity
      L1_3 = PlayerPedId
      L1_3 = L1_3()
      L2_3 = true
      L3_3 = false
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = ClearPedTasks
      L1_3 = L3_2
      L0_3(L1_3)
    end
    L6_2(L7_2)
  else
    L2_2 = DetachEntity
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = true
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:vehicleinof"
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = FW_GetClosestPlayer
  L0_2, L1_2 = L0_2()
  L2_2 = FW_GetClosestVehicle
  L2_2 = L2_2()
  if -1 ~= L0_2 and L1_2 <= 3.0 and L1_2 > 0 then
    L3_2 = GetEntityCoords
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L4_2 = GetEntityCoords
    L5_2 = PlayerPedId
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2()
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L3_2 = L3_2 - L4_2
    L3_2 = #L3_2
    if L3_2 < 5 then
      L3_2 = L1_1
      if L3_2 then
        L3_2 = false
        L1_1 = L3_2
        L3_2 = ClearPedTasks
        L4_2 = PlayerPedId
        L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2()
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
        L3_2 = TriggerServerEvent
        L4_2 = "origen_ilegal:server:dragplayer"
        L5_2 = GetPlayerServerId
        L6_2 = L0_2
        L5_2 = L5_2(L6_2)
        L6_2 = false
        L3_2(L4_2, L5_2, L6_2)
      end
      L3_2 = IsPedInAnyVehicle
      L4_2 = GetPlayerPed
      L5_2 = L0_2
      L4_2 = L4_2(L5_2)
      L5_2 = false
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        L3_2 = GetVehicleModelNumberOfSeats
        L4_2 = GetEntityModel
        L5_2 = L2_2
        L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2)
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
        L3_2 = L3_2 - 2
        L4_2 = 0
        L5_2 = L3_2
        L6_2 = 1
        for L7_2 = L4_2, L5_2, L6_2 do
          L8_2 = IsVehicleSeatFree
          L9_2 = L2_2
          L10_2 = L3_2 - L7_2
          L8_2 = L8_2(L9_2, L10_2)
          if L8_2 then
            L8_2 = Config
            L8_2 = L8_2.EnableAutoMeCommands
            if L8_2 then
              L8_2 = ExecuteCommand
              L9_2 = "me "
              L10_2 = Lang
              L11_2 = Config
              L11_2 = L11_2.Locales
              L10_2 = L10_2[L11_2]
              L10_2 = L10_2.general
              L10_2 = L10_2.me_open_put_payer_vehicle
              L9_2 = L9_2 .. L10_2
              L8_2(L9_2)
            end
            L8_2 = TriggerServerEvent
            L9_2 = "origen_ilegal:server:vehicleinof"
            L10_2 = GetPlayerServerId
            L11_2 = L0_2
            L10_2 = L10_2(L11_2)
            L11_2 = NetworkGetNetworkIdFromEntity
            L12_2 = L2_2
            L11_2 = L11_2(L12_2)
            L12_2 = L3_2 - L7_2
            L8_2(L9_2, L10_2, L11_2, L12_2)
            return
          end
        end
        L4_2 = Internal
        L4_2 = L4_2.ShowNotification
        L5_2 = Lang
        L6_2 = Config
        L6_2 = L6_2.Locales
        L5_2 = L5_2[L6_2]
        L5_2 = L5_2.notifications
        L5_2 = L5_2.no_seats
        L4_2(L5_2)
      else
        L3_2 = Config
        L3_2 = L3_2.EnableAutoMeCommands
        if L3_2 then
          L3_2 = ExecuteCommand
          L4_2 = "me "
          L5_2 = Lang
          L6_2 = Config
          L6_2 = L6_2.Locales
          L5_2 = L5_2[L6_2]
          L5_2 = L5_2.general
          L5_2 = L5_2.me_open_get_payer_out_vehicle
          L4_2 = L4_2 .. L5_2
          L3_2(L4_2)
        end
        L3_2 = TriggerServerEvent
        L4_2 = "origen_ilegal:server:vehicleinof"
        L5_2 = GetPlayerServerId
        L6_2 = L0_2
        L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
        L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      end
  end
  else
    L3_2 = Internal
    L3_2 = L3_2.ShowNotification
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.no_players_near
    L3_2(L4_2)
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:statevehicleinof"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A0_2 then
    L2_2 = TaskWarpPedIntoVehicle
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = NetworkGetEntityFromNetworkId
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = TaskLeaveVehicle
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetVehiclePedIsIn
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = false
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = 16
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = L2_1
    if L2_2 then
      L2_2 = Wait
      L3_2 = 100
      L2_2(L3_2)
      L2_2 = TaskPlayAnim
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = "mp_arresting"
      L5_2 = "idle"
      L6_2 = 8.0
      L7_2 = 8.0
      L8_2 = -1
      L9_2 = 51
      L10_2 = false
      L11_2 = false
      L12_2 = false
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
end
L3_1(L4_1, L5_1)
L3_1 = exports
L4_1 = "IsHandcuffed"
function L5_1()
  local L0_2, L1_2
  L0_2 = L2_1
  return L0_2
end
L3_1(L4_1, L5_1)

RegisterCommand('gang_fixfocus', function()
  SetNuiFocus(false, false)
  SetNuiFocusKeepInput(false)
  print('[origen_ilegal] NUI focus cleared')
end)

-- Added: focuson/focusoff NUI callbacks to sync focus with UI
L0_1 = RegisterNUICallback
L1_1 = "focuson"
function L2_1()
  SetNuiFocus(true, true)
  SetNuiFocusKeepInput(true)
end
L0_1(L1_1, L2_1)

L0_1 = RegisterNUICallback
L1_1 = "focusoff"
function L2_1()
  SetNuiFocus(false, false)
  SetNuiFocusKeepInput(false)
end
L0_1(L1_1, L2_1)
