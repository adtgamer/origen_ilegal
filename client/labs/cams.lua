local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = GetEntityCoords
  L4_2 = PlayerPedId
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2()
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = L0_1.code
  if L4_2 then
    L4_2 = A2_2
    L5_2 = "Error inesperado"
    return L4_2(L5_2)
  else
    L0_1.code = A0_2
  end
  L4_2 = DoScreenFadeOut
  L5_2 = 500
  L4_2(L5_2)
  L4_2 = Citizen
  L4_2 = L4_2.Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = L0_1.pedcoords
  if not L4_2 then
    L0_1.pedcoords = L3_2
    L4_2 = GetEntityHeading
    L5_2 = PlayerPedId
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2()
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L0_1.pedheading = L4_2
  end
  L4_2 = L0_1.cameraped
  if not L4_2 then
    L4_2 = FreezeEntityPosition
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = true
    L4_2(L5_2, L6_2)
    L4_2 = SetEntityCollision
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = false
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = ClonePed
    L5_2 = PlayerPedId
    L5_2 = L5_2()
    L6_2 = true
    L7_2 = true
    L8_2 = true
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L0_1.cameraped = L4_2
    L4_2 = 0
    while true do
      L5_2 = NetworkHasControlOfEntity
      L6_2 = L0_1.cameraped
      L5_2 = L5_2(L6_2)
      if not (not L5_2 and L4_2 < 100) then
        break
      end
      L5_2 = DoesEntityExist
      L6_2 = L0_1.cameraped
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        break
      end
      L5_2 = Citizen
      L5_2 = L5_2.Wait
      L6_2 = 100
      L5_2(L6_2)
      L5_2 = NetworkRequestControlOfEntity
      L6_2 = L0_1.cameraped
      L5_2(L6_2)
      L4_2 = L4_2 + 1
    end
    L5_2 = FreezeEntityPosition
    L6_2 = L0_1.cameraped
    L7_2 = true
    L5_2(L6_2, L7_2)
    L5_2 = SetBlockingOfNonTemporaryEvents
    L6_2 = L0_1.cameraped
    L7_2 = true
    L5_2(L6_2, L7_2)
    L5_2 = SetPedConfigFlag
    L6_2 = npc
    L7_2 = 79
    L8_2 = true
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = SetEntityHeading
    L6_2 = L0_1.cameraped
    L7_2 = L0_1.pedheading
    L5_2(L6_2, L7_2)
    L5_2 = onPlayerVisibleToggle
    L6_2 = false
    L5_2(L6_2)
    L5_2 = SetEntityVisible
    L6_2 = PlayerPedId
    L6_2 = L6_2()
    L7_2 = false
    L5_2(L6_2, L7_2)
    L5_2 = SetEntityCoords
    L6_2 = PlayerPedId
    L6_2 = L6_2()
    L7_2 = L0_1.pedcoords
    L8_2 = vector3
    L9_2 = 0.0
    L10_2 = 0.0
    L11_2 = 5.0
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L7_2 = L7_2 - L8_2
    L5_2(L6_2, L7_2)
    L5_2 = NetworkGetNetworkIdFromEntity
    L6_2 = L0_1.cameraped
    L5_2 = L5_2(L6_2)
    L0_1.cameraped = L5_2
  end
  L4_2 = A2_2
  L5_2 = true
  L4_2(L5_2)
  L4_2 = lib
  L4_2 = L4_2.callback
  L4_2 = L4_2.await
  L5_2 = "origen_ilegal:server:EnterLab"
  L6_2 = false
  L7_2 = {}
  L7_2.code = A0_2
  L7_2.type = A1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if "weed" == A1_2 then
    L6_2 = SetupWeedInterior
    L7_2 = L4_2
    L8_2 = A0_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = LabCameraThread
    L7_2 = Config
    L7_2 = L7_2.Labs
    L7_2 = L7_2.weed
    L7_2 = L7_2.Cameras
    L6_2(L7_2)
  elseif "meth" == A1_2 then
    L6_2 = SetupMethInterior
    L7_2 = L4_2
    L8_2 = A0_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = LabCameraThread
    L7_2 = Config
    L7_2 = L7_2.Labs
    L7_2 = L7_2.meth
    L7_2 = L7_2.Cameras
    L6_2(L7_2)
  elseif "coke" == A1_2 then
    L6_2 = SetupCokeInterior
    L7_2 = L4_2
    L8_2 = A0_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = LabCameraThread
    L7_2 = Config
    L7_2 = L7_2.Labs
    L7_2 = L7_2.coke
    L7_2 = L7_2.Cameras
    L6_2(L7_2)
  elseif "bunker" == A1_2 then
    L6_2 = SetupBunkerInterior
    L7_2 = L4_2
    L8_2 = A0_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = LabCameraThread
    L7_2 = Config
    L7_2 = L7_2.Labs
    L7_2 = L7_2.bunker
    L7_2 = L7_2.Cameras
    L6_2(L7_2)
  end
  L6_2 = Citizen
  L6_2 = L6_2.Wait
  L7_2 = 1000
  L6_2(L7_2)
  L6_2 = DoScreenFadeIn
  L7_2 = 500
  L6_2(L7_2)
