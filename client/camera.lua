local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = false
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = string
  L1_2 = L1_2.find
  L2_2 = A0_2
  L3_2 = "https://"
  if not L3_2 then
    L3_2 = "http://"
  end
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = print
    L2_2 = "Error taking photo: "
    L3_2 = "The webhook is not valid"
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = false
    return L1_2
  end
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "playsound"
  L2_2.soundid = "take-photo.mp3"
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = exports
  L2_2 = L2_2["screenshot-basic"]
  L3_2 = L2_2
  L2_2 = L2_2.requestScreenshotUpload
  L4_2 = A0_2
  L5_2 = "files[]"
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = json
    L1_3 = L1_3.decode
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L1_3 = L1_3.attachments
    if nil == L1_3 then
      L1_3 = print
      L2_3 = "Error taking photo: "
      L3_3 = A0_3
      L4_3 = " - "
      L5_3 = "Probably you have to change the webhook because it's not valid"
      L2_3 = L2_3 .. L3_3 .. L4_3 .. L5_3
      L1_3(L2_3)
      L1_3 = false
      L1_2 = L1_3
    else
      L1_3 = json
      L1_3 = L1_3.decode
      L2_3 = A0_3
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3.attachments
      L1_3 = L1_3[1]
      L1_3 = L1_3.url
      L1_2 = L1_3
    end
  end
  L2_2(L3_2, L4_2, L5_2, L6_2)
  while nil == L1_2 do
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = 0
    L2_2(L3_2)
  end
  return L1_2
