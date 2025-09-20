local L0_1, L1_1, L2_1, L3_1
L0_1 = false
function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = {}
    L5_2 = {}
    L6_2 = A0_2.x
    L5_2.x = L6_2
    L6_2 = A0_2.y
    L5_2.y = L6_2
    L6_2 = A0_2.z
    L5_2.z = L6_2
    L6_2 = A0_2.w
    L5_2.w = L6_2
    L5_2.type = "exit"
    L6_2 = Lang
    L7_2 = Config
    L7_2 = L7_2.Locales
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.drawtext
    L6_2 = L6_2.leave_lab
    L5_2.help = L6_2
    L6_2 = {}
    L7_2 = A1_2.x
    L6_2.x = L7_2
    L7_2 = A1_2.y
    L6_2.y = L7_2
    L7_2 = A1_2.z
    L6_2.z = L7_2
    L7_2 = A1_2.w
    L6_2.w = L7_2
    L6_2.type = "laptop"
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.drawtext
    L7_2 = L7_2.open_laptop
    L6_2.help = L7_2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
  end
  L5_2 = Citizen
  L5_2 = L5_2.CreateThread
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = false
    while true do
      L1_3 = L4_2
      if not L1_3 then
        break
      end
      L1_3 = L4_2
      L1_3 = #L1_3
      if not (L1_3 > 0) then
        break
      end
      L1_3 = 750
      L2_3 = GetEntityCoords
      L3_3 = PlayerPedId
      L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L3_3()
      L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      if not L0_3 then
        L3_3 = 1
        L4_3 = L4_2
        L4_3 = #L4_3
        L5_3 = 1
        for L6_3 = L3_3, L4_3, L5_3 do
          L7_3 = vector3
          L8_3 = L4_2
          L8_3 = L8_3[L6_3]
          L8_3 = L8_3.x
          L9_3 = L4_2
          L9_3 = L9_3[L6_3]
          L9_3 = L9_3.y
          L10_3 = L4_2
          L10_3 = L10_3[L6_3]
          L10_3 = L10_3.z
          L7_3 = L7_3(L8_3, L9_3, L10_3)
          L7_3 = L2_3 - L7_3
          L7_3 = #L7_3
          if L7_3 < 1.0 then
            L0_3 = L6_3
            break
          end
        end
      else
        L3_3 = L4_2
        L3_3 = L3_3[L0_3]
        if L3_3 then
          L3_3 = vector3
          L4_3 = L4_2
          L4_3 = L4_3[L0_3]
          L4_3 = L4_3.x
          L5_3 = L4_2
          L5_3 = L5_3[L0_3]
          L5_3 = L5_3.y
          L6_3 = L4_2
          L6_3 = L6_3[L0_3]
          L6_3 = L6_3.z
          L3_3 = L3_3(L4_3, L5_3, L6_3)
          L3_3 = L2_3 - L3_3
          L3_3 = #L3_3
          if L3_3 < 1.0 then
            L1_3 = 5
            L3_3 = origen_notify
            if L3_3 then
              L3_3 = notificacion
              if not L3_3 then
                L3_3 = exports
                L3_3 = L3_3.origen_notify
                L4_3 = L3_3
                L3_3 = L3_3.CreateHelp
                L5_3 = Lang
                L6_3 = Config
                L6_3 = L6_3.Locales
                L5_3 = L5_3[L6_3]
                L5_3 = L5_3.drawtext
                L5_3 = L5_3.origen_notify
                L5_3 = L5_3.E
                L6_3 = L4_2
                L6_3 = L6_3[L0_3]
                L6_3 = L6_3.type
                if "exit" == L6_3 then
                  L6_3 = Lang
                  L7_3 = Config
                  L7_3 = L7_3.Locales
                  L6_3 = L6_3[L7_3]
                  L6_3 = L6_3.drawtext
                  L6_3 = L6_3.origen_notify
                  L6_3 = L6_3.leave_lab
                  if L6_3 then
                    goto lbl_99
                  end
                end
                L6_3 = Lang
                L7_3 = Config
                L7_3 = L7_3.Locales
                L6_3 = L6_3[L7_3]
                L6_3 = L6_3.drawtext
                L6_3 = L6_3.origen_notify
                L6_3 = L6_3.open_laptop
                ::lbl_99::
                L3_3 = L3_3(L4_3, L5_3, L6_3)
                notificacion = L3_3
              else
                L3_3 = exports
                L3_3 = L3_3.origen_notify
                L4_3 = L3_3
                L3_3 = L3_3.UpdateHelp
                L5_3 = notificacion
                L6_3 = Lang
                L7_3 = Config
                L7_3 = L7_3.Locales
                L6_3 = L6_3[L7_3]
                L6_3 = L6_3.drawtext
                L6_3 = L6_3.origen_notify
                L6_3 = L6_3.E
                L7_3 = L4_2
                L7_3 = L7_3[L0_3]
                L7_3 = L7_3.type
                if "exit" == L7_3 then
                  L7_3 = Lang
                  L8_3 = Config
                  L8_3 = L8_3.Locales
                  L7_3 = L7_3[L8_3]
                  L7_3 = L7_3.drawtext
                  L7_3 = L7_3.origen_notify
                  L7_3 = L7_3.leave_lab
                  if L7_3 then
                    goto lbl_134
                  end
                end
                L7_3 = Lang
                L8_3 = Config
                L8_3 = L8_3.Locales
                L7_3 = L7_3[L8_3]
                L7_3 = L7_3.drawtext
                L7_3 = L7_3.origen_notify
                L7_3 = L7_3.open_laptop
                ::lbl_134::
                L3_3(L4_3, L5_3, L6_3, L7_3)
              end
            else
              L3_3 = Config
              L3_3 = L3_3.CustomNotify
              if L3_3 then
                L3_3 = ShowHelpNotification
                L4_3 = L4_2
                L4_3 = L4_3[L0_3]
                L4_3 = L4_3.help
                L3_3(L4_3)
                L3_3 = L4_2
                L3_3 = L3_3[L0_3]
                L3_3.noty = true
              else
                L3_3 = Config
                L3_3 = L3_3.Framework
                if "qb-core" == L3_3 then
                  L3_3 = L4_2
                  L3_3 = L3_3[L0_3]
                  L3_3 = L3_3.noty
                  if not L3_3 then
                    L3_3 = exports
                    L3_3 = L3_3["qb-core"]
                    L4_3 = L3_3
                    L3_3 = L3_3.DrawText
                    L5_3 = L4_2
                    L5_3 = L5_3[L0_3]
                    L5_3 = L5_3.help
                    L6_3 = "left"
                    L3_3(L4_3, L5_3, L6_3)
                    L3_3 = L4_2
                    L3_3 = L3_3[L0_3]
                    L3_3.noty = true
                  end
                else
                  L3_3 = Config
                  L3_3 = L3_3.Framework
                  if "esx" == L3_3 then
                    L3_3 = L4_2
                    L3_3 = L3_3[L0_3]
                    L3_3.noty = true
                    L3_3 = Framework
                    L3_3 = L3_3.ShowHelpNotification
                    L4_3 = L4_2
                    L4_3 = L4_3[L0_3]
                    L4_3 = L4_3.help
                    L5_3 = true
                    L3_3(L4_3, L5_3)
                  end
                end
              end
            end
            L3_3 = IsControlJustPressed
            L4_3 = 0
            L5_3 = 38
            L3_3 = L3_3(L4_3, L5_3)
            if L3_3 then
              L3_3 = notificacion
              if L3_3 then
                L3_3 = exports
                L3_3 = L3_3.origen_notify
                L4_3 = L3_3
                L3_3 = L3_3.RemoveHelp
                L5_3 = notificacion
                L3_3(L4_3, L5_3)
                notificacion = nil
              end
              L3_3 = debugPrint
              L4_3 = A2_2.code
              L3_3(L4_3)
              L3_3 = L4_2
              L3_3 = L3_3[L0_3]
              L3_3 = L3_3.type
              if "exit" == L3_3 then
                L3_3 = DoScreenFadeOut
                L4_3 = 500
                L3_3(L4_3)
                L3_3 = Citizen
                L3_3 = L3_3.Wait
                L4_3 = 1000
                L3_3(L4_3)
                L3_3 = UnloadRelation
                L3_3()
                L3_3 = TriggerServerEvent
                L4_3 = "origen_ilegal:server:ExitLab"
                L5_3 = A2_2.code
                L3_3(L4_3, L5_3)
                L3_3 = debugPrint
                L4_3 = "Exited lab"
                L3_3(L4_3)
                L3_3 = debugPrint
                L4_3 = "Coords: "
                L5_3 = A2_2.x
                L6_3 = ", "
                L7_3 = A2_2.y
                L8_3 = ", "
                L9_3 = A2_2.z
                L10_3 = ", "
                L11_3 = A2_2.w
                L4_3 = L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3 .. L9_3 .. L10_3 .. L11_3
                L3_3(L4_3)
                L3_3 = SetEntityCoords
                L4_3 = PlayerPedId
                L4_3 = L4_3()
                L5_3 = vec3
                L6_3 = A2_2.x
                L7_3 = A2_2.y
                L8_3 = A2_2.z
                L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L5_3(L6_3, L7_3, L8_3)
                L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
                L3_3 = SetEntityHeading
                L4_3 = PlayerPedId
                L4_3 = L4_3()
                L5_3 = A2_2.w
                L3_3(L4_3, L5_3)
                L3_3 = Citizen
                L3_3 = L3_3.Wait
                L4_3 = 1000
                L3_3(L4_3)
                L3_3 = DoScreenFadeIn
                L4_3 = 500
                L3_3(L4_3)
                L3_3 = nil
                L4_2 = L3_3
              else
                L3_3 = L4_2
                L3_3 = L3_3[L0_3]
                L3_3 = L3_3.type
                if "laptop" == L3_3 then
                  L3_3 = TriggerEvent
                  L4_3 = "origen_ilegal:client:OpenLabLaptop"
                  L5_3 = A2_2.code
                  L3_3(L4_3, L5_3)
                end
              end
            end
        end
        else
          L3_3 = L4_2
          L3_3 = L3_3[L0_3]
          if L3_3 then
            L3_3 = L4_2
            L3_3 = L3_3[L0_3]
            L3_3.noty = false
          end
          L3_3 = notificacion
          if L3_3 then
            L3_3 = exports
            L3_3 = L3_3.origen_notify
            L4_3 = L3_3
            L3_3 = L3_3.RemoveHelp
            L5_3 = notificacion
            L3_3(L4_3, L5_3)
            notificacion = nil
          end
          L3_3 = HideHelpNotification
          L3_3()
          L0_3 = false
        end
      end
      L3_3 = Citizen
      L3_3 = L3_3.Wait
      L4_3 = L1_3
      L3_3(L4_3)
    end
    L0_3 = nil
  end
  L5_2(L6_2)
  L5_2 = Citizen
  L5_2 = L5_2.CreateThread
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3
    while true do
      L0_3 = L4_2
      if not L0_3 then
        break
      end
      L0_3 = L4_2
      L0_3 = #L0_3
      if not (L0_3 > 0) then
        break
      end
      L0_3 = 750
      L1_3 = GetEntityCoords
      L2_3 = PlayerPedId
      L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3 = L2_3()
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3)
      L2_3 = 1
      L3_3 = L4_2
      L3_3 = #L3_3
      L4_3 = 1
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = vector3
        L7_3 = L4_2
        L7_3 = L7_3[L5_3]
        L7_3 = L7_3.x
        L8_3 = L4_2
        L8_3 = L8_3[L5_3]
        L8_3 = L8_3.y
        L9_3 = L4_2
        L9_3 = L9_3[L5_3]
        L9_3 = L9_3.z
        L6_3 = L6_3(L7_3, L8_3, L9_3)
        L6_3 = L1_3 - L6_3
        L6_3 = #L6_3
        if L6_3 < 30 then
          L0_3 = 0
          L6_3 = DrawMarker
          L7_3 = 20
          L8_3 = L4_2
          L8_3 = L8_3[L5_3]
          L8_3 = L8_3.x
          L9_3 = L4_2
          L9_3 = L9_3[L5_3]
          L9_3 = L9_3.y
          L10_3 = L4_2
          L10_3 = L10_3[L5_3]
          L10_3 = L10_3.z
          L11_3 = 0.0
          L12_3 = 0.0
          L13_3 = 0.0
          L14_3 = 0.0
          L15_3 = 0.0
          L16_3 = 0.0
          L17_3 = 0.3
          L18_3 = 0.3
          L19_3 = 0.3
          L20_3 = 0
          L21_3 = 0
          L22_3 = 0
          L23_3 = 255
          L24_3 = false
          L25_3 = false
          L26_3 = 0
          L27_3 = true
          L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3)
        end
      end
      L2_3 = Citizen
      L2_3 = L2_3.Wait
      L3_3 = L0_3
      L2_3(L3_3)
    end
  end
  L5_2(L6_2)
