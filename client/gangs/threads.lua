local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = false
L1_1 = nil
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if A0_2 then
    L1_2 = L0_1
    if L1_2 then
      L1_2 = L0_1
      L1_2 = #L1_2
      L1_2 = L1_2 > 0
    end
    L2_2 = {}
    L0_1 = L2_2
    L2_2 = {}
    L3_2 = 1
    L4_2 = #A0_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A0_2[L6_2]
      L7_2 = L7_2.markers
      if L7_2 then
        L7_2 = 1
        L8_2 = A0_2[L6_2]
        L8_2 = L8_2.markers
        L8_2 = #L8_2
        L9_2 = 1
        for L10_2 = L7_2, L8_2, L9_2 do
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L0_1
          L13_2 = A0_2[L6_2]
          L13_2 = L13_2.markers
          L13_2 = L13_2[L10_2]
          L11_2(L12_2, L13_2)
        end
        L7_2 = A0_2[L6_2]
        L7_2 = L7_2.main
        if L7_2 then
          L7_2 = vector3
          L8_2 = A0_2[L6_2]
          L8_2 = L8_2.coords
          L8_2 = L8_2.x
          L9_2 = A0_2[L6_2]
          L9_2 = L9_2.coords
          L9_2 = L9_2.y
          L10_2 = A0_2[L6_2]
          L10_2 = L10_2.coords
          L10_2 = L10_2.z
          L7_2 = L7_2(L8_2, L9_2, L10_2)
          L1_1 = L7_2
        end
      end
      L7_2 = 1
      L8_2 = A0_2[L6_2]
      L8_2 = L8_2.npcs
      L8_2 = #L8_2
      L9_2 = 1
      for L10_2 = L7_2, L8_2, L9_2 do
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = {}
        L14_2 = A0_2[L6_2]
        L14_2 = L14_2.npcs
        L14_2 = L14_2[L10_2]
        L14_2 = L14_2.name
        L13_2.name = L14_2
        L14_2 = A0_2[L6_2]
        L14_2 = L14_2.npcs
        L14_2 = L14_2[L10_2]
        L14_2 = L14_2.code
        L13_2.code = L14_2
        L14_2 = A0_2[L6_2]
        L14_2 = L14_2.code
        L13_2.territory = L14_2
        L14_2 = A0_2[L6_2]
        L14_2 = L14_2.npcs
        L14_2 = L14_2[L10_2]
        L14_2 = L14_2.main
        L13_2.main = L14_2
        L14_2 = vector3
        L15_2 = A0_2[L6_2]
        L15_2 = L15_2.npcs
        L15_2 = L15_2[L10_2]
        L15_2 = L15_2.coords
        L15_2 = L15_2.x
        L16_2 = A0_2[L6_2]
        L16_2 = L16_2.npcs
        L16_2 = L16_2[L10_2]
        L16_2 = L16_2.coords
        L16_2 = L16_2.y
        L17_2 = A0_2[L6_2]
        L17_2 = L17_2.npcs
        L17_2 = L17_2[L10_2]
        L17_2 = L17_2.coords
        L17_2 = L17_2.z
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L13_2.coords = L14_2
        L11_2(L12_2, L13_2)
      end
    end
    L3_2 = SetTargetsNPC
    L4_2 = L2_2
    L3_2(L4_2)
    L2_2 = nil
    if L1_2 then
      return
    end
    L3_2 = Citizen
    L3_2 = L3_2.CreateThread
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = false
      while true do
        L1_3 = L0_1
        if not L1_3 then
          break
        end
        L1_3 = L0_1
        L1_3 = #L1_3
        if not (L1_3 > 0) then
          break
        end
        L1_3 = 750
        L2_3 = GetEntityCoords
        L3_3 = PlayerPedId
        L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L3_3()
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
        if not L0_3 then
          L3_3 = 1
          L4_3 = L0_1
          L4_3 = #L4_3
          L5_3 = 1
          for L6_3 = L3_3, L4_3, L5_3 do
            L7_3 = Config
            L7_3 = L7_3.Gangs
            L7_3 = L7_3.Markers
            L8_3 = L0_1
            L8_3 = L8_3[L6_3]
            L8_3 = L8_3.type
            L7_3 = L7_3[L8_3]
            if L7_3 then
              L7_3 = vector3
              L8_3 = L0_1
              L8_3 = L8_3[L6_3]
              L8_3 = L8_3.x
              L9_3 = L0_1
              L9_3 = L9_3[L6_3]
              L9_3 = L9_3.y
              L10_3 = L0_1
              L10_3 = L10_3[L6_3]
              L10_3 = L10_3.z
              L7_3 = L7_3(L8_3, L9_3, L10_3)
              L7_3 = L2_3 - L7_3
              L7_3 = #L7_3
              L8_3 = Config
              L8_3 = L8_3.Gangs
              L8_3 = L8_3.Markers
              L9_3 = L0_1
              L9_3 = L9_3[L6_3]
              L9_3 = L9_3.type
              L8_3 = L8_3[L9_3]
              L8_3 = L8_3.radius
              if L7_3 < L8_3 then
                L0_3 = L6_3
                break
              end
            end
          end
        else
          L3_3 = L0_1
          L3_3 = L3_3[L0_3]
          if L3_3 then
            L3_3 = vector3
            L4_3 = L0_1
            L4_3 = L4_3[L0_3]
            L4_3 = L4_3.x
            L5_3 = L0_1
            L5_3 = L5_3[L0_3]
            L5_3 = L5_3.y
            L6_3 = L0_1
            L6_3 = L6_3[L0_3]
            L6_3 = L6_3.z
            L3_3 = L3_3(L4_3, L5_3, L6_3)
            L3_3 = L2_3 - L3_3
            L3_3 = #L3_3
            L4_3 = Config
            L4_3 = L4_3.Gangs
            L4_3 = L4_3.Markers
            L5_3 = L0_1
            L5_3 = L5_3[L0_3]
            L5_3 = L5_3.type
            L4_3 = L4_3[L5_3]
            L4_3 = L4_3.radius
            if L3_3 < L4_3 then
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
                  L6_3 = Config
                  L6_3 = L6_3.Gangs
                  L6_3 = L6_3.Markers
                  L7_3 = L0_1
                  L7_3 = L7_3[L0_3]
                  L7_3 = L7_3.type
                  L6_3 = L6_3[L7_3]
                  L6_3 = L6_3.label
                  L3_3 = L3_3(L4_3, L5_3, L6_3)
                  notificacion = L3_3
                end
              else
                L3_3 = Config
                L3_3 = L3_3.CustomNotify
                if L3_3 then
                  L3_3 = ShowHelpNotification
                  L4_3 = Lang
                  L5_3 = Config
                  L5_3 = L5_3.Locales
                  L4_3 = L4_3[L5_3]
                  L4_3 = L4_3.drawtext
                  L4_3 = L4_3.enter_lab
                  L5_3 = L4_3
                  L4_3 = L4_3.format
                  L6_3 = Config
                  L6_3 = L6_3.Gangs
                  L6_3 = L6_3.Markers
                  L7_3 = L0_1
                  L7_3 = L7_3[L0_3]
                  L7_3 = L7_3.type
                  L6_3 = L6_3[L7_3]
                  L6_3 = L6_3.label
                  L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3, L6_3)
                  L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
                else
                  L3_3 = Config
                  L3_3 = L3_3.Framework
                  if "qb-core" == L3_3 then
                    L3_3 = L0_1
                    L3_3 = L3_3[L0_3]
                    L3_3 = L3_3.noty
                    if not L3_3 then
                      L3_3 = building
                      if not L3_3 then
                        L3_3 = exports
                        L3_3 = L3_3["qb-core"]
                        L4_3 = L3_3
                        L3_3 = L3_3.DrawText
                        L5_3 = Lang
                        L6_3 = Config
                        L6_3 = L6_3.Locales
                        L5_3 = L5_3[L6_3]
                        L5_3 = L5_3.drawtext
                        L5_3 = L5_3.enter_lab
                        L6_3 = L5_3
                        L5_3 = L5_3.format
                        L7_3 = Config
                        L7_3 = L7_3.Gangs
                        L7_3 = L7_3.Markers
                        L8_3 = L0_1
                        L8_3 = L8_3[L0_3]
                        L8_3 = L8_3.type
                        L7_3 = L7_3[L8_3]
                        L7_3 = L7_3.label
                        L5_3 = L5_3(L6_3, L7_3)
                        L6_3 = true
                        L3_3(L4_3, L5_3, L6_3)
                      end
                      L3_3 = L0_1
                      L3_3 = L3_3[L0_3]
                      L3_3.noty = true
                    end
                  else
                    L3_3 = Config
                    L3_3 = L3_3.Framework
                    if "esx" == L3_3 then
                      L3_3 = Framework
                      L3_3 = L3_3.ShowHelpNotification
                      L4_3 = Lang
                      L5_3 = Config
                      L5_3 = L5_3.Locales
                      L4_3 = L4_3[L5_3]
                      L4_3 = L4_3.drawtext
                      L4_3 = L4_3.enter_lab
                      L5_3 = L4_3
                      L4_3 = L4_3.format
                      L6_3 = Config
                      L6_3 = L6_3.Gangs
                      L6_3 = L6_3.Markers
                      L7_3 = L0_1
                      L7_3 = L7_3[L0_3]
                      L7_3 = L7_3.type
                      L6_3 = L6_3[L7_3]
                      L6_3 = L6_3.label
                      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3, L6_3)
                      L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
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
                L3_3 = TriggerEvent
                L4_3 = "origen_ilegal:client:MarkerAction"
                L5_3 = L0_1
                L5_3 = L5_3[L0_3]
                L3_3(L4_3, L5_3)
              end
          end
          else
            L3_3 = L0_1
            L3_3 = L3_3[L0_3]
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
              L3_3 = L0_1
              L3_3 = L3_3[L0_3]
              L3_3.noty = false
            end
            L3_3 = building
            if not L3_3 then
              L3_3 = HideHelpNotification
              L3_3()
            end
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
    L3_2(L4_2)
    L3_2 = Citizen
    L3_2 = L3_2.CreateThread
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3, L25_3, L26_3, L27_3
      while true do
        L0_3 = L0_1
        if not L0_3 then
          break
        end
        L0_3 = L0_1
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
        L3_3 = L0_1
        L3_3 = #L3_3
        L4_3 = 1
        for L5_3 = L2_3, L3_3, L4_3 do
          L6_3 = vector3
          L7_3 = L0_1
          L7_3 = L7_3[L5_3]
          L7_3 = L7_3.x
          L8_3 = L0_1
          L8_3 = L8_3[L5_3]
          L8_3 = L8_3.y
          L9_3 = L0_1
          L9_3 = L9_3[L5_3]
          L9_3 = L9_3.z
          L6_3 = L6_3(L7_3, L8_3, L9_3)
          L6_3 = L1_3 - L6_3
          L6_3 = #L6_3
          if L6_3 < 30 then
            L0_3 = 0
            L6_3 = Config
            L6_3 = L6_3.CustomMarker
            if L6_3 then
              L6_3 = vector3
              L7_3 = L0_1
              L7_3 = L7_3[L5_3]
              L7_3 = L7_3.x
              L8_3 = L0_1
              L8_3 = L8_3[L5_3]
              L8_3 = L8_3.y
              L9_3 = L0_1
              L9_3 = L9_3[L5_3]
              L9_3 = L9_3.z
              L6_3 = L6_3(L7_3, L8_3, L9_3)
              L7_3 = Custom
              L7_3 = L7_3.DrawMarker
              L8_3 = L6_3
              L9_3 = L0_1
              L9_3 = L9_3[L5_3]
              L9_3 = L9_3.type
              L7_3(L8_3, L9_3)
            else
              L6_3 = DrawMarker
              L7_3 = 20
              L8_3 = L0_1
              L8_3 = L8_3[L5_3]
              L8_3 = L8_3.x
              L9_3 = L0_1
              L9_3 = L9_3[L5_3]
              L9_3 = L9_3.y
              L10_3 = L0_1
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
        end
        L2_3 = Citizen
        L2_3 = L2_3.Wait
        L3_3 = L0_3
        L2_3(L3_3)
      end
    end
    L3_2(L4_2)
  else
    L1_2 = false
    L0_1 = L1_2
    L1_2 = nil
    L1_1 = L1_2
    L1_2 = SetTargetsNPC
    L2_2 = false
    L1_2(L2_2)
  end
end
MarkersThread = L2_1
function L2_1()
  local L0_2, L1_2
  L0_2 = L1_1
  if not L0_2 then
    L0_2 = false
  end
  return L0_2
end
GetMainCoords = L2_1
L2_1 = exports
L3_1 = "GetMainCoords"
L4_1 = GetMainCoords
L2_1(L3_1, L4_1)
