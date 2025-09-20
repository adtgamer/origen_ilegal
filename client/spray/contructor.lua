local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = false
L1_1 = RegisterNetEvent
L2_1 = "origen_ilegal:client:usespray"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Custom
  L1_2 = L1_2.CanUseSpray
  L1_2 = L1_2()
  L2_2 = L1_2.success
  if not L2_2 then
    L2_2 = Internal
    L2_2 = L2_2.ShowNotification
    L3_2 = L1_2.message
    L2_2(L3_2)
    return
  end
  L2_2 = DrawSpray
  L3_2 = vector4
  L4_2 = 0
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = true
  L0_1 = L3_2
  L3_2 = vector4
  L4_2 = 0
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = Citizen
  L4_2 = L4_2.CreateThread
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    while true do
      L0_3 = L0_1
      if not L0_3 then
        break
      end
      L0_3 = Citizen
      L0_3 = L0_3.Wait
      L1_3 = 0
      L0_3(L1_3)
      L0_3 = FindRaycastedSprayCoords
      L0_3, L1_3, L2_3 = L0_3()
      if L0_3 and L1_3 then
        L3_3 = L2_2
        if not L3_3 then
          L3_3 = DrawSpray
          L4_3 = vector4
          L5_3 = 0
          L6_3 = 0
          L7_3 = 0
          L8_3 = 0
          L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
          L5_3 = A0_2
          L3_3 = L3_3(L4_3, L5_3)
          L2_2 = L3_3
        end
        L3_3 = L2_3 * 0.035
        L3_3 = L0_3 + L3_3
        L4_3 = GetRotationThruCamera
        L5_3 = L3_3
        L6_3 = vector3
        L7_3 = L1_3.x
        L8_3 = L1_3.y
        L9_3 = L1_3.z
        L9_3 = L9_3 + 0.03
        L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3, L8_3, L9_3)
        L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
        L5_3 = vector4
        L6_3 = L3_3.x
        L7_3 = L3_3.y
        L8_3 = L3_3.z
        L9_3 = L4_3.z
        L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
        L3_2 = L5_3
        L5_3 = UpdateSprayCoords
        L6_3 = L2_2
        L7_3 = L3_2
        L5_3(L6_3, L7_3)
        L5_3 = L3_2
        selected_coords = L5_3
      else
        L3_3 = L2_2
        if L3_3 then
          L3_3 = duiCreateds
          L4_3 = L2_2
          L3_3[L4_3] = nil
          L3_3 = DestroyDui
          L4_3 = L2_2
          L3_3(L4_3)
          L3_3 = nil
          L2_2 = L3_3
          L3_3 = vector4
          L4_3 = 0
          L5_3 = 0
          L6_3 = 0
          L7_3 = 0
          L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
          L3_2 = L3_3
          selected_coords = nil
        end
      end
    end
  end
  L4_2(L5_2)
  L4_2 = Citizen
  L4_2 = L4_2.CreateThread
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    while true do
      L0_3 = L0_1
      if not L0_3 then
        break
      end
      L0_3 = Citizen
      L0_3 = L0_3.Wait
      L1_3 = 0
      L0_3(L1_3)
      L0_3 = DisableControlAction
      L1_3 = 0
      L2_3 = 24
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L3_2
      L1_3 = vector4
      L2_3 = 0
      L3_3 = 0
      L4_3 = 0
      L5_3 = 0
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L0_3 ~= L1_3 then
        L0_3 = ControlsNotify
        L1_3 = {}
        L2_3 = Lang
        L3_3 = Config
        L3_3 = L3_3.Locales
        L2_3 = L2_3[L3_3]
        L2_3 = L2_3.drawtext
        L2_3 = L2_3.origen_notify
        L2_3 = L2_3.cancel
        L1_3.borrar = L2_3
        L2_3 = Lang
        L3_3 = Config
        L3_3 = L3_3.Locales
        L2_3 = L2_3[L3_3]
        L2_3 = L2_3.drawtext
        L2_3 = L2_3.origen_notify
        L2_3 = L2_3.confirm
        L1_3.enter = L2_3
        L0_3(L1_3)
        L0_3 = IsControlJustPressed
        L1_3 = 0
        L2_3 = 191
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L0_3 = false
          L0_1 = L0_3
          L0_3 = Wait
          L1_3 = 500
          L0_3(L1_3)
          L0_3 = duiCreateds
          L1_3 = L2_2
          L0_3[L1_3] = nil
          L0_3 = DestroyDui
          L1_3 = L2_2
          L0_3(L1_3)
          L0_3 = ControlsNotify
          L0_3()
          L0_3 = PersistSpray
          L1_3 = L3_2
          L2_3 = A0_2
          L0_3(L1_3, L2_3)
          L0_3 = DrawSubtitleText
          L1_3 = ""
          L0_3(L1_3)
          break
        end
      else
        L0_3 = ControlsNotify
        L1_3 = {}
        L2_3 = Lang
        L3_3 = Config
        L3_3 = L3_3.Locales
        L2_3 = L2_3[L3_3]
        L2_3 = L2_3.drawtext
        L2_3 = L2_3.origen_notify
        L2_3 = L2_3.cancel
        L1_3.borrar = L2_3
        L0_3(L1_3)
      end
      L0_3 = IsControlJustPressed
      L1_3 = 0
      L2_3 = 177
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L0_3 = lib
        L0_3 = L0_3.callback
        L0_3 = L0_3.await
        L1_3 = "origen_ilegal:server:GiveItems"
        L2_3 = false
        L3_3 = {}
        L3_3.graffiti = 1
        L0_3 = L0_3(L1_3, L2_3, L3_3)
        if L0_3 then
          L1_3 = false
          L0_1 = L1_3
          L1_3 = Wait
          L2_3 = 500
          L1_3(L2_3)
          L1_3 = ControlsNotify
          L1_3()
          L1_3 = L2_2
          if L1_3 then
            L1_3 = duiCreateds
            L2_3 = L2_2
            L1_3[L2_3] = nil
            L1_3 = DestroyDui
            L2_3 = L2_2
            L1_3(L2_3)
          end
          L1_3 = DrawSubtitleText
          L2_3 = ""
          L1_3(L2_3)
          break
        end
      end
    end
  end
  L4_2(L5_2)