end
StartInteriorThread = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = GetHashKey
  L3_2 = "csb_mweather"
  L2_2 = L2_2(L3_2)
  L3_2 = RequestModel
  L4_2 = L2_2
  L3_2(L4_2)
  while true do
    L3_2 = HasModelLoaded
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      break
    end
    L3_2 = Wait
    L4_2 = 1
    L3_2(L4_2)
  end
  L3_2 = CreatePed
  L4_2 = 4
  L5_2 = L2_2
  L6_2 = A1_2.xyz
  L7_2 = A1_2.w
  L8_2 = true
  L9_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = SetPedRelationshipGroupHash
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "protection_"
  L8_2 = A0_2
  L7_2 = L7_2 .. L8_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = GiveWeaponToPed
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = 9999
  L8_2 = false
  L9_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = GiveWeaponComponentToPed
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = GetHashKey
  L8_2 = "COMPONENT_SMG_CLIP_02"
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = GiveWeaponComponentToPed
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = GetHashKey
  L8_2 = "COMPONENT_AT_AR_FLSH"
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = GiveWeaponComponentToPed
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = GetHashKey
  L8_2 = "COMPONENT_AT_SCOPE_MACRO_02"
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = GiveWeaponComponentToPed
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = GetHashKey
  L8_2 = "COMPONENT_AT_PI_SUPP"
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = SetCurrentPedWeapon
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = SetPedWeaponTintIndex
  L5_2 = L3_2
  L6_2 = GetHashKey
  L7_2 = "WEAPON_SMG"
  L6_2 = L6_2(L7_2)
  L7_2 = 4
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = SetPedCombatMovement
  L5_2 = L3_2
  L6_2 = 2
  L4_2(L5_2, L6_2)
  L4_2 = SetPedCombatRange
  L5_2 = L3_2
  L6_2 = 0
  L4_2(L5_2, L6_2)
  L4_2 = SetPedCombatAttributes
  L5_2 = L3_2
  L6_2 = 0
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = SetPedDropsWeaponsWhenDead
  L5_2 = L3_2
  L6_2 = false
  L4_2(L5_2, L6_2)