end
L2_1 = RegisterNetEvent
L3_1 = "origen_ilegal:client:usecamera"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  if not L2_2 then
    L2_2 = true
    L0_1 = L2_2
    L2_2 = Citizen
    L2_2 = L2_2.CreateThread
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L0_3 = GetGameplayCamFov
      L0_3 = L0_3()
      L1_3 = PlayerPedId
      L1_3 = L1_3()
      L2_3 = GetEntityCoords
      L3_3 = L1_3
      L2_3 = L2_3(L3_3)
      L3_3 = vector3
      L4_3 = 0
      L5_3 = 0
      L6_3 = 0.6
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L2_3 = L2_3 + L3_3
      L3_3 = GetEntityForwardVector
      L4_3 = L1_3
      L3_3 = L3_3(L4_3)
      L3_3 = L3_3 * 0.7
      L2_3 = L2_3 + L3_3
      L3_3 = CreateCamWithParams
      L4_3 = "DEFAULT_SCRIPTED_CAMERA"
      L5_3 = L2_3
      L6_3 = GetEntityRotation
      L7_3 = L1_3
      L8_3 = 2
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L0_3
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      L4_3 = L0_3
      L5_3 = IsMinimapRendering
      L5_3 = L5_3()
      L6_3 = SetCamActive
      L7_3 = L3_3
      L8_3 = true
      L6_3(L7_3, L8_3)
      L6_3 = RenderScriptCams
      L7_3 = true
      L8_3 = true
      L9_3 = 2000
      L10_3 = true
      L11_3 = false
      L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
      L6_3 = TaskStartScenarioInPlace
      L7_3 = L1_3
      L8_3 = "WORLD_HUMAN_PAPARAZZI"
      L9_3 = 0
      L10_3 = 1
      L6_3(L7_3, L8_3, L9_3, L10_3)
      L6_3 = DisplayRadar
      L7_3 = false
      L6_3(L7_3)
      L6_3 = GetGameTimer
      L6_3 = L6_3()
      L7_3 = Citizen
      L7_3 = L7_3.Wait
      L8_3 = 2000
      L7_3(L8_3)
      L7_3 = SetTimecycleModifier
      L8_3 = "helicamfirst"
      L7_3(L8_3)
      L7_3 = SetTimecycleModifierStrength
      L8_3 = 0.85
      L7_3(L8_3)
      L7_3 = GetStreetNameFromHashKey
      L8_3 = GetStreetNameAtCoord
      L9_3 = L2_3.x
      L10_3 = L2_3.y
      L11_3 = L2_3.z
      L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L8_3(L9_3, L10_3, L11_3)
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
      while true do
        L8_3 = L0_1
        if not L8_3 then
          break
        end
        L8_3 = ControlsNotify
        L9_3 = {}
        L10_3 = Lang
        L11_3 = Config
        L11_3 = L11_3.Locales
        L10_3 = L10_3[L11_3]
        L10_3 = L10_3.drawtext
        L10_3 = L10_3.origen_notify
        L10_3 = L10_3.take_picture
        L9_3.E = L10_3
        L10_3 = Lang
        L11_3 = Config
        L11_3 = L11_3.Locales
        L10_3 = L10_3[L11_3]
        L10_3 = L10_3.drawtext
        L10_3 = L10_3.origen_notify
        L10_3 = L10_3.zoom
        L9_3.wheel = L10_3
        L10_3 = Lang
        L11_3 = Config
        L11_3 = L11_3.Locales
        L10_3 = L10_3[L11_3]
        L10_3 = L10_3.drawtext
        L10_3 = L10_3.origen_notify
        L10_3 = L10_3.cancel
        L9_3.borrar = L10_3
        L8_3(L9_3)
        L8_3 = Citizen
        L8_3 = L8_3.Wait
        L9_3 = 0
        L8_3(L9_3)
        L8_3 = GetEntityCoords
        L9_3 = L1_3
        L8_3 = L8_3(L9_3)
        L9_3 = HandleZoom
        L10_3 = L3_3
        L11_3 = L0_3
        L12_3 = L4_3
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L0_3 = L9_3
        L9_3 = CheckInputRotation
        L10_3 = L3_3
        L11_3 = L0_3
        L9_3(L10_3, L11_3)
        L9_3 = DisableAllControlActions
        L10_3 = 0
        L9_3(L10_3)
        L9_3 = A0_2
        if L9_3 then
          L9_3 = Draw2DText
          L10_3 = 0.5
          L11_3 = 0.95
          L12_3 = L7_3
          L13_3 = " \194\183 "
          L14_3 = A0_2
          L12_3 = L12_3 .. L13_3 .. L14_3
          L13_3 = 0.7
          L9_3(L10_3, L11_3, L12_3, L13_3)
        end
        L9_3 = IsDisabledControlJustPressed
        L10_3 = 0
        L11_3 = 38
        L9_3 = L9_3(L10_3, L11_3)
        if L9_3 then
          L9_3 = GetGameTimer
          L9_3 = L9_3()
          L9_3 = L9_3 - L6_3
          L10_3 = 2000
          if L9_3 > L10_3 then
            L9_3 = ControlsNotify
            L9_3()
            L9_3 = TriggerServerEvent
            L10_3 = "origen_ilegal:server:savephoto"
            L11_3 = L1_1
            L12_3 = A1_2
            L11_3, L12_3, L13_3, L14_3 = L11_3(L12_3)
            L9_3(L10_3, L11_3, L12_3, L13_3, L14_3)
            L9_3 = GetGameTimer
            L9_3 = L9_3()
            L6_3 = L9_3
            L9_3 = TriggerEvent
            L10_3 = "origen_ilegal:client:CheckTerritoryInCam"
            L11_3 = L3_3
            L9_3(L10_3, L11_3)
            L9_3 = false
            L0_1 = L9_3
          end
        end
        L9_3 = IsDisabledControlJustPressed
        L10_3 = 0
        L11_3 = 177
        L9_3 = L9_3(L10_3, L11_3)
        if L9_3 then
          L9_3 = ControlsNotify
          L9_3()
          L9_3 = false
          L0_1 = L9_3
        end
      end
      L8_3 = HideHelpNotification
      L8_3()
      L8_3 = ClearTimecycleModifier
      L8_3()
      L8_3 = DisplayRadar
      L9_3 = L5_3
      L8_3(L9_3)
      L8_3 = ClearPedTasks
      L9_3 = L1_3
      L8_3(L9_3)
      L8_3 = SetCamActive
      L9_3 = L3_3
      L10_3 = false
      L8_3(L9_3, L10_3)
      L8_3 = DestroyCam
      L9_3 = L3_3
      L10_3 = true
      L8_3(L9_3, L10_3)
      L8_3 = RenderScriptCams
      L9_3 = false
      L10_3 = true
      L11_3 = 2000
      L12_3 = true
      L13_3 = false
      L8_3(L9_3, L10_3, L11_3, L12_3, L13_3)
    end
    L2_2(L3_2)
  end