end
ShowLabCams = L1_1
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = L0_1.code
  if not L0_2 then
    return
  else
    L0_2 = DoScreenFadeOut
    L1_2 = 500
    L0_2(L1_2)
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 1000
    L0_2(L1_2)
    L0_2 = TriggerServerEvent
    L1_2 = "origen_ilegal:server:ExitLab"
    L2_2 = L0_1.code
    L0_2(L1_2, L2_2)
    L0_2 = L0_1.cam
    if L0_2 then
      L0_2 = RenderScriptCams
      L1_2 = false
      L2_2 = false
      L3_2 = 0
      L4_2 = true
      L5_2 = false
      L0_2(L1_2, L2_2, L3_2, L4_2, L5_2)
      L0_2 = DestroyCam
      L1_2 = L0_1.cam
      L2_2 = false
      L0_2(L1_2, L2_2)
      L0_1.cam = nil
      L0_2 = ClearFocus
      L0_2()
    end
    L0_2 = SetEntityCoords
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = L0_1.pedcoords
    L3_2 = vector3
    L4_2 = 0.0
    L5_2 = 0.0
    L6_2 = 1.0
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L2_2 - L3_2
    L0_2(L1_2, L2_2)
    L0_2 = SetEntityHeading
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = L0_1.pedheading
    L0_2(L1_2, L2_2)
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 2000
    L0_2(L1_2)
    L0_2 = NetworkGetEntityFromNetworkId
    L1_2 = L0_1.cameraped
    L0_2 = L0_2(L1_2)
    L0_1.cameraped = L0_2
    L0_2 = 0
    while true do
      L1_2 = NetworkHasControlOfEntity
      L2_2 = L0_1.cameraped
      L1_2 = L1_2(L2_2)
      if not (not L1_2 and L0_2 < 100) then
        break
      end
      L1_2 = DoesEntityExist
      L2_2 = L0_1.cameraped
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        break
      end
      L1_2 = Citizen
      L1_2 = L1_2.Wait
      L2_2 = 100
      L1_2(L2_2)
      L1_2 = NetworkRequestControlOfEntity
      L2_2 = L0_1.cameraped
      L1_2(L2_2)
      L0_2 = L0_2 + 1
    end
    L1_2 = DoesEntityExist
    L2_2 = L0_1.cameraped
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = IsEntityDead
      L2_2 = L0_1.cameraped
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = SetEntityHealth
        L2_2 = PlayerPedId
        L2_2 = L2_2()
        L3_2 = 0
        L1_2(L2_2, L3_2)
      end
      L1_2 = DeleteEntity
      L2_2 = L0_1.cameraped
      L1_2(L2_2)
    end
    L1_2 = onPlayerVisibleToggle
    L2_2 = true
    L1_2(L2_2)
    L1_2 = SetEntityVisible
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = SetEntityCollision
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = true
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = FreezeEntityPosition
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = {}
    L0_1 = L1_2
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 1000
    L1_2(L2_2)
    L1_2 = DoScreenFadeIn
    L2_2 = 500
    L1_2(L2_2)
  end