end
SpawnGuard = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = AddRelationshipGroup
  L3_2 = "protection_"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L2_2(L3_2)
  L2_2 = AddRelationshipGroup
  L3_2 = "ENEMY"
  L2_2(L3_2)
  L2_2 = SetRelationshipBetweenGroups
  L3_2 = 0
  L4_2 = GetHashKey
  L5_2 = "protection_"
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetHashKey
  L6_2 = "PLAYER"
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = SetRelationshipBetweenGroups
  L3_2 = 0
  L4_2 = GetHashKey
  L5_2 = "protection_"
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetHashKey
  L6_2 = "protection_"
  L7_2 = A0_2
  L6_2 = L6_2 .. L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = SetRelationshipBetweenGroups
  L3_2 = 5
  L4_2 = GetHashKey
  L5_2 = "protection_"
  L6_2 = A0_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetHashKey
  L6_2 = "ENEMY"
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  if A1_2 then
    L2_2 = SetPedRelationshipGroupHash
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetHashKey
    L5_2 = "ENEMY"
    L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  else
    L2_2 = SetPedRelationshipGroupHash
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = GetHashKey
    L5_2 = "PLAYER"
    L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end
LoadRelation = L1_1
function L1_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = SetPedRelationshipGroupHash
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = GetHashKey
  L3_2 = "PLAYER"
  L2_2, L3_2 = L2_2(L3_2)
  L0_2(L1_2, L2_2, L3_2)
end
UnloadRelation = L1_1
L1_1 = RegisterNetEvent
L2_1 = "inventory:client:onclose"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1
  if L1_2 then
    L1_2 = ClearPedTasks
    L2_2 = PlayerPedId
    L2_2, L3_2 = L2_2()
    L1_2(L2_2, L3_2)
    L1_2 = TriggerServerEvent
    L2_2 = "origen_ilegal:server:CloseLabLaptop"
    L3_2 = invid
    L1_2(L2_2, L3_2)
    L1_2 = false
    L0_1 = L1_2
  end