end
L4_1 = false
L1_1(L2_1, L3_1, L4_1)
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = HandleTerritoryAnimation
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if "Cancell" == L2_2 then
    return
  end
  L3_2 = PlayerPedId
  L3_2 = L3_2()
  L4_2 = GetHashKey
  L5_2 = "ng_proc_spraycan01b"
  L4_2 = L4_2(L5_2)
  L5_2 = RequestModel
  L6_2 = L4_2
  L5_2(L6_2)
  while true do
    L5_2 = HasModelLoaded
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      break
    end
    L5_2 = Citizen
    L5_2 = L5_2.Wait
    L6_2 = 0
    L5_2(L6_2)
  end
  L5_2 = CreateObject
  L6_2 = L4_2
  L7_2 = 0.0
  L8_2 = 0.0
  L9_2 = 0.0
  L10_2 = true
  L11_2 = false
  L12_2 = false
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = AttachEntityToEntity
  L7_2 = L5_2
  L8_2 = L3_2
  L9_2 = GetPedBoneIndex
  L10_2 = L3_2
  L11_2 = 57005
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 0.072
  L11_2 = 0.041
  L12_2 = -0.06
  L13_2 = 33.0
  L14_2 = 38.0
  L15_2 = 0.0
  L16_2 = true
  L17_2 = true
  L18_2 = false
  L19_2 = true
  L20_2 = 1
  L21_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L6_2 = false
  L7_2 = RequestAnimDict
  L8_2 = "anim@amb@business@weed@weed_inspecting_lo_med_hi@"
  L7_2(L8_2)
  while true do
    L7_2 = HasAnimDictLoaded
    L8_2 = "anim@amb@business@weed@weed_inspecting_lo_med_hi@"
    L7_2 = L7_2(L8_2)
    if L7_2 then
      break
    end
    L7_2 = Citizen
    L7_2 = L7_2.Wait
    L8_2 = 0
    L7_2(L8_2)
  end
  L7_2 = TaskPlayAnim
  L8_2 = L3_2
  L9_2 = "anim@amb@business@weed@weed_inspecting_lo_med_hi@"
  L10_2 = "weed_spraybottle_stand_spraying_01_inspector"
  L11_2 = 8.0
  L12_2 = -8.0
  L13_2 = -1
  L14_2 = 16
  L15_2 = 0
  L16_2 = false
  L17_2 = false
  L18_2 = false
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L7_2 = Citizen
  L7_2 = L7_2.CreateThread
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = Citizen
    L0_3 = L0_3.Wait
    L1_3 = 2000
    L0_3(L1_3)
    while true do
      L0_3 = L6_2
      if L0_3 then
        break
      end
      L0_3 = SprayEffects
      L1_3 = {}
      L2_3 = math
      L2_3 = L2_3.random
      L3_3 = 0
      L4_3 = 255
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = math
      L3_3 = L3_3.random
      L4_3 = 0
      L5_3 = 255
      L3_3 = L3_3(L4_3, L5_3)
      L4_3 = math
      L4_3 = L4_3.random
      L5_3 = 0
      L6_3 = 255
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L1_3[1] = L2_3
      L1_3[2] = L3_3
      L1_3[3] = L4_3
      L1_3[4] = L5_3
      L1_3[5] = L6_3
      L0_3(L1_3)
      L0_3 = Wait
      L1_3 = 5000
      L0_3(L1_3)
    end
  end
  L7_2(L8_2)
  L7_2 = Citizen
  L7_2 = L7_2.CreateThread
  function L8_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L6_2
      if L0_3 then
        break
      end
      L0_3 = Wait
      L1_3 = 0
      L0_3(L1_3)
      L0_3 = IsControlJustPressed
      L1_3 = 0
      L2_3 = 177
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L0_3 = true
        L6_2 = L0_3
        L0_3 = ClearPedTasks
        L1_3 = L3_2
        L0_3(L1_3)
        L0_3 = DeleteEntity
        L1_3 = L5_2
        L0_3(L1_3)
        return
      end
    end
  end
  L7_2(L8_2)
  L7_2 = Citizen
  L7_2 = L7_2.Wait
  L8_2 = L2_2 or L8_2
  if not L2_2 then
    L8_2 = Config
    L8_2 = L8_2.Spray
    L8_2 = L8_2.PaintDuration
    L8_2 = L8_2 * 1000
  end
  L7_2(L8_2)
  if not L6_2 then
    L7_2 = IsPedDeadOrDying
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L6_2 = true
      L8_2 = ClearPedTasks
      L9_2 = L3_2
      L8_2(L9_2)
      L8_2 = DeleteEntity
      L9_2 = L5_2
      L8_2(L9_2)
      return
    end
    L8_2 = TriggerServerEvent
    L9_2 = "origen_ilegal:server:PersistSpray"
    L10_2 = A0_2
    L11_2 = A1_2
    L12_2 = GetStreetName
    L13_2 = A0_2.xyz
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2(L13_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    L8_2 = Citizen
    L8_2 = L8_2.Wait
    L9_2 = 2000
    L8_2(L9_2)
    L6_2 = true
    L8_2 = ClearPedTasks
    L9_2 = L3_2
    L8_2(L9_2)
    L8_2 = DeleteEntity
    L9_2 = L5_2
    L8_2(L9_2)
  end
end
PersistSpray = L1_1
L1_1 = RegisterNetEvent
L2_1 = "origen_ilegal:client:usespraycleaner"
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = GetClosestSpray
  L0_2, L1_2 = L0_2()
  if L0_2 and L1_2 < 2 then
    L2_2 = CleanSpray
    L3_2 = L0_2.coords
    L3_2 = L3_2.xyz
    L4_2 = L0_2.id
    L2_2(L3_2, L4_2)
  else
    L2_2 = Internal
    L2_2 = L2_2.ShowNotification
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.not_graffiti_nearby
    L2_2(L3_2)
  end
end
L1_1(L2_1, L3_1)
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  L3_2 = RequestAnimDict
  L4_2 = "timetable@maid@cleaning_window@idle_a"
  L3_2(L4_2)
  while true do
    L3_2 = HasAnimDictLoaded
    L4_2 = "timetable@maid@cleaning_window@idle_a"
    L3_2 = L3_2(L4_2)
    if L3_2 then
      break
    end
    L3_2 = Citizen
    L3_2 = L3_2.Wait
    L4_2 = 0
    L3_2(L4_2)
  end
  L3_2 = TaskPlayAnim
  L4_2 = L2_2
  L5_2 = "timetable@maid@cleaning_window@idle_a"
  L6_2 = "idle_a"
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 16
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = GetHashKey
  L4_2 = "p_loose_rag_01_s"
  L3_2 = L3_2(L4_2)
  L4_2 = RequestModel
  L5_2 = L3_2
  L4_2(L5_2)
  while true do
    L4_2 = HasModelLoaded
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      break
    end
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = 0
    L4_2(L5_2)
  end
  L4_2 = CreateObject
  L5_2 = L3_2
  L6_2 = 0.0
  L7_2 = 0.0
  L8_2 = 0.0
  L9_2 = true
  L10_2 = false
  L11_2 = false
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = AttachEntityToEntity
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = GetPedBoneIndex
  L9_2 = L2_2
  L10_2 = 28422
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 0.0
  L10_2 = 0.0
  L11_2 = 0.0
  L12_2 = 0.0
  L13_2 = 0.0
  L14_2 = 0.0
  L15_2 = true
  L16_2 = true
  L17_2 = false
  L18_2 = true
  L19_2 = 1
  L20_2 = true
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L5_2 = false
  L6_2 = Citizen
  L6_2 = L6_2.CreateThread
  function L7_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L5_2
      if L0_3 then
        break
      end
      L0_3 = Wait
      L1_3 = 0
      L0_3(L1_3)
      L0_3 = IsControlJustPressed
      L1_3 = 0
      L2_3 = 177
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L0_3 = true
        L5_2 = L0_3
        L0_3 = ClearPedTasks
        L1_3 = L2_2
        L0_3(L1_3)
        L0_3 = DeleteEntity
        L1_3 = L4_2
        L0_3(L1_3)
        return
      end
    end
  end
  L6_2(L7_2)
  L6_2 = HandleTerritoryAnimation
  L7_2 = A0_2
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Citizen
  L7_2 = L7_2.Wait
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = Config
    L8_2 = L8_2.Spray
    L8_2 = L8_2.CleanDuration
    L8_2 = L8_2 * 1000
  end
  L7_2(L8_2)
  if not L5_2 then
    L7_2 = TriggerServerEvent
    L8_2 = "origen_ilegal:Server:RemoveItem"
    L9_2 = "graffiti_cleaner"
    L10_2 = 1
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = TriggerServerEvent
    L8_2 = "origen_ilegal:server:RemoveSpray"
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L7_2 = Citizen
    L7_2 = L7_2.Wait
    L8_2 = 2000
    L7_2(L8_2)
    L5_2 = true
    L7_2 = ClearPedTasks
    L8_2 = L2_2
    L7_2(L8_2)
    L7_2 = DeleteEntity
    L8_2 = L4_2
    L7_2(L8_2)
  end
end
CleanSpray = L1_1
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = exports
  L0_2 = L0_2.origen_ilegal
  L1_2 = L0_2
  L0_2 = L0_2.GetGangID
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    L1_2 = debugPrint
    L2_2 = "No gang"
    L1_2(L2_2)
    L1_2 = false
    return L1_2
  end
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = GetEntityCoords
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = TriggerServerEvent
  L4_2 = "origen_ilegal:server:AddTerritory"
  L5_2 = L2_2
  L6_2 = L0_2
  L7_2 = GetStreetName
  L8_2 = L2_2
  L7_2, L8_2 = L7_2(L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = true
  return L3_2
end
L2_1 = exports
L3_1 = "addTerritory"
L4_1 = L1_1
L2_1(L3_1, L4_1)
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = exports
  L0_2 = L0_2.origen_ilegal
  L1_2 = L0_2
  L0_2 = L0_2.GetGangID
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    L1_2 = debugPrint
    L2_2 = "No gang"
    L1_2(L2_2)
    L1_2 = false
    return L1_2
  end
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = GetEntityCoords
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = TriggerServerEvent
  L4_2 = "origen_ilegal:server:RemoveTerritory"
  L5_2 = L2_2
  L6_2 = L0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = true
  return L3_2
end
L3_1 = exports
L4_1 = "removeTerritory"
L5_1 = L2_1
L3_1(L4_1, L5_1)
