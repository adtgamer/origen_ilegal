local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = GetGameTimer
L0_1 = L0_1()
L1_1 = false
L2_1 = false
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = GetGameTimer
  L1_2 = L1_2()
  L2_2 = L0_1
  L1_2 = L1_2 - L2_2
  L2_2 = 1000
  if L1_2 < L2_2 then
    L1_2 = L1_1
    return L1_2
  end
  L1_2 = 1
  L2_2 = Sprays
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = Sprays
    L5_2 = L5_2[L4_2]
    L5_2 = L5_2.coords
    L5_2 = L5_2.xyz
    L5_2 = L5_2 - A0_2
    L5_2 = #L5_2
    if L5_2 < 3 then
      L6_2 = false
      L1_1 = L6_2
      L6_2 = L1_1
      return L6_2
    else
      L6_2 = Config
      L6_2 = L6_2.Gangs
      L6_2 = L6_2.TerritoryRadius
      if L5_2 < L6_2 then
        L6_2 = Lang
        L7_2 = Config
        L7_2 = L7_2.Locales
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.notifications
        L6_2 = L6_2.closetograffiti
        L1_1 = L6_2
        L6_2 = L1_1
        return L6_2
      else
        L6_2 = Config
        L6_2 = L6_2.Gangs
        L6_2 = L6_2.TerritoryRadius
        L6_2 = L6_2 * 2
        if L5_2 < L6_2 then
          L6_2 = Sprays
          L6_2 = L6_2[L4_2]
          L6_2 = L6_2.gang
          L7_2 = L2_1
          if L6_2 == L7_2 then
            L6_2 = false
            L1_1 = L6_2
            L6_2 = L1_1
            return L6_2
          end
        end
      end
    end
  end
  L1_2 = exports
  L1_2 = L1_2.origen_ilegal
  L2_2 = L1_2
  L1_2 = L1_2.GetMainCoords
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2 - A0_2
    L2_2 = #L2_2
    if L2_2 then
      goto lbl_75
    end
  end
  L2_2 = 500
  ::lbl_75::
  L3_2 = Config
  L3_2 = L3_2.Gangs
  L3_2 = L3_2.TerritoryRadius
  if L2_2 < L3_2 then
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.closetoterritory
    L1_1 = L3_2
    L3_2 = L1_1
    return L3_2
  else
    L3_2 = Config
    L3_2 = L3_2.Gangs
    L3_2 = L3_2.TerritoryRadius
    L3_2 = L3_2 * 2
    if L2_2 < L3_2 then
      L3_2 = false
      L1_1 = L3_2
      L3_2 = L1_1
      return L3_2
    end
  end
  L3_2 = Lang
  L4_2 = Config
  L4_2 = L4_2.Locales
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.notifications
  L3_2 = L3_2.farfromterritory
  L1_1 = L3_2
  L3_2 = L1_1
  return L3_2