end
L1_1(L2_1, L3_1)
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = DoScreenFadeOut
  L3_2 = 500
  L2_2(L3_2)
  L2_2 = Citizen
  L2_2 = L2_2.Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:EnterLab"
  L4_2 = false
  L5_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.weed
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = SetEntityHeading
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.weed
  L6_2 = L6_2.coords
  L6_2 = L6_2.w
  L4_2(L5_2, L6_2)
  L4_2 = HasCollisionLoadedAroundEntity
  L5_2 = PlayerPedId
  L5_2, L6_2, L7_2, L8_2 = L5_2()
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = RequestCollisionAtCoord
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.weed
    L5_2 = L5_2.coords
    L5_2 = L5_2.xyz
    L4_2(L5_2)
    while true do
      L4_2 = HasCollisionLoadedAroundEntity
      L5_2 = PlayerPedId
      L5_2, L6_2, L7_2, L8_2 = L5_2()
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        break
      end
      L4_2 = Citizen
      L4_2 = L4_2.Wait
      L5_2 = 0
      L4_2(L5_2)
    end
  end
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.weed
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = LoadRelation
  L5_2 = A0_2.code
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = false
  end
  L4_2(L5_2, L6_2)
  L4_2 = SetupWeedInterior
  L5_2 = L2_2
  L6_2 = A0_2.code
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = StartInteriorThread
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.weed
  L5_2 = L5_2.coords
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.weed
  L6_2 = L6_2.laptop
  L7_2 = {}
  L8_2 = A0_2.x
  L7_2.x = L8_2
  L8_2 = A0_2.y
  L7_2.y = L8_2
  L8_2 = A0_2.z
  L7_2.z = L8_2
  L8_2 = A0_2.w
  L7_2.w = L8_2
  L8_2 = A0_2.code
  L7_2.code = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Citizen
  L4_2 = L4_2.Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = DoScreenFadeIn
  L5_2 = 500
  L4_2(L5_2)
end
EnterWeedLab = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = exports
  L3_2 = L3_2.bob74_ipl
  L4_2 = L3_2
  L3_2 = L3_2.GetBikerWeedFarmObject
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.LoadDefault
  L4_2()
  L4_2 = A0_2.ultraviolet
  if L4_2 then
    L4_2 = L3_2.Style
    L4_2 = L4_2.Set
    L5_2 = L3_2.Style
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.cams
  if L4_2 then
    L4_2 = L3_2.Security
    L4_2 = L4_2.Set
    L5_2 = L3_2.Security
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.ventilation
  if L4_2 then
    L4_2 = L3_2.Details
    L4_2 = L4_2.Enable
    L5_2 = L3_2.Details
    L5_2 = L5_2.fans
    L6_2 = true
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2.dry
  if L4_2 then
    L4_2 = L3_2.Details
    L4_2 = L4_2.Enable
    L5_2 = L3_2.Details
    L5_2 = L5_2.production
    L6_2 = true
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L3_2.Details
    L4_2 = L4_2.Enable
    L5_2 = L3_2.Details
    L5_2 = L5_2.drying
    L6_2 = true
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2.plants
  if L4_2 then
    L4_2 = 1
    L5_2 = A0_2.plants
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = "Plant"
      L9_2 = L7_2
      L8_2 = L8_2 .. L9_2
      L8_2 = L3_2[L8_2]
      if L8_2 then
        L8_2 = A0_2.plants
        L8_2 = L8_2[L7_2]
        L8_2 = L8_2.stage
        if "cutted" ~= L8_2 then
          L8_2 = "Plant"
          L9_2 = L7_2
          L8_2 = L8_2 .. L9_2
          L8_2 = L3_2[L8_2]
          L8_2 = L8_2.Set
          L9_2 = "Plant"
          L10_2 = L7_2
          L9_2 = L9_2 .. L10_2
          L9_2 = L3_2[L9_2]
          L9_2 = L9_2.Stage
          L10_2 = A0_2.plants
          L10_2 = L10_2[L7_2]
          L10_2 = L10_2.stage
          L9_2 = L9_2[L10_2]
          L10_2 = "Plant"
          L11_2 = L7_2
          L10_2 = L10_2 .. L11_2
          L10_2 = L3_2[L10_2]
          L10_2 = L10_2.Light
          L10_2 = L10_2.basic
          L11_2 = true
          L8_2(L9_2, L10_2, L11_2)
        else
          L8_2 = "Plant"
          L9_2 = L7_2
          L8_2 = L8_2 .. L9_2
          L8_2 = L3_2[L8_2]
          L8_2 = L8_2.Clear
          L8_2()
        end
      end
    end
  end
  if A1_2 and A2_2 then
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = math
    L5_2 = L5_2.random
    L6_2 = 500
    L7_2 = 1500
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = Config
    L4_2 = L4_2.Labs
    L4_2 = L4_2.weed
    L4_2 = L4_2.Guards
    L4_2 = #L4_2
    if L4_2 > 0 then
      L4_2 = FW_GetClosestPed
      L5_2 = Config
      L5_2 = L5_2.Labs
      L5_2 = L5_2.weed
      L5_2 = L5_2.Guards
      L5_2 = L5_2[1]
      L5_2 = L5_2.xyz
      L4_2 = L4_2(L5_2)
      if L4_2 > 0 then
        L5_2 = Config
        L5_2 = L5_2.Labs
        L5_2 = L5_2.weed
        L5_2 = L5_2.Guards
        L5_2 = L5_2[1]
        L5_2 = L5_2.xyz
        L6_2 = GetEntityCoords
        L7_2 = L4_2
        L6_2 = L6_2(L7_2)
        L5_2 = L5_2 - L6_2
        L5_2 = #L5_2
        if L5_2 < 30 then
          return
        end
      end
    end
    L4_2 = 1
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.weed
    L5_2 = L5_2.Guards
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = SpawnGuard
      L9_2 = A1_2
      L10_2 = Config
      L10_2 = L10_2.Labs
      L10_2 = L10_2.weed
      L10_2 = L10_2.Guards
      L10_2 = L10_2[L7_2]
      L8_2(L9_2, L10_2)
    end
  end
