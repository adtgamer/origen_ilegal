local L0_1, L1_1, L2_1
building = false
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetupFirstTerritory"
function L2_1()
  local L0_2, L1_2
  L0_2 = NpcBuilder
  L1_2 = false
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "MoveNPC"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:TryMoveNPC"
  L4_2 = false
  L5_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = FW_GetClosestPed
    L5_2 = vector3
    L6_2 = L2_2.x
    L7_2 = L2_2.y
    L8_2 = L2_2.z
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L5_2 = DoesEntityExist
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = IsPedAPlayer
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        L5_2 = vector3
        L6_2 = L2_2.x
        L7_2 = L2_2.y
        L8_2 = L2_2.z
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = GetEntityCoords
        L7_2 = L4_2
        L6_2 = L6_2(L7_2)
        L5_2 = L5_2 - L6_2
        L5_2 = #L5_2
        if L5_2 < 1 then
          L5_2 = Citizen
          L5_2 = L5_2.CreateThread
          function L6_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
            L0_3 = ClonePed
            L1_3 = L4_2
            L2_3 = false
            L3_3 = false
            L4_3 = true
            L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
            L1_3 = SetEntityHeading
            L2_3 = L0_3
            L3_3 = GetEntityHeading
            L4_3 = L4_2
            L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L3_3(L4_3)
            L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
            L1_3 = SetEntityAlpha
            L2_3 = L0_3
            L3_3 = 200
            L4_3 = false
            L1_3(L2_3, L3_3, L4_3)
            L1_3 = FreezeEntityPosition
            L2_3 = L0_3
            L3_3 = true
            L1_3(L2_3, L3_3)
            L1_3 = SetEntityInvincible
            L2_3 = L0_3
            L3_3 = true
            L1_3(L2_3, L3_3)
            L1_3 = SetBlockingOfNonTemporaryEvents
            L2_3 = L0_3
            L3_3 = true
            L1_3(L2_3, L3_3)
            L1_3 = SetPedConfigFlag
            L2_3 = L0_3
            L3_3 = 79
            L4_3 = true
            L1_3(L2_3, L3_3, L4_3)
            L1_3 = SetEntityCollision
            L2_3 = L0_3
            L3_3 = false
            L1_3(L2_3, L3_3)
            L1_3 = false
            while true do
              L2_3 = Citizen
              L2_3 = L2_3.Wait
              L3_3 = 0
              L2_3(L3_3)
              L2_3 = ControlsNotify
              L3_3 = {}
              L4_3 = Lang
              L5_3 = Config
              L5_3 = L5_3.Locales
              L4_3 = L4_3[L5_3]
              L4_3 = L4_3.drawtext
              L4_3 = L4_3.origen_notify
              L4_3 = L4_3.confirm
              L3_3.enter = L4_3
              L4_3 = Lang
              L5_3 = Config
              L5_3 = L5_3.Locales
              L4_3 = L4_3[L5_3]
              L4_3 = L4_3.drawtext
              L4_3 = L4_3.origen_notify
              L4_3 = L4_3.rotate
              L3_3.wheel = L4_3
              L4_3 = Lang
              L5_3 = Config
              L5_3 = L5_3.Locales
              L4_3 = L4_3[L5_3]
              L4_3 = L4_3.drawtext
              L4_3 = L4_3.origen_notify
              L4_3 = L4_3.cancel
              L3_3.borrar = L4_3
              L2_3(L3_3)
              L2_3 = false
              L3_3 = GetScreenCoords
              L4_3 = 100
              L3_3, L4_3 = L3_3(L4_3)
              L2_2 = L4_3
              hit = L3_3
              L3_3 = L2_2
              L4_3 = vector3
              L5_3 = L3_2.coords
              L5_3 = L5_3.x
              L6_3 = L3_2.coords
              L6_3 = L6_3.y
              L7_3 = L3_2.coords
              L7_3 = L7_3.z
              L4_3 = L4_3(L5_3, L6_3, L7_3)
              L3_3 = L3_3 - L4_3
              L3_3 = #L3_3
              L4_3 = Config
              L4_3 = L4_3.Gangs
              L4_3 = L4_3.TerritoryRadius
              if L3_3 < L4_3 then
                L2_3 = true
              end
              L3_3 = hit
              if L3_3 then
                L3_3 = GetEntityCoords
                L4_3 = PlayerPedId
                L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L4_3()
                L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
                L4_3 = DrawLine
                L5_3 = L3_3.x
                L6_3 = L3_3.y
                L7_3 = L3_3.z
                L8_3 = L2_2.x
                L9_3 = L2_2.y
                L10_3 = L2_2.z
                L11_3 = 255
                if L2_3 then
                  L12_3 = 255
                  if L12_3 then
                    goto lbl_117
                  end
                end
                L12_3 = 0
                ::lbl_117::
                if L2_3 then
                  L13_3 = 255
                  if L13_3 then
                    goto lbl_123
                  end
                end
                L13_3 = 0
                ::lbl_123::
                L14_3 = 100
                L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
                if L2_3 then
                  L4_3 = SetEntityCoords
                  L5_3 = L0_3
                  L6_3 = L2_2.x
                  L7_3 = L2_2.y
                  L8_3 = L2_2.z
                  L4_3(L5_3, L6_3, L7_3, L8_3)
                end
              end
              L3_3 = IsControlJustPressed
              L4_3 = 0
              L5_3 = 241
              L3_3 = L3_3(L4_3, L5_3)
              if L3_3 then
                L3_3 = SetEntityHeading
                L4_3 = L0_3
                L5_3 = GetEntityHeading
                L6_3 = L0_3
                L5_3 = L5_3(L6_3)
                L5_3 = L5_3 + 10.0
                L3_3(L4_3, L5_3)
              end
              L3_3 = IsControlJustPressed
              L4_3 = 0
              L5_3 = 242
              L3_3 = L3_3(L4_3, L5_3)
              if L3_3 then
                L3_3 = SetEntityHeading
                L4_3 = L0_3
                L5_3 = GetEntityHeading
                L6_3 = L0_3
                L5_3 = L5_3(L6_3)
                L5_3 = L5_3 - 10.0
                L3_3(L4_3, L5_3)
              end
              L3_3 = IsControlJustPressed
              L4_3 = 0
              L5_3 = 191
              L3_3 = L3_3(L4_3, L5_3)
              if L3_3 then
                if L2_3 then
                  L3_3 = GetEntityCoords
                  L4_3 = L0_3
                  L3_3 = L3_3(L4_3)
                  L2_2 = L3_3
                  L3_3 = TriggerServerEvent
                  L4_3 = "origen_ilegal:server:MoveNPC"
                  L5_3 = A0_2.territorycode
                  L6_3 = A0_2.npccode
                  L7_3 = {}
                  L8_3 = L2_2.x
                  L7_3.x = L8_3
                  L8_3 = L2_2.y
                  L7_3.y = L8_3
                  L8_3 = L2_2.z
                  L7_3.z = L8_3
                  L8_3 = GetEntityHeading
                  L9_3 = L0_3
                  L8_3 = L8_3(L9_3)
                  L7_3.w = L8_3
                  L3_3(L4_3, L5_3, L6_3, L7_3)
                  L3_3 = DeleteEntity
                  L4_3 = L0_3
                  L3_3(L4_3)
                  break
                end
                L3_3 = Internal
                L3_3 = L3_3.ShowNotification
                L4_3 = Lang
                L5_3 = Config
                L5_3 = L5_3.Locales
                L4_3 = L4_3[L5_3]
                L4_3 = L4_3.notifications
                L4_3 = L4_3.territory_away
                L3_3(L4_3)
                break
              end
              L3_3 = IsControlJustPressed
              L4_3 = 0
              L5_3 = 177
              L3_3 = L3_3(L4_3, L5_3)
              if L3_3 then
                L3_3 = DeleteEntity
                L4_3 = L0_3
                L3_3(L4_3)
                break
              end
            end
            L2_3 = ControlsNotify
            L2_3()
            L2_3 = Citizen
            L2_3 = L2_3.Wait
            L3_3 = 100
            L2_3(L3_3)
          end
          L5_2(L6_2)
          return
        end
      end
    end
  end
  L4_2 = Internal
  L4_2 = L4_2.ShowNotification
  L5_2 = Lang
  L6_2 = Config
  L6_2 = L6_2.Locales
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.notifications
  L5_2 = L5_2.npc_away
  L4_2(L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "AddTerritoryMarker"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:GetTerritory"
  L4_2 = false
  L5_2 = A0_2.territorycode
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = A0_2.type
    if "npc" == L3_2 then
      L3_2 = NpcBuilder
      L4_2 = true
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    else
      L3_2 = Config
      L3_2 = L3_2.Gangs
      L3_2 = L3_2.Markers
      L4_2 = A0_2.type
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.pay
      if L3_2 then
        L3_2 = lib
        L3_2 = L3_2.callback
        L3_2 = L3_2.await
        L4_2 = "origen_ilegal:server:MarkerPay"
        L5_2 = false
        L6_2 = Config
        L6_2 = L6_2.Gangs
        L6_2 = L6_2.Markers
        L7_2 = A0_2.type
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.pay
        L3_2 = L3_2(L4_2, L5_2, L6_2)
        if L3_2 then
          L4_2 = MarkerBuilder
          L5_2 = A0_2
          L6_2 = L2_2
          L7_2 = false
          L4_2(L5_2, L6_2, L7_2)
        end
      else
        L3_2 = MarkerBuilder
        L4_2 = A0_2
        L5_2 = L2_2
        L6_2 = false
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "MoveTerritoryMarker"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:GetTerritory"
  L4_2 = false
  L5_2 = A0_2.territorycode
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = MarkerBuilder
    L4_2 = A0_2
    L5_2 = L2_2
    L6_2 = true
    L3_2(L4_2, L5_2, L6_2)
  end
end
L0_1(L1_1, L2_1)
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L3_2 = building
  if L3_2 then
    return
  end
  L3_2 = 0.0
  L4_2 = nil
  building = true
  while true do
    L5_2 = Citizen
    L5_2 = L5_2.Wait
    L6_2 = 0
    L5_2(L6_2)
    L5_2 = ControlsNotify
    L6_2 = {}
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.drawtext
    L7_2 = L7_2.origen_notify
    L7_2 = L7_2.confirm
    L6_2.enter = L7_2
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.drawtext
    L7_2 = L7_2.origen_notify
    L7_2 = L7_2.rotate
    L6_2.wheel = L7_2
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.drawtext
    L7_2 = L7_2.origen_notify
    L7_2 = L7_2.cancel
    L6_2.borrar = L7_2
    L5_2(L6_2)
    L5_2 = false
    L6_2 = GetScreenCoords
    L7_2 = 100
    L6_2, L7_2 = L6_2(L7_2)
    L8_2 = vector3
    L9_2 = A1_2.coords
    L9_2 = L9_2.x
    L10_2 = A1_2.coords
    L10_2 = L10_2.y
    L11_2 = A1_2.coords
    L11_2 = L11_2.z
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2 - L8_2
    L8_2 = #L8_2
    L9_2 = Config
    L9_2 = L9_2.Gangs
    L9_2 = L9_2.TerritoryRadius
    if L8_2 < L9_2 then
      L5_2 = true
    end
    if L6_2 then
      L8_2 = GetEntityCoords
      L9_2 = PlayerPedId
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L9_2()
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      L9_2 = DrawLine
      L10_2 = L8_2.x
      L11_2 = L8_2.y
      L12_2 = L8_2.z
      L13_2 = L7_2.x
      L14_2 = L7_2.y
      L15_2 = L7_2.z
      L16_2 = 255
      if L5_2 then
        L17_2 = 255
        if L17_2 then
          goto lbl_81
        end
      end
      L17_2 = 0
      ::lbl_81::
      if L5_2 then
        L18_2 = 255
        if L18_2 then
          goto lbl_87
        end
      end
      L18_2 = 0
      ::lbl_87::
      L19_2 = 100
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      L9_2 = Config
      L9_2 = L9_2.Gangs
      L9_2 = L9_2.Markers
      L10_2 = A0_2.type
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.useheading
      if L9_2 then
        L9_2 = DrawMarker
        L10_2 = 20
        L11_2 = L7_2.x
        L12_2 = L7_2.y
        L13_2 = L7_2.z
        L13_2 = L13_2 + 1
        L14_2 = 0.0
        L15_2 = 0.0
        L16_2 = 0.0
        L17_2 = 90.0
        L18_2 = L3_2 - 180
        L19_2 = 0.0
        L20_2 = 0.3
        L21_2 = 0.3
        L22_2 = 0.5
        if L5_2 then
          L23_2 = 0
          if L23_2 then
            goto lbl_120
          end
        end
        L23_2 = 255
        ::lbl_120::
        L24_2 = 0
        L25_2 = 0
        L26_2 = 255
        L27_2 = false
        L28_2 = false
        L29_2 = 0
        L30_2 = false
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      else
        L9_2 = DrawMarker
        L10_2 = 20
        L11_2 = L7_2.x
        L12_2 = L7_2.y
        L13_2 = L7_2.z
        L13_2 = L13_2 + 1
        L14_2 = 0.0
        L15_2 = 0.0
        L16_2 = 0.0
        L17_2 = 0.0
        L18_2 = 0.0
        L19_2 = 0.0
        L20_2 = 0.3
        L21_2 = 0.3
        L22_2 = 0.3
        if L5_2 then
          L23_2 = 0
          if L23_2 then
            goto lbl_151
          end
        end
        L23_2 = 255
        ::lbl_151::
        L24_2 = 0
        L25_2 = 0
        L26_2 = 255
        L27_2 = false
        L28_2 = false
        L29_2 = 0
        L30_2 = true
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      end
    end
    L8_2 = IsControlJustPressed
    L9_2 = 0
    L10_2 = 241
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L3_2 = L3_2 + 10.0
      L8_2 = 360.0
      if L3_2 > L8_2 then
        L3_2 = 0.0
      end
    end
    L8_2 = IsControlJustPressed
    L9_2 = 0
    L10_2 = 242
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L3_2 = L3_2 - 10.0
      if L3_2 < 0.0 then
        L3_2 = 360.0
      end
    end
    L8_2 = IsControlJustPressed
    L9_2 = 0
    L10_2 = 191
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      if L5_2 then
        if A2_2 then
          L8_2 = TriggerServerEvent
          L9_2 = "origen_ilegal:server:UpdateTerritoryMarker"
          L10_2 = A0_2.territorycode
          L11_2 = A0_2.markercode
          L12_2 = {}
          L13_2 = L7_2.x
          L12_2.x = L13_2
          L13_2 = L7_2.y
          L12_2.y = L13_2
          L13_2 = L7_2.z
          L13_2 = L13_2 + 1
          L12_2.z = L13_2
          L12_2.w = L3_2
          L8_2(L9_2, L10_2, L11_2, L12_2)
          break
        end
        L8_2 = TriggerServerEvent
        L9_2 = "origen_ilegal:server:AddTerritoryMarker"
        L10_2 = A0_2.territorycode
        L11_2 = A0_2.type
        L12_2 = {}
        L13_2 = L7_2.x
        L12_2.x = L13_2
        L13_2 = L7_2.y
        L12_2.y = L13_2
        L13_2 = L7_2.z
        L13_2 = L13_2 + 1
        L12_2.z = L13_2
        L12_2.w = L3_2
        L8_2(L9_2, L10_2, L11_2, L12_2)
        break
      else
        L8_2 = Internal
        L8_2 = L8_2.ShowNotification
        L9_2 = Lang
        L10_2 = Config
        L10_2 = L10_2.Locales
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.notifications
        L9_2 = L9_2.not_territory_inside
        L8_2(L9_2)
      end
    end
    L8_2 = IsControlJustPressed
    L9_2 = 0
    L10_2 = 194
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      if not A2_2 then
        L8_2 = Config
        L8_2 = L8_2.Gangs
        L8_2 = L8_2.Markers
        L9_2 = A0_2.type
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.pay
        if L8_2 then
          L8_2 = lib
          L8_2 = L8_2.callback
          L8_2 = L8_2.await
          L9_2 = "origen_ilegal:server:GiveItems"
          L10_2 = false
          L11_2 = {}
          L12_2 = Config
          L12_2 = L12_2.Gangs
          L12_2 = L12_2.Markers
          L13_2 = A0_2.type
          L12_2 = L12_2[L13_2]
          L12_2 = L12_2.pay
          L11_2.money = L12_2
          L8_2(L9_2, L10_2, L11_2)
        end
      end
      break
    end
  end
  building = false
  L5_2 = ControlsNotify
  L5_2()
  L5_2 = Citizen
  L5_2 = L5_2.Wait
  L6_2 = 100
  L5_2(L6_2)
end
MarkerBuilder = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = building
  if L2_2 then
    return
  end
  L2_2 = 1
  L3_2 = pedsList
  L4_2 = GetScreenCoords
  L5_2 = 100
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = GetHashKey
  L7_2 = L3_2[L2_2]
  L6_2 = L6_2(L7_2)
  L7_2 = HasModelLoaded
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L7_2 = RequestModel
    L8_2 = L6_2
    L7_2(L8_2)
    while true do
      L7_2 = HasModelLoaded
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        break
      end
      L7_2 = Citizen
      L7_2 = L7_2.Wait
      L8_2 = 0
      L7_2(L8_2)
    end
  end
  L7_2 = CreatePed
  L8_2 = 4
  L9_2 = L6_2
  L10_2 = L5_2.x
  L11_2 = L5_2.y
  L12_2 = L5_2.z
  L13_2 = 0.0
  L14_2 = false
  L15_2 = true
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L8_2 = SetEntityAlpha
  L9_2 = L7_2
  L10_2 = 200
  L11_2 = false
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = FreezeEntityPosition
  L9_2 = L7_2
  L10_2 = true
  L8_2(L9_2, L10_2)
  L8_2 = SetEntityInvincible
  L9_2 = L7_2
  L10_2 = true
  L8_2(L9_2, L10_2)
  L8_2 = SetBlockingOfNonTemporaryEvents
  L9_2 = L7_2
  L10_2 = true
  L8_2(L9_2, L10_2)
  L8_2 = SetPedConfigFlag
  L9_2 = L7_2
  L10_2 = 79
  L11_2 = true
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = SetEntityCollision
  L9_2 = L7_2
  L10_2 = false
  L8_2(L9_2, L10_2)
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = 0
    L2_3 = GetHashKey
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    L3_3 = DoesEntityExist
    L4_3 = L7_2
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L3_3 = GetEntityHeading
      L4_3 = L7_2
      L3_3 = L3_3(L4_3)
      L1_3 = L3_3
      L3_3 = DeleteEntity
      L4_3 = L7_2
      L3_3(L4_3)
    end
    L3_3 = HasModelLoaded
    L4_3 = L2_3
    L3_3 = L3_3(L4_3)
    if not L3_3 then
      L3_3 = RequestModel
      L4_3 = L2_3
      L3_3(L4_3)
      while true do
        L3_3 = HasModelLoaded
        L4_3 = L2_3
        L3_3 = L3_3(L4_3)
        if L3_3 then
          break
        end
        L3_3 = Citizen
        L3_3 = L3_3.Wait
        L4_3 = 0
        L3_3(L4_3)
      end
    end
    L3_3 = CreatePed
    L4_3 = 4
    L5_3 = L2_3
    L6_3 = L5_2.x
    L7_3 = L5_2.y
    L8_3 = L5_2.z
    L9_3 = 0.0
    L10_3 = false
    L11_3 = true
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L7_2 = L3_3
    L3_3 = SetEntityAlpha
    L4_3 = L7_2
    L5_3 = 200
    L6_3 = false
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = FreezeEntityPosition
    L4_3 = L7_2
    L5_3 = true
    L3_3(L4_3, L5_3)
    L3_3 = SetEntityInvincible
    L4_3 = L7_2
    L5_3 = true
    L3_3(L4_3, L5_3)
    L3_3 = SetBlockingOfNonTemporaryEvents
    L4_3 = L7_2
    L5_3 = true
    L3_3(L4_3, L5_3)
    L3_3 = SetPedConfigFlag
    L4_3 = L7_2
    L5_3 = 79
    L6_3 = true
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = SetEntityCollision
    L4_3 = L7_2
    L5_3 = false
    L3_3(L4_3, L5_3)
    L3_3 = SetEntityHeading
    L4_3 = L7_2
    L5_3 = L1_3
    L3_3(L4_3, L5_3)
  end
  L9_2 = nil
  building = true
  while true do
    L10_2 = Citizen
    L10_2 = L10_2.Wait
    L11_2 = 0
    L10_2(L11_2)
    L10_2 = ControlsNotify
    L11_2 = {}
    L12_2 = Lang
    L13_2 = Config
    L13_2 = L13_2.Locales
    L12_2 = L12_2[L13_2]
    L12_2 = L12_2.drawtext
    L12_2 = L12_2.origen_notify
    L12_2 = L12_2.confirm
    L11_2.enter = L12_2
    L12_2 = Lang
    L13_2 = Config
    L13_2 = L13_2.Locales
    L12_2 = L12_2[L13_2]
    L12_2 = L12_2.drawtext
    L12_2 = L12_2.origen_notify
    L12_2 = L12_2.rotate
    L11_2.wheel = L12_2
    L12_2 = Lang
    L13_2 = Config
    L13_2 = L13_2.Locales
    L12_2 = L12_2[L13_2]
    L12_2 = L12_2.drawtext
    L12_2 = L12_2.origen_notify
    L12_2 = L12_2.previous_model
    L11_2.fizquierda = L12_2
    L12_2 = Lang
    L13_2 = Config
    L13_2 = L13_2.Locales
    L12_2 = L12_2[L13_2]
    L12_2 = L12_2.drawtext
    L12_2 = L12_2.origen_notify
    L12_2 = L12_2.next_model
    L11_2.fderecha = L12_2
    L10_2(L11_2)
    L10_2 = false
    L11_2 = GetScreenCoords
    L12_2 = 100
    L11_2, L12_2 = L11_2(L12_2)
    L5_2 = L12_2
    L4_2 = L11_2
    if A0_2 then
      L11_2 = vector3
      L12_2 = A1_2.coords
      L12_2 = L12_2.x
      L13_2 = A1_2.coords
      L13_2 = L13_2.y
      L14_2 = A1_2.coords
      L14_2 = L14_2.z
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L11_2 = L5_2 - L11_2
      L11_2 = #L11_2
      L12_2 = Config
      L12_2 = L12_2.Gangs
      L12_2 = L12_2.TerritoryRadius
      if not (L11_2 < L12_2) then
        goto lbl_135
      end
    end
    L10_2 = true
    ::lbl_135::
    if L4_2 then
      L11_2 = GetEntityCoords
      L12_2 = PlayerPedId
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L12_2()
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L12_2 = DrawLine
      L13_2 = L11_2.x
      L14_2 = L11_2.y
      L15_2 = L11_2.z
      L16_2 = L5_2.x
      L17_2 = L5_2.y
      L18_2 = L5_2.z
      L19_2 = 255
      if L10_2 then
        L20_2 = 255
        if L20_2 then
          goto lbl_155
        end
      end
      L20_2 = 0
      ::lbl_155::
      if L10_2 then
        L21_2 = 255
        if L21_2 then
          goto lbl_161
        end
      end
      L21_2 = 0
      ::lbl_161::
      L22_2 = 100
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L12_2 = SetEntityCoords
      L13_2 = L7_2
      L14_2 = L5_2.x
      L15_2 = L5_2.y
      L16_2 = L5_2.z
      L12_2(L13_2, L14_2, L15_2, L16_2)
    end
    if A0_2 then
      if L10_2 then
        L11_2 = SetEntityAlpha
        L12_2 = L7_2
        L13_2 = 200
        L14_2 = false
        L11_2(L12_2, L13_2, L14_2)
      else
        L11_2 = SetEntityAlpha
        L12_2 = L7_2
        L13_2 = 100
        L14_2 = false
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L11_2 = IsControlJustPressed
    L12_2 = 0
    L13_2 = 241
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = SetEntityHeading
      L12_2 = L7_2
      L13_2 = GetEntityHeading
      L14_2 = L7_2
      L13_2 = L13_2(L14_2)
      L13_2 = L13_2 + 10.0
      L11_2(L12_2, L13_2)
    end
    L11_2 = IsControlJustPressed
    L12_2 = 0
    L13_2 = 242
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = SetEntityHeading
      L12_2 = L7_2
      L13_2 = GetEntityHeading
      L14_2 = L7_2
      L13_2 = L13_2(L14_2)
      L13_2 = L13_2 - 10.0
      L11_2(L12_2, L13_2)
    end
    L11_2 = IsControlJustPressed
    L12_2 = 0
    L13_2 = 174
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      if 1 == L2_2 then
        L2_2 = #L3_2
      else
        L2_2 = L2_2 - 1
      end
      while true do
        L11_2 = IsModelInCdimage
        L12_2 = GetHashKey
        L13_2 = L3_2[L2_2]
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L12_2(L13_2)
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        if L11_2 then
          break
        end
        L11_2 = Citizen
        L11_2 = L11_2.Wait
        L12_2 = 0
        L11_2(L12_2)
        if 1 == L2_2 then
          L2_2 = #L3_2
        else
          L2_2 = L2_2 - 1
        end
      end
      L11_2 = L8_2
      L12_2 = L3_2[L2_2]
      L11_2(L12_2)
    end
    L11_2 = IsControlJustPressed
    L12_2 = 0
    L13_2 = 175
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = #L3_2
      if L2_2 == L11_2 then
        L2_2 = 1
      else
        L2_2 = L2_2 + 1
      end
      while true do
        L11_2 = IsModelInCdimage
        L12_2 = GetHashKey
        L13_2 = L3_2[L2_2]
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L12_2(L13_2)
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        if L11_2 then
          break
        end
        L11_2 = Citizen
        L11_2 = L11_2.Wait
        L12_2 = 0
        L11_2(L12_2)
        L11_2 = #L3_2
        if L2_2 == L11_2 then
          L2_2 = 1
        else
          L2_2 = L2_2 + 1
        end
      end
      L11_2 = L8_2
      L12_2 = L3_2[L2_2]
      L11_2(L12_2)
    end
    L11_2 = IsControlJustPressed
    L12_2 = 0
    L13_2 = 191
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      if not A0_2 or L10_2 then
        L11_2 = ResetEntityAlpha
        L12_2 = L7_2
        L11_2(L12_2)
        L11_2 = NetworkRegisterEntityAsNetworked
        L12_2 = L7_2
        L11_2(L12_2)
        L11_2 = GetEntityHeading
        L12_2 = L7_2
        L11_2 = L11_2(L12_2)
        L12_2 = SetEntityHeading
        L13_2 = L7_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
        L12_2 = GetEntityCoords
        L13_2 = L7_2
        L12_2 = L12_2(L13_2)
        if not A0_2 then
          L13_2 = TriggerServerEvent
          L14_2 = "origen_ilegal:server:CreateTerritory"
          L15_2 = {}
          L16_2 = GetStreetName
          L17_2 = L12_2
          L16_2 = L16_2(L17_2)
          L15_2.name = L16_2
          L15_2.main = true
          L15_2.coords = L12_2
          L16_2 = {}
          L17_2 = {}
          L18_2 = GetEntityModel
          L19_2 = L7_2
          L18_2 = L18_2(L19_2)
          L17_2.model = L18_2
          L18_2 = GetRandomName
          L19_2 = IsPedMale
          L20_2 = L7_2
          L19_2 = L19_2(L20_2)
          if L19_2 then
            L19_2 = "male"
            if L19_2 then
              goto lbl_336
            end
          end
          L19_2 = "female"
          ::lbl_336::
          L18_2 = L18_2(L19_2)
          L17_2.name = L18_2
          L18_2 = {}
          L19_2 = L12_2.x
          L18_2.x = L19_2
          L19_2 = L12_2.y
          L18_2.y = L19_2
          L19_2 = L12_2.z
          L18_2.z = L19_2
          L18_2.w = L11_2
          L17_2.coords = L18_2
          L18_2 = clothing
          if not L18_2 then
            L18_2 = {}
          end
          L17_2.clothing = L18_2
          L17_2.main = true
          L16_2[1] = L17_2
          L15_2.npcs = L16_2
          L13_2(L14_2, L15_2)
          L13_2 = exports
          L13_2 = L13_2.origen_ilegal
          L14_2 = L13_2
          L13_2 = L13_2.SendNUIMessage
          L15_2 = {}
          L15_2.action = "GangCreated"
          L13_2(L14_2, L15_2)
          L13_2 = exports
          L13_2 = L13_2.origen_ilegal
          L14_2 = L13_2
          L13_2 = L13_2.TogglePause
          L15_2 = true
          L13_2(L14_2, L15_2)
        else
          L13_2 = TriggerServerEvent
          L14_2 = "origen_ilegal:server:CreateNPC"
          L15_2 = A1_2.code
          L16_2 = {}
          L17_2 = GetEntityModel
          L18_2 = L7_2
          L17_2 = L17_2(L18_2)
          L16_2.model = L17_2
          L17_2 = GetRandomName
          L18_2 = IsPedMale
          L19_2 = L7_2
          L18_2 = L18_2(L19_2)
          if L18_2 then
            L18_2 = "male"
            if L18_2 then
              goto lbl_390
            end
          end
          L18_2 = "female"
          ::lbl_390::
          L17_2 = L17_2(L18_2)
          L16_2.name = L17_2
          L17_2 = {}
          L18_2 = L12_2.x
          L17_2.x = L18_2
          L18_2 = L12_2.y
          L17_2.y = L18_2
          L18_2 = L12_2.z
          L17_2.z = L18_2
          L17_2.w = L11_2
          L16_2.coords = L17_2
          L17_2 = clothing
          if not L17_2 then
            L17_2 = {}
          end
          L16_2.clothing = L17_2
          L13_2(L14_2, L15_2, L16_2)
        end
        L13_2 = DeleteEntity
        L14_2 = L7_2
        L13_2(L14_2)
        break
      else
        L11_2 = Internal
        L11_2 = L11_2.ShowNotification
        L12_2 = Lang
        L13_2 = Config
        L13_2 = L13_2.Locales
        L12_2 = L12_2[L13_2]
        L12_2 = L12_2.notifications
        L12_2 = L12_2.not_territory_inside
        L11_2(L12_2)
      end
    end
  end
  building = false
  L10_2 = ControlsNotify
  L10_2()
  L3_2 = nil
end
NpcBuilder = L0_1