end
TerritorySpray = L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = 1
  L3_2 = Sprays
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = Sprays
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.coords
    L6_2 = L6_2.xyz
    L7_2 = A0_2.xyz
    L6_2 = L6_2 - L7_2
    L6_2 = #L6_2
    if L6_2 < 10 then
      L6_2 = FW_GetPlayerData
      L6_2 = L6_2()
      L7_2 = exports
      L7_2 = L7_2.origen_ilegal
      L8_2 = L7_2
      L7_2 = L7_2.GetGangID
      L7_2 = L7_2(L8_2)
      L8_2 = Sprays
      L8_2 = L8_2[L5_2]
      L8_2 = L8_2.gang
      if L7_2 == L8_2 then
        L7_2 = false
        return L7_2
      end
      if A1_2 then
        L7_2 = TriggerServerEvent
        L8_2 = "origen_ilegal:server:NotifyGang"
        L9_2 = Sprays
        L9_2 = L9_2[L5_2]
        L9_2 = L9_2.gang
        L10_2 = Lang
        L11_2 = Config
        L11_2 = L11_2.Locales
        L10_2 = L10_2[L11_2]
        L10_2 = L10_2.notifications
        L10_2 = L10_2.erasinggraffiti
        L7_2(L8_2, L9_2, L10_2)
      else
        L7_2 = lib
        L7_2 = L7_2.callback
        L7_2 = L7_2.await
        L8_2 = "origen_ilegal:server:IsDiscoveredAndMin"
        L9_2 = false
        L10_2 = Sprays
        L10_2 = L10_2[L5_2]
        L10_2 = L10_2.gang
        L11_2 = Sprays
        L11_2 = L11_2[L5_2]
        L11_2 = L11_2.coords
        L11_2 = L11_2.xyz
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
        if true ~= L7_2 then
          L8_2 = Internal
          L8_2 = L8_2.ShowNotification
          L9_2 = L7_2
          L10_2 = "error"
          L8_2(L9_2, L10_2)
          L8_2 = "Cancell"
          return L8_2
        end
        L8_2 = TriggerServerEvent
        L9_2 = "origen_ilegal:server:NotifyGang"
        L10_2 = Sprays
        L10_2 = L10_2[L5_2]
        L10_2 = L10_2.gang
        L11_2 = Lang
        L12_2 = Config
        L12_2 = L12_2.Locales
        L11_2 = L11_2[L12_2]
        L11_2 = L11_2.notifications
        L11_2 = L11_2.coveringgraffiti
        L8_2(L9_2, L10_2, L11_2)
      end
      L7_2 = Config
      L7_2 = L7_2.Gangs
      L7_2 = L7_2.TerritoryCaptureTime
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end
HandleTerritoryAnimation = L3_1
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:OnGangUpdate"
function L5_1()
  local L0_2, L1_2, L2_2
  L0_2 = Citizen
  L0_2 = L0_2.Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = FW_GetPlayerData
  L0_2 = L0_2()
  L1_2 = exports
  L1_2 = L1_2.origen_ilegal
  L2_2 = L1_2
  L1_2 = L1_2.GetGangID
  L1_2 = L1_2(L2_2)
  L2_1 = L1_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:CheckTerritoryInCam"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = GetCamCoord
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = RotationToDirection
  L3_2 = GetCamRot
  L4_2 = A0_2
  L5_2 = 2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L2_2 = L2_2 * 5
  L2_2 = L1_2 + L2_2
  L3_2 = GetShapeTestResult
  L4_2 = StartShapeTestRay
  L5_2 = L1_2.x
  L6_2 = L1_2.y
  L7_2 = L1_2.z
  L8_2 = L2_2.x
  L9_2 = L2_2.y
  L10_2 = L2_2.z
  L11_2 = -1
  L12_2 = PlayerPedId
  L12_2 = L12_2()
  L13_2 = 0
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  if L4_2 and L5_2 then
    L8_2 = IsOverlappingSpray
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = Internal
      L9_2 = L9_2.ShowNotification
      L10_2 = Lang
      L11_2 = Config
      L11_2 = L11_2.Locales
      L10_2 = L10_2[L11_2]
      L10_2 = L10_2.notifications
      L10_2 = L10_2.territory_found
      L9_2(L10_2)
      L9_2 = FW_GetPlayerData
      L9_2 = L9_2()
      L10_2 = exports
      L10_2 = L10_2.origen_ilegal
      L11_2 = L10_2
      L10_2 = L10_2.GetGangID
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = exports
        L10_2 = L10_2.origen_ilegal
        L11_2 = L10_2
        L10_2 = L10_2.GetGangID
        L10_2 = L10_2(L11_2)
        L11_2 = L8_2.gang
        if L10_2 ~= L11_2 then
          L10_2 = TriggerServerEvent
          L11_2 = "origen_ilegal:server:DiscoverTerritory"
          L12_2 = L8_2.gang
          L13_2 = L8_2.coords
          L13_2 = L13_2.xyz
          L10_2(L11_2, L12_2, L13_2)
          L10_2 = TriggerServerEvent
          L11_2 = "origen_ilegal:server:NotifyGang"
          L12_2 = L8_2.gang
          L13_2 = Lang
          L14_2 = Config
          L14_2 = L14_2.Locales
          L13_2 = L13_2[L14_2]
          L13_2 = L13_2.notifications
          L13_2 = L13_2.discovergraffiti
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
  end
end
L3_1(L4_1, L5_1)
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = Sprays
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.coords
    L7_2 = L7_2.xyz
    L7_2 = L7_2 - A0_2
    L7_2 = #L7_2
    L8_2 = 1.5
    if L7_2 < L8_2 then
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end
IsOverlappingSpray = L3_1
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 / 180
  L3_2 = A0_2.x
  L2_2 = L2_2 * L3_2
  L1_2.x = L2_2
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 / 180
  L3_2 = A0_2.y
  L2_2 = L2_2 * L3_2
  L1_2.y = L2_2
  L2_2 = math
  L2_2 = L2_2.pi
  L2_2 = L2_2 / 180
  L3_2 = A0_2.z
  L2_2 = L2_2 * L3_2
  L1_2.z = L2_2
  L2_2 = {}
  L3_2 = math
  L3_2 = L3_2.sin
  L4_2 = L1_2.z
  L3_2 = L3_2(L4_2)
  L3_2 = -L3_2
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = math
  L5_2 = L5_2.cos
  L6_2 = L1_2.x
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2 * L4_2
  L2_2.x = L3_2
  L3_2 = math
  L3_2 = L3_2.cos
  L4_2 = L1_2.z
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = math
  L5_2 = L5_2.cos
  L6_2 = L1_2.x
  L5_2, L6_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2 * L4_2
  L2_2.y = L3_2
  L3_2 = math
  L3_2 = L3_2.sin
  L4_2 = L1_2.x
  L3_2 = L3_2(L4_2)
  L2_2.z = L3_2
  L3_2 = vector3
  L4_2 = L2_2.x
  L5_2 = L2_2.y
  L6_2 = L2_2.z
  return L3_2(L4_2, L5_2, L6_2)
end
RotationToDirection = L3_1