end
SetupWeedInterior = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = DoScreenFadeOut
  L3_2 = 500
  L2_2(L3_2)
  L2_2 = Citizen
  L2_2 = L2_2.Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:EnterLab"
  L4_2 = false
  L5_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.meth
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = SetEntityHeading
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.meth
  L6_2 = L6_2.coords
  L6_2 = L6_2.w
  L4_2(L5_2, L6_2)
  L4_2 = HasCollisionLoadedAroundEntity
  L5_2 = PlayerPedId
  L5_2, L6_2, L7_2, L8_2 = L5_2()
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = RequestCollisionAtCoord
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.meth
    L5_2 = L5_2.coords
    L5_2 = L5_2.xyz
    L4_2(L5_2)
    while true do
      L4_2 = HasCollisionLoadedAroundEntity
      L5_2 = PlayerPedId
      L5_2, L6_2, L7_2, L8_2 = L5_2()
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        break
      end
      L4_2 = Citizen
      L4_2 = L4_2.Wait
      L5_2 = 0
      L4_2(L5_2)
    end
  end
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.meth
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = LoadRelation
  L5_2 = A0_2.code
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = false
  end
  L4_2(L5_2, L6_2)
  L4_2 = SetupMethInterior
  L5_2 = L2_2
  L6_2 = A0_2.code
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = StartInteriorThread
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.meth
  L5_2 = L5_2.coords
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.meth
  L6_2 = L6_2.laptop
  L7_2 = {}
  L8_2 = A0_2.x
  L7_2.x = L8_2
  L8_2 = A0_2.y
  L7_2.y = L8_2
  L8_2 = A0_2.z
  L7_2.z = L8_2
  L8_2 = A0_2.w
  L7_2.w = L8_2
  L8_2 = A0_2.code
  L7_2.code = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Citizen
  L4_2 = L4_2.Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = DoScreenFadeIn
  L5_2 = 500
  L4_2(L5_2)
end
EnterMethLab = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = exports
  L3_2 = L3_2.bob74_ipl
  L4_2 = L3_2
  L3_2 = L3_2.GetBikerMethLabObject
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.LoadDefault
  L4_2()
  L4_2 = A0_2.cams
  if L4_2 then
    L4_2 = L3_2.Security
    L4_2 = L4_2.Set
    L5_2 = L3_2.Security
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.upgrade
  if L4_2 then
    L4_2 = L3_2.Style
    L4_2 = L4_2.Set
    L5_2 = L3_2.Style
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2.basic
    if L4_2 then
      L4_2 = L3_2.Style
      L4_2 = L4_2.Set
      L5_2 = L3_2.Style
      L5_2 = L5_2.basic
      L6_2 = true
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2.workers
  if L4_2 then
    L4_2 = RenewWorkers
    L5_2 = A0_2.workers
    L6_2 = "mp_m_meth_01"
    L7_2 = "meth"
    L4_2(L5_2, L6_2, L7_2)
  end
  if A1_2 and A2_2 then
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = math
    L5_2 = L5_2.random
    L6_2 = 500
    L7_2 = 1500
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = Config
    L4_2 = L4_2.Labs
    L4_2 = L4_2.meth
    L4_2 = L4_2.Guards
    L4_2 = #L4_2
    if L4_2 > 0 then
      L4_2 = FW_GetClosestPed
      L5_2 = Config
      L5_2 = L5_2.Labs
      L5_2 = L5_2.meth
      L5_2 = L5_2.Guards
      L5_2 = L5_2[1]
      L5_2 = L5_2.xyz
      L4_2 = L4_2(L5_2)
      if L4_2 > 0 then
        L5_2 = GetEntityModel
        L6_2 = L4_2
        L5_2 = L5_2(L6_2)
        L6_2 = GetHashKey
        L7_2 = "csb_mweather"
        L6_2 = L6_2(L7_2)
        if L5_2 == L6_2 then
          L5_2 = Config
          L5_2 = L5_2.Labs
          L5_2 = L5_2.meth
          L5_2 = L5_2.Guards
          L5_2 = L5_2[1]
          L5_2 = L5_2.xyz
          L6_2 = GetEntityCoords
          L7_2 = L4_2
          L6_2 = L6_2(L7_2)
          L5_2 = L5_2 - L6_2
          L5_2 = #L5_2
          if L5_2 < 30 then
            return
          end
        end
      end
    end
    L4_2 = 1
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.meth
    L5_2 = L5_2.Guards
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = SpawnGuard
      L9_2 = A1_2
      L10_2 = Config
      L10_2 = L10_2.Labs
      L10_2 = L10_2.meth
      L10_2 = L10_2.Guards
      L10_2 = L10_2[L7_2]
      L8_2(L9_2, L10_2)
    end
  end
end
SetupMethInterior = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = DoScreenFadeOut
  L3_2 = 500
  L2_2(L3_2)
  L2_2 = Citizen
  L2_2 = L2_2.Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:EnterLab"
  L4_2 = false
  L5_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.coke
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = SetEntityHeading
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.coke
  L6_2 = L6_2.coords
  L6_2 = L6_2.w
  L4_2(L5_2, L6_2)
  L4_2 = HasCollisionLoadedAroundEntity
  L5_2 = PlayerPedId
  L5_2, L6_2, L7_2, L8_2 = L5_2()
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = RequestCollisionAtCoord
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.coke
    L5_2 = L5_2.coords
    L5_2 = L5_2.xyz
    L4_2(L5_2)
    while true do
      L4_2 = HasCollisionLoadedAroundEntity
      L5_2 = PlayerPedId
      L5_2, L6_2, L7_2, L8_2 = L5_2()
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        break
      end
      L4_2 = Citizen
      L4_2 = L4_2.Wait
      L5_2 = 0
      L4_2(L5_2)
    end
  end
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.coke
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = LoadRelation
  L5_2 = A0_2.code
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = false
  end
  L4_2(L5_2, L6_2)
  L4_2 = SetupCokeInterior
  L5_2 = L2_2
  L6_2 = A0_2.code
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = StartInteriorThread
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.coke
  L5_2 = L5_2.coords
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.coke
  L6_2 = L6_2.laptop
  L7_2 = {}
  L8_2 = A0_2.x
  L7_2.x = L8_2
  L8_2 = A0_2.y
  L7_2.y = L8_2
  L8_2 = A0_2.z
  L7_2.z = L8_2
  L8_2 = A0_2.w
  L7_2.w = L8_2
  L8_2 = A0_2.code
  L7_2.code = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Citizen
  L4_2 = L4_2.Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = DoScreenFadeIn
  L5_2 = 500
  L4_2(L5_2)