end
StopShowLabCams = L1_1
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.cam
  if not L1_2 then
    L1_2 = SetFocusPosAndVel
    L2_2 = A0_2[1]
    L2_2 = L2_2.coords
    L2_2 = L2_2.x
    L3_2 = A0_2[1]
    L3_2 = L3_2.coords
    L3_2 = L3_2.y
    L4_2 = A0_2[1]
    L4_2 = L4_2.coords
    L4_2 = L4_2.z
    L5_2 = 0.0
    L6_2 = 0.0
    L7_2 = 0.0
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    L1_2 = CreateCamWithParams
    L2_2 = "DEFAULT_SCRIPTED_CAMERA"
    L3_2 = A0_2[1]
    L3_2 = L3_2.coords
    L4_2 = A0_2[1]
    L4_2 = L4_2.rotation
    L5_2 = GetGameplayCamFov
    L5_2, L6_2, L7_2 = L5_2()
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    L0_1.cam = L1_2
    L1_2 = SetCamActive
    L2_2 = L0_1.cam
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = RenderScriptCams
    L2_2 = true
    L3_2 = false
    L4_2 = 0
    L5_2 = true
    L6_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = Citizen
    L1_2 = L1_2.CreateThread
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = 1
      L1_3 = nil
      while true do
        L2_3 = L0_1.cam
        if not L2_3 then
          break
        end
        L2_3 = ControlsNotify
        L3_3 = {}
        L4_3 = Lang
        L5_3 = Config
        L5_3 = L5_3.Locales
        L4_3 = L4_3[L5_3]
        L4_3 = L4_3.drawtext
        L4_3 = L4_3.origen_notify
        L4_3 = L4_3.change_cam
        L3_3.enter = L4_3
        L4_3 = Lang
        L5_3 = Config
        L5_3 = L5_3.Locales
        L4_3 = L4_3[L5_3]
        L4_3 = L4_3.drawtext
        L4_3 = L4_3.origen_notify
        L4_3 = L4_3.exit
        L3_3.borrar = L4_3
        L2_3(L3_3)
        L2_3 = IsControlJustPressed
        L3_3 = 0
        L4_3 = 191
        L2_3 = L2_3(L3_3, L4_3)
        if L2_3 then
          L0_3 = L0_3 + 1
          L2_3 = A0_2
          L2_3 = #L2_3
          if L0_3 > L2_3 then
            L0_3 = 1
          end
          L2_3 = SetFocusPosAndVel
          L3_3 = A0_2
          L3_3 = L3_3[L0_3]
          L3_3 = L3_3.coords
          L3_3 = L3_3.x
          L4_3 = A0_2
          L4_3 = L4_3[L0_3]
          L4_3 = L4_3.coords
          L4_3 = L4_3.y
          L5_3 = A0_2
          L5_3 = L5_3[L0_3]
          L5_3 = L5_3.coords
          L5_3 = L5_3.z
          L6_3 = 0.0
          L7_3 = 0.0
          L8_3 = 0.0
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
          L2_3 = SetCamCoord
          L3_3 = L0_1.cam
          L4_3 = A0_2
          L4_3 = L4_3[L0_3]
          L4_3 = L4_3.coords
          L2_3(L3_3, L4_3)
          L2_3 = SetCamRot
          L3_3 = L0_1.cam
          L4_3 = A0_2
          L4_3 = L4_3[L0_3]
          L4_3 = L4_3.rotation
          L5_3 = 2
          L2_3(L3_3, L4_3, L5_3)
        end
        L2_3 = IsControlJustPressed
        L3_3 = 0
        L4_3 = 194
        L2_3 = L2_3(L3_3, L4_3)
        if L2_3 then
          L2_3 = StopShowLabCams
          L2_3()
        end
        L2_3 = Citizen
        L2_3 = L2_3.Wait
        L3_3 = 0
        L2_3(L3_3)
      end
      L2_3 = ControlsNotify
      L2_3()
    end
    L1_2(L2_2)
  end
end
LabCameraThread = L1_1
L1_1 = RegisterNUICallback
L2_1 = "ShowLabCams"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = ShowLabCams
  L3_2 = A0_2.code
  L4_2 = A0_2.type
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end
L1_1(L2_1, L3_1)