end
L2_1(L3_1, L4_1)
L2_1 = AddEventHandler
L3_1 = "onResourceStop"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = notificacion
    if L1_2 then
      L1_2 = exports
      L1_2 = L1_2.origen_notify
      L2_2 = L1_2
      L1_2 = L1_2.RemoveHelp
      L3_2 = notificacion
      L1_2(L2_2, L3_2)
    end
  end
end
L2_1(L3_1, L4_1)
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = GetDisabledControlNormal
  L3_2 = 0
  L4_2 = 220
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = GetDisabledControlNormal
  L4_2 = 0
  L5_2 = 221
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = GetCamRot
  L5_2 = A0_2
  L6_2 = 2
  L4_2 = L4_2(L5_2, L6_2)
  if 0.0 ~= L2_2 or 0.0 ~= L3_2 then
    L5_2 = L4_2.z
    L6_2 = L2_2 * -1.0
    L6_2 = L6_2 * 0.1
    L7_2 = A1_2 + 0.1
    L6_2 = L6_2 * L7_2
    L5_2 = L5_2 + L6_2
    new_z = L5_2
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = 65.0
    L8_2 = L4_2.x
    L9_2 = L3_2 * -1.0
    L9_2 = L9_2 * 0.1
    L10_2 = A1_2 + 0.1
    L9_2 = L9_2 * L10_2
    L8_2 = L8_2 + L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = -65.0
    L5_2 = L5_2(L6_2, L7_2)
    new_x = L5_2
    L5_2 = SetCamRot
    L6_2 = A0_2
    L7_2 = new_x
    L8_2 = 0.0
    L9_2 = new_z
    L10_2 = 2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end
CheckInputRotation = L2_1
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L4_2 = IsDisabledControlJustPressed
  L5_2 = 0
  L6_2 = 241
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = math
    L4_2 = L4_2.max
    L5_2 = L3_2 - 3.0
    L6_2 = 5.0
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  L4_2 = IsDisabledControlJustPressed
  L5_2 = 0
  L6_2 = 242
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = L3_2 + 3.0
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  L4_2 = GetCamFov
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = L3_2 - L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = 0.1
  if L5_2 < L6_2 then
    L3_2 = L4_2
  end
  L5_2 = SetCamFov
  L6_2 = A0_2
  L7_2 = L3_2 - L4_2
  L7_2 = L7_2 * 0.05
  L7_2 = L4_2 + L7_2
  L5_2(L6_2, L7_2)
  return L3_2
end
HandleZoom = L2_1
function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = SetTextFont
  L5_2 = 4
  L4_2(L5_2)
  L4_2 = SetTextProportional
  L5_2 = 7
  L4_2(L5_2)
  L4_2 = SetTextScale
  L5_2 = A3_2
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L4_2 = SetTextColour
  L5_2 = 255
  L6_2 = 255
  L7_2 = 255
  L8_2 = 255
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = SetTextEdge
  L5_2 = 4
  L6_2 = 0
  L7_2 = 0
  L8_2 = 0
  L9_2 = 255
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = SetTextCentre
  L5_2 = true
  L4_2(L5_2)
  L4_2 = SetTextEntry
  L5_2 = "STRING"
  L4_2(L5_2)
  L4_2 = AddTextComponentString
  L5_2 = A2_2
  L4_2(L5_2)
  L4_2 = DrawText
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = string
  L4_2 = L4_2.len
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 / 270
  L5_2 = DrawRect
  L6_2 = A0_2
  L7_2 = A1_2 + 0.025
  L8_2 = 0.095 + L4_2
  L9_2 = 0.05
  L10_2 = 0
  L11_2 = 0
  L12_2 = 0
  L13_2 = 155
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end
Draw2DText = L2_1
L2_1 = RegisterNetEvent
L3_1 = "origen_ilegal:client:showphoto"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "showphoto"
  L2_2.url = A0_2
  L1_2(L2_2)
  L1_2 = SetNuiFocus
  L2_2 = true
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = ExecuteCommand
  L2_2 = "e clipboard"
  L1_2(L2_2)
end
L2_1(L3_1, L4_1)