end
EnterCokeLab = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = exports
  L3_2 = L3_2.bob74_ipl
  L4_2 = L3_2
  L3_2 = L3_2.GetBikerCocaineObject
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.LoadDefault
  L4_2()
  L4_2 = A0_2.cams
  if L4_2 then
    L4_2 = L3_2.Security
    L4_2 = L4_2.Set
    L5_2 = L3_2.Security
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.upgrade
  if L4_2 then
    L4_2 = 1
    L5_2 = 2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = L3_2.Details
      L8_2 = L8_2.Enable
      L9_2 = L3_2.Details
      L10_2 = "cokeUpgrade"
      L11_2 = L7_2
      L10_2 = L10_2 .. L11_2
      L9_2 = L9_2[L10_2]
      L10_2 = true
      L11_2 = false
      L8_2(L9_2, L10_2, L11_2)
    end
    L4_2 = L3_2.Style
    L4_2 = L4_2.Set
    L5_2 = L3_2.Style
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.workers
  if L4_2 then
    L4_2 = RenewWorkers
    L5_2 = A0_2.workers
    L6_2 = "mp_f_cocaine_01"
    L7_2 = "coke"
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2.security
  if L4_2 then
    L4_2 = L3_2.Security
    L4_2 = L4_2.Set
    L5_2 = L3_2.Security
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  if A1_2 and A2_2 then
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = math
    L5_2 = L5_2.random
    L6_2 = 500
    L7_2 = 1500
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L4_2 = Config
    L4_2 = L4_2.Labs
    L4_2 = L4_2.coke
    L4_2 = L4_2.Guards
    L4_2 = #L4_2
    if L4_2 > 0 then
      L4_2 = FW_GetClosestPed
      L5_2 = Config
      L5_2 = L5_2.Labs
      L5_2 = L5_2.coke
      L5_2 = L5_2.Guards
      L5_2 = L5_2[1]
      L5_2 = L5_2.xyz
      L4_2 = L4_2(L5_2)
      if L4_2 > 0 then
        L5_2 = GetEntityModel
        L6_2 = L4_2
        L5_2 = L5_2(L6_2)
        L6_2 = GetHashKey
        L7_2 = "csb_mweather"
        L6_2 = L6_2(L7_2)
        if L5_2 == L6_2 then
          L5_2 = Config
          L5_2 = L5_2.Labs
          L5_2 = L5_2.coke
          L5_2 = L5_2.Guards
          L5_2 = L5_2[1]
          L5_2 = L5_2.xyz
          L6_2 = GetEntityCoords
          L7_2 = L4_2
          L6_2 = L6_2(L7_2)
          L5_2 = L5_2 - L6_2
          L5_2 = #L5_2
          if L5_2 < 30 then
            return
          end
        end
      end
    end
    L4_2 = 1
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.coke
    L5_2 = L5_2.Guards
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = SpawnGuard
      L9_2 = A1_2
      L10_2 = Config
      L10_2 = L10_2.Labs
      L10_2 = L10_2.coke
      L10_2 = L10_2.Guards
      L10_2 = L10_2[L7_2]
      L8_2(L9_2, L10_2)
    end
  end
end
SetupCokeInterior = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = DoScreenFadeOut
  L3_2 = 500
  L2_2(L3_2)
  L2_2 = Citizen
  L2_2 = L2_2.Wait
  L3_2 = 1000
  L2_2(L3_2)
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:EnterLab"
  L4_2 = false
  L5_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.bunker
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = SetEntityHeading
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.bunker
  L6_2 = L6_2.coords
  L6_2 = L6_2.w
  L4_2(L5_2, L6_2)
  L4_2 = HasCollisionLoadedAroundEntity
  L5_2 = PlayerPedId
  L5_2, L6_2, L7_2, L8_2 = L5_2()
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = RequestCollisionAtCoord
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.bunker
    L5_2 = L5_2.coords
    L5_2 = L5_2.xyz
    L4_2(L5_2)
    while true do
      L4_2 = HasCollisionLoadedAroundEntity
      L5_2 = PlayerPedId
      L5_2, L6_2, L7_2, L8_2 = L5_2()
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        break
      end
      L4_2 = Citizen
      L4_2 = L4_2.Wait
      L5_2 = 0
      L4_2(L5_2)
    end
  end
  L4_2 = SetEntityCoords
  L5_2 = PlayerPedId
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.bunker
  L6_2 = L6_2.coords
  L6_2 = L6_2.xyz
  L4_2(L5_2, L6_2)
  L4_2 = LoadRelation
  L5_2 = A0_2.code
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = false
  end
  L4_2(L5_2, L6_2)
  L4_2 = SetupBunkerInterior
  L5_2 = L2_2
  L6_2 = A0_2.code
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = StartInteriorThread
  L5_2 = Config
  L5_2 = L5_2.Labs
  L5_2 = L5_2.bunker
  L5_2 = L5_2.coords
  L6_2 = Config
  L6_2 = L6_2.Labs
  L6_2 = L6_2.bunker
  L6_2 = L6_2.laptop
  L7_2 = {}
  L8_2 = A0_2.x
  L7_2.x = L8_2
  L8_2 = A0_2.y
  L7_2.y = L8_2
  L8_2 = A0_2.z
  L7_2.z = L8_2
  L8_2 = A0_2.w
  L7_2.w = L8_2
  L8_2 = A0_2.code
  L7_2.code = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Citizen
  L4_2 = L4_2.Wait
  L5_2 = 1000
  L4_2(L5_2)
  L4_2 = DoScreenFadeIn
  L5_2 = 500
  L4_2(L5_2)
end
EnterBunker = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = exports
  L3_2 = L3_2.bob74_ipl
  L4_2 = L3_2
  L3_2 = L3_2.GetGunrunningBunkerObject
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.LoadDefault
  L4_2()
  L4_2 = A0_2.upgrade
  if L4_2 then
    L4_2 = L3_2.Tier
    L4_2 = L4_2.Set
    L5_2 = L3_2.Tier
    L5_2 = L5_2.upgrade
    L6_2 = true
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2.security
  if L4_2 then
    L4_2 = L3_2.Security
    L4_2 = L4_2.Set
    L5_2 = L3_2.Security
    L5_2 = L5_2.upgrade
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.isolation
  if L4_2 then
    L4_2 = L3_2.Style
    L4_2 = L4_2.Set
    L5_2 = L3_2.Style
    L5_2 = L5_2.yellow
    L6_2 = true
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.workers
  if L4_2 then
    L4_2 = RenewWorkers
    L5_2 = A0_2.workers
    L6_2 = "ig_chef2"
    L7_2 = "bunker"
    L4_2(L5_2, L6_2, L7_2)
  end
  if A1_2 and A2_2 then
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = math
    L5_2 = L5_2.random
    L6_2 = 500
    L7_2 = 1500
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = Config
    L4_2 = L4_2.Labs
    L4_2 = L4_2.bunker
    L4_2 = L4_2.Guards
    L4_2 = #L4_2
    if L4_2 > 0 then
      L4_2 = FW_GetClosestPed
      L5_2 = Config
      L5_2 = L5_2.Labs
      L5_2 = L5_2.bunker
      L5_2 = L5_2.Guards
      L5_2 = L5_2[1]
      L5_2 = L5_2.xyz
      L4_2 = L4_2(L5_2)
      if L4_2 > 0 then
        L5_2 = GetEntityModel
        L6_2 = L4_2
        L5_2 = L5_2(L6_2)
        L6_2 = GetHashKey
        L7_2 = "csb_mweather"
        L6_2 = L6_2(L7_2)
        if L5_2 == L6_2 then
          L5_2 = Config
          L5_2 = L5_2.Labs
          L5_2 = L5_2.bunker
          L5_2 = L5_2.Guards
          L5_2 = L5_2[1]
          L5_2 = L5_2.xyz
          L6_2 = GetEntityCoords
          L7_2 = L4_2
          L6_2 = L6_2(L7_2)
          L5_2 = L5_2 - L6_2
          L5_2 = #L5_2
          if L5_2 < 30 then
            return
          end
        end
      end
    end
    L4_2 = 1
    L5_2 = Config
    L5_2 = L5_2.Labs
    L5_2 = L5_2.bunker
    L5_2 = L5_2.Guards
    L5_2 = #L5_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = SpawnGuard
      L9_2 = A1_2
      L10_2 = Config
      L10_2 = L10_2.Labs
      L10_2 = L10_2.bunker
      L10_2 = L10_2.Guards
      L10_2 = L10_2[L7_2]
      L8_2(L9_2, L10_2)
    end
  end
end
SetupBunkerInterior = L1_1
L1_1 = {}
L2_1 = {}
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = 1
  L4_2 = L1_1
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = DeleteEntity
    L8_2 = L1_1
    L8_2 = L8_2[L6_2]
    L7_2(L8_2)
  end
  L3_2 = {}
  L1_1 = L3_2
  L3_2 = 1
  L4_2 = L2_1
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = DeleteEntity
    L8_2 = L2_1
    L8_2 = L8_2[L6_2]
    L7_2(L8_2)
  end
  L3_2 = {}
  L2_1 = L3_2
  L3_2 = RequestModel
  L4_2 = A1_2
  L3_2(L4_2)
  while true do
    L3_2 = HasModelLoaded
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      break
    end
    L3_2 = Citizen
    L3_2 = L3_2.Wait
    L4_2 = 0
    L3_2(L4_2)
  end
  L3_2 = 1
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = Config
    L7_2 = L7_2.Labs
    L7_2 = L7_2[A2_2]
    L7_2 = L7_2.Workers
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.coords
    L8_2 = CreatePed
    L9_2 = 4
    L10_2 = GetHashKey
    L11_2 = A1_2
    L10_2 = L10_2(L11_2)
    L11_2 = L7_2.xyz
    L12_2 = vector3
    L13_2 = 0
    L14_2 = 0
    L15_2 = 1
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L11_2 = L11_2 - L12_2
    L12_2 = L7_2.w
    L13_2 = false
    L14_2 = false
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetEntityAsMissionEntity
    L10_2 = L8_2
    L11_2 = true
    L12_2 = true
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = SetBlockingOfNonTemporaryEvents
    L10_2 = L8_2
    L11_2 = true
    L9_2(L10_2, L11_2)
    L9_2 = FreezeEntityPosition
    L10_2 = L8_2
    L11_2 = true
    L9_2(L10_2, L11_2)
    L9_2 = SetEntityInvincible
    L10_2 = L8_2
    L11_2 = true
    L9_2(L10_2, L11_2)
    L9_2 = SetEntityHeading
    L10_2 = L8_2
    L11_2 = L7_2.w
    L9_2(L10_2, L11_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 0
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 1
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 2
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 3
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 4
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 5
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 6
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 7
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 8
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 9
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 10
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = SetPedComponentVariation
    L10_2 = L8_2
    L11_2 = 11
    L12_2 = 0
    L13_2 = 0
    L14_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = Config
    L9_2 = L9_2.Labs
    L9_2 = L9_2[A2_2]
    L9_2 = L9_2.Workers
    L9_2 = L9_2[L6_2]
    L9_2 = L9_2.anim
    if L9_2 then
      L9_2 = StartWorkerAnim
      L10_2 = L8_2
      L11_2 = Config
      L11_2 = L11_2.Labs
      L11_2 = L11_2[A2_2]
      L11_2 = L11_2.Workers
      L11_2 = L11_2[L6_2]
      L11_2 = L11_2.anim
      L9_2(L10_2, L11_2)
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_1
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end
RenewWorkers = L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = Citizen
  L2_2 = L2_2.Wait
  L3_2 = math
  L3_2 = L3_2.random
  L4_2 = 100
  L5_2 = 200
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2, L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L2_2 = A1_2.type
  if "normal" == L2_2 then
    L2_2 = RequestAnimDict
    L3_2 = A1_2.dict
    L2_2(L3_2)
    while true do
      L2_2 = HasAnimDictLoaded
      L3_2 = A1_2.dict
      L2_2 = L2_2(L3_2)
      if L2_2 then
        break
      end
      L2_2 = Citizen
      L2_2 = L2_2.Wait
      L3_2 = 0
      L2_2(L3_2)
    end
    L2_2 = TaskPlayAnim
    L3_2 = A0_2
    L4_2 = A1_2.dict
    L5_2 = A1_2.anim
    L6_2 = 1.5
    L7_2 = 1.5
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L2_2 = A1_2.prop
    if not L2_2 then
      goto lbl_229
    end
    L2_2 = RequestModel
    L3_2 = A1_2.prop
    L2_2(L3_2)
    while true do
      L2_2 = HasModelLoaded
      L3_2 = A1_2.prop
      L2_2 = L2_2(L3_2)
      if L2_2 then
        break
      end
      L2_2 = Citizen
      L2_2 = L2_2.Wait
      L3_2 = 0
      L2_2(L3_2)
    end
    L2_2 = CreateObject
    L3_2 = GetHashKey
    L4_2 = A1_2.prop
    L3_2 = L3_2(L4_2)
    L4_2 = GetEntityCoords
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L5_2 = false
    L6_2 = false
    L7_2 = false
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    L3_2 = AttachEntityToEntity
    L4_2 = L2_2
    L5_2 = A0_2
    L6_2 = GetPedBoneIndex
    L7_2 = A0_2
    L8_2 = A1_2.propbone
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.propoffset
    L7_2 = L7_2[1]
    L8_2 = A1_2.propoffset
    L8_2 = L8_2[2]
    L9_2 = A1_2.propoffset
    L9_2 = L9_2[3]
    L10_2 = A1_2.propoffset
    L10_2 = L10_2[4]
    L11_2 = A1_2.propoffset
    L11_2 = L11_2[5]
    L12_2 = A1_2.propoffset
    L12_2 = L12_2[6]
    L13_2 = true
    L14_2 = true
    L15_2 = false
    L16_2 = true
    L17_2 = 1
    L18_2 = true
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L2_1
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L2_2 = A1_2.type
    if "scenario" == L2_2 then
      L2_2 = TaskStartScenarioInPlace
      L3_2 = A0_2
      L4_2 = A1_2.anim
      L5_2 = 0
      L6_2 = true
      L2_2(L3_2, L4_2, L5_2, L6_2)
    else
      L2_2 = A1_2.type
      if "scene" == L2_2 then
        L2_2 = RequestAnimDict
        L3_2 = A1_2.dict
        L2_2(L3_2)
        while true do
          L2_2 = HasAnimDictLoaded
          L3_2 = A1_2.dict
          L2_2 = L2_2(L3_2)
          if L2_2 then
            break
          end
          L2_2 = Citizen
          L2_2 = L2_2.Wait
          L3_2 = 0
          L2_2(L3_2)
        end
        L2_2 = GetEntityCoords
        L3_2 = A0_2
        L2_2 = L2_2(L3_2)
        L3_2 = A1_2.offset
        L2_2 = L2_2 - L3_2
        L3_2 = A1_2.rotation
        if L3_2 then
          L3_2 = GetOffsetFromEntityInWorldCoords
          L4_2 = A0_2
          L5_2 = A1_2.offset
          L3_2 = L3_2(L4_2, L5_2)
          L2_2 = L3_2
        end
        L3_2 = CreateSynchronizedScene
        L4_2 = L2_2
        L5_2 = 0.0
        L6_2 = 0.0
        L7_2 = A1_2.rotation
        if L7_2 then
          L7_2 = GetEntityHeading
          L8_2 = A0_2
          L7_2 = L7_2(L8_2)
          L8_2 = A1_2.rotation
          L7_2 = L7_2 - L8_2
          if L7_2 then
            goto lbl_153
          end
        end
        L7_2 = 0.0
        ::lbl_153::
        L8_2 = 2
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        L4_2 = SetSynchronizedSceneLooped
        L5_2 = L3_2
        L6_2 = true
        L4_2(L5_2, L6_2)
        L4_2 = SetSynchronizedScenePhase
        L5_2 = L3_2
        L6_2 = 0.0
        L4_2(L5_2, L6_2)
        L4_2 = TaskSynchronizedScene
        L5_2 = A0_2
        L6_2 = L3_2
        L7_2 = A1_2.dict
        L8_2 = A1_2.anim
        L9_2 = 1000.0
        L10_2 = -1000.0
        L11_2 = 0
        L12_2 = 0
        L13_2 = 1148846080
        L14_2 = 0
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
        L4_2 = 1
        L5_2 = A1_2.props
        L5_2 = #L5_2
        L6_2 = 1
        for L7_2 = L4_2, L5_2, L6_2 do
          L8_2 = RequestModel
          L9_2 = A1_2.props
          L9_2 = L9_2[L7_2]
          L8_2(L9_2)
          while true do
            L8_2 = HasModelLoaded
            L9_2 = A1_2.props
            L9_2 = L9_2[L7_2]
            L8_2 = L8_2(L9_2)
            if L8_2 then
              break
            end
            L8_2 = Citizen
            L8_2 = L8_2.Wait
            L9_2 = 0
            L8_2(L9_2)
          end
          L8_2 = CreateObject
          L9_2 = GetHashKey
          L10_2 = A1_2.props
          L10_2 = L10_2[L7_2]
          L9_2 = L9_2(L10_2)
          L10_2 = GetEntityCoords
          L11_2 = A0_2
          L10_2 = L10_2(L11_2)
          L11_2 = false
          L12_2 = true
          L13_2 = false
          L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
          L9_2 = SetEntityCollision
          L10_2 = L8_2
          L11_2 = false
          L12_2 = false
          L9_2(L10_2, L11_2, L12_2)
          L9_2 = PlaySynchronizedEntityAnim
          L10_2 = L8_2
          L11_2 = L3_2
          L12_2 = A1_2.propsanims
          L12_2 = L12_2[L7_2]
          L13_2 = A1_2.dict
          L14_2 = 1000.0
          L15_2 = -1000.0
          L16_2 = 0
          L17_2 = 1148846080
          L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L2_1
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  ::lbl_229::
end
StartWorkerAnim = L3_1
