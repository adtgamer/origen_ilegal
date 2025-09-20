local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = nil
L1_1 = nil
L2_1 = nil
L3_1 = nil
L4_1 = nil
L5_1 = {}
L6_1 = 1913209870
L5_1[L6_1] = true
L6_1 = -1595148316
L5_1[L6_1] = true
L6_1 = 510490462
L5_1[L6_1] = true
L6_1 = 909950165
L5_1[L6_1] = true
L6_1 = -1907520769
L5_1[L6_1] = true
L6_1 = -1136057692
L5_1[L6_1] = true
L6_1 = 509508168
L5_1[L6_1] = true
L6_1 = 1288448767
L5_1[L6_1] = true
L6_1 = -786060715
L5_1[L6_1] = true
L6_1 = -1931024423
L5_1[L6_1] = true
L6_1 = -1937569590
L5_1[L6_1] = true
L6_1 = -878560889
L5_1[L6_1] = true
L6_1 = 1619704960
L5_1[L6_1] = true
L6_1 = 1550304810
L5_1[L6_1] = true
L6_1 = 951832588
L5_1[L6_1] = true
L6_1 = 2128369009
L5_1[L6_1] = true
L6_1 = -356706482
L5_1[L6_1] = true
L6_1 = 1925605558
L5_1[L6_1] = true
L6_1 = -1885547121
L5_1[L6_1] = true
L6_1 = -1942898710
L5_1[L6_1] = true
L6_1 = 312396330
L5_1[L6_1] = true
L6_1 = 1635937914
L5_1[L6_1] = true
L6_1 = -273490167
L5_1[L6_1] = true
L6_1 = 1109728704
L5_1[L6_1] = true
L6_1 = 223086562
L5_1[L6_1] = true
L6_1 = 1584636462
L5_1[L6_1] = true
L6_1 = -461750719
L5_1[L6_1] = true
L6_1 = 1333033863
L5_1[L6_1] = true
L6_1 = -1286696947
L5_1[L6_1] = true
L6_1 = -1833527165
L5_1[L6_1] = true
L6_1 = 581794674
L5_1[L6_1] = true
L6_1 = -913351839
L5_1[L6_1] = true
L6_1 = -2041329971
L5_1[L6_1] = true
L6_1 = -309121453
L5_1[L6_1] = true
L6_1 = -1915425863
L5_1[L6_1] = true
L6_1 = 1429989756
L5_1[L6_1] = true
L6_1 = 673696729
L5_1[L6_1] = true
L6_1 = 244521486
L5_1[L6_1] = true
L6_1 = 435688960
L5_1[L6_1] = true
L6_1 = -634481305
L5_1[L6_1] = true
L6_1 = -1634184340
L5_1[L6_1] = true
function L6_1()
  local ped = PlayerPedId()
  local pedCoords = GetEntityCoords(ped)
  local camRot = GetGameplayCamRot()
  local camCoord = GetGameplayCamCoord()
  local camDir = RotationToDirection(camRot)
  local lastCoord = L0_1
  local lastDir = L1_1

  -- quick return if cache valid
  if lastCoord and lastDir and L2_1 and L3_1 and L4_1 then
    if camCoord == lastCoord and camDir == lastDir then
      return L2_1, L3_1, L3_1
    end
  end

  -- update cache with current view
  L0_1 = camCoord
  L1_1 = camDir
  local ok, subtitle, hitPos, hitNormal = FindRaycastedSprayCoordsNotCached(ped, pedCoords, camCoord, camDir)
  if ok then
    if LastSubtitleText then
      LastSubtitleText = nil
      ClearPrints()
    end
    L2_1 = hitPos
    L3_1 = hitNormal
    L4_1 = nil
    DrawSubtitleText("")
    return L2_1, L3_1, L3_1
  else
    L2_1 = nil
    L3_1 = nil
    L4_1 = subtitle
    DrawSubtitleText(subtitle)
    return nil
  end
end
FindRaycastedSprayCoords = L6_1
FindRaycastedSprayCoords = L6_1
function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
  L4_2 = TerritorySpray
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = false
    L6_2 = L4_2
    return L5_2, L6_2
  end
  L5_2 = CheckRay
  L6_2 = A0_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
  L9_2 = CheckRay
  L10_2 = A0_2
  L11_2 = vector3
  L12_2 = 0.0
  L13_2 = 0.0
  L14_2 = 0.2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L11_2 = A2_2 + L11_2
  L12_2 = A3_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
  L13_2 = CheckRay
  L14_2 = A0_2
  L15_2 = vector3
  L16_2 = 1.0
  L17_2 = 0.0
  L18_2 = 0.0
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  L15_2 = A2_2 + L15_2
  L16_2 = A3_2
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2)
  L17_2 = CheckRay
  L18_2 = A0_2
  L19_2 = vector3
  L20_2 = -1.0
  L21_2 = 0.0
  L22_2 = 0.0
  L19_2 = L19_2(L20_2, L21_2, L22_2)
  L19_2 = A2_2 + L19_2
  L20_2 = A3_2
  L17_2, L18_2, L19_2, L20_2 = L17_2(L18_2, L19_2, L20_2)
  L21_2 = CheckRay
  L22_2 = A0_2
  L23_2 = vector3
  L24_2 = 0.0
  L25_2 = 1.0
  L26_2 = 0.0
  L23_2 = L23_2(L24_2, L25_2, L26_2)
  L23_2 = A2_2 + L23_2
  L24_2 = A3_2
  L21_2, L22_2, L23_2, L24_2 = L21_2(L22_2, L23_2, L24_2)
  L25_2 = CheckRay
  L26_2 = A0_2
  L27_2 = vector3
  L28_2 = 0.0
  L29_2 = -1.0
  L30_2 = 0.0
  L27_2 = L27_2(L28_2, L29_2, L30_2)
  L27_2 = A2_2 + L27_2
  L28_2 = A3_2
  L25_2, L26_2, L27_2, L28_2 = L25_2(L26_2, L27_2, L28_2)
  L29_2 = L11_2.z
  L30_2 = 0.9
  L29_2 = L29_2 > L30_2
  if not L29_2 and L5_2 and L9_2 and L13_2 and L17_2 and L21_2 and L25_2 then
    L30_2 = L5_1
    L30_2 = L30_2[L8_2]
    if not L30_2 then
      L30_2 = A1_2 - L6_2
      L30_2 = #L30_2
      if L30_2 < 3.0 then
        L30_2 = IsNormalSame
        L31_2 = L7_2
        L32_2 = L11_2
        L30_2 = L30_2(L31_2, L32_2)
        if L30_2 then
          L30_2 = IsNormalSame
          L31_2 = L7_2
          L32_2 = L15_2
          L30_2 = L30_2(L31_2, L32_2)
          if L30_2 then
            L30_2 = IsNormalSame
            L31_2 = L7_2
            L32_2 = L19_2
            L30_2 = L30_2(L31_2, L32_2)
            if L30_2 then
              L30_2 = IsNormalSame
              L31_2 = L7_2
              L32_2 = L23_2
              L30_2 = L30_2(L31_2, L32_2)
              if L30_2 then
                L30_2 = IsNormalSame
                L31_2 = L7_2
                L32_2 = L27_2
                L30_2 = L30_2(L31_2, L32_2)
                if L30_2 then
                  L30_2 = IsOnPlane
                  L31_2 = L6_2
                  L32_2 = L10_2
                  L33_2 = L14_2
                  L34_2 = L18_2
                  L35_2 = L22_2
                  L36_2 = L26_2
                  L30_2 = L30_2(L31_2, L32_2, L33_2, L34_2, L35_2, L36_2)
                  if L30_2 then
                    L30_2 = true
                    L31_2 = ""
                    L32_2 = L6_2
                    L33_2 = L7_2
                    L34_2 = L7_2
                    return L30_2, L31_2, L32_2, L33_2, L34_2
                end
              end
            end
          end
        end
        else
          L30_2 = false
          L31_2 = Lang
          L32_2 = Config
          L32_2 = L32_2.Locales
          L31_2 = L31_2[L32_2]
          L31_2 = L31_2.notifications
          L31_2 = L31_2.notflatsurface
          return L30_2, L31_2
        end
      else
        L30_2 = false
        L31_2 = Lang
        L32_2 = Config
        L32_2 = L32_2.Locales
        L31_2 = L31_2[L32_2]
        L31_2 = L31_2.notifications
        L31_2 = L31_2.toofarflat
        return L30_2, L31_2
      end
    else
      L30_2 = false
      L31_2 = Lang
      L32_2 = Config
      L32_2 = L32_2.Locales
      L31_2 = L31_2[L32_2]
      L31_2 = L31_2.notifications
      L31_2 = L31_2.notflatsurfacevalid
      return L30_2, L31_2
    end
  else
    L30_2 = false
    L31_2 = Lang
    L32_2 = Config
    L32_2 = L32_2.Locales
    L31_2 = L31_2[L32_2]
    L31_2 = L31_2.notifications
    L31_2 = L31_2.notflatsurfaceview
    return L30_2, L31_2
  end
end
FindRaycastedSprayCoordsNotCached = L6_1
LastSubtitleText = nil
function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = LastSubtitleText
  if A0_2 ~= L1_2 then
    LastSubtitleText = A0_2
    L1_2 = SendNUIMessage
    L2_2 = {}
    L2_2.action = "subtitletext"
    L2_2.text = A0_2
    L1_2(L2_2)
  end
end
DrawSubtitleText = L6_1
function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L2_2 = vector3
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
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2 = L3_2 * L4_2
  L4_2 = math
  L4_2 = L4_2.cos
  L5_2 = L1_2.z
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = math
  L6_2 = L6_2.cos
  L7_2 = L1_2.x
  L6_2, L7_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2 * L5_2
  L5_2 = math
  L5_2 = L5_2.sin
  L6_2 = L1_2.x
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end
RotationToDirection = L6_1
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = StartShapeTestRay
  L3_2 = A0_2.x
  L4_2 = A0_2.y
  L5_2 = A0_2.z
  L6_2 = A1_2.x
  L7_2 = A1_2.y
  L8_2 = A1_2.z
  L9_2 = 1
  L10_2 = PlayerPedId
  L10_2 = L10_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = GetShapeTestResult
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L8_2 = 0 == L4_2
  return L8_2
end
CanSeeSpray = L6_1
function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = A2_2 * 1000.0
  L3_2 = A1_2 + L3_2
  L4_2 = StartShapeTestRay
  L5_2 = A1_2.x
  L6_2 = A1_2.y
  L7_2 = A1_2.z
  L8_2 = L3_2.x
  L9_2 = L3_2.y
  L10_2 = L3_2.z
  L11_2 = 1
  L12_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = GetShapeTestResultEx
  L6_2 = L4_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L11_2 = 0
  L12_2 = 0
  L13_2 = DEBUG_RAY
  if L13_2 then
    if 1 == L6_2 then
      L12_2 = 255
    else
      L11_2 = 255
    end
    L13_2 = DrawLine
    L14_2 = A1_2.x
    L15_2 = A1_2.y
    L16_2 = A1_2.z
    L17_2 = L3_2.x
    L18_2 = L3_2.y
    L19_2 = L3_2.z
    L20_2 = L11_2
    L21_2 = L12_2
    L22_2 = 0
    L23_2 = 255
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  end
  L13_2 = 1 == L6_2
  L14_2 = L7_2
  L15_2 = L8_2
  L16_2 = L9_2
  return L13_2, L14_2, L15_2, L16_2
end
CheckRay = L6_1
function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A3_2 then
    A3_2 = 0.0
  end
  L4_2 = math
  L4_2 = L4_2.cos
  L5_2 = math
  L5_2 = L5_2.rad
  L6_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L4_2 * A2_2
  L5_2 = math
  L5_2 = L5_2.sin
  L6_2 = math
  L6_2 = L6_2.rad
  L7_2 = A1_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2 * A2_2
  L6_2 = vector3
  L7_2 = A0_2.x
  L7_2 = L7_2 + L4_2
  L8_2 = A0_2.y
  L8_2 = L8_2 + L5_2
  L9_2 = A0_2.z
  L9_2 = L9_2 + A3_2
  return L6_2(L7_2, L8_2, L9_2)
end
MoveVector3 = L6_1
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A0_2.x
  L4_2 = A1_2.x
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = A0_2.y
  L5_2 = A1_2.y
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = A0_2.z
  L6_2 = A1_2.z
  L5_2 = L5_2 - L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = 0.01
  L5_2 = L2_2 < L5_2
  return L5_2
end
IsNormalSame = L6_1
L6_1 = CreateCam
L7_1 = "DEFAULT_SCRIPTED_CAMERA"
L8_1 = 0
L6_1 = L6_1(L7_1, L8_1)
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2 * 10
  L2_2 = A0_2 - L2_2
  L3_2 = SetCamCoord
  L4_2 = L6_1
  L5_2 = A0_2.x
  L6_2 = A0_2.y
  L7_2 = A0_2.z
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = PointCamAtCoord
  L4_2 = L6_1
  L5_2 = L2_2.x
  L6_2 = L2_2.y
  L7_2 = L2_2.z
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = SetCamActive
  L4_2 = L6_1
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = Citizen
  L3_2 = L3_2.Wait
  L4_2 = 0
  L3_2(L4_2)
  L3_2 = GetCamRot
  L4_2 = L6_1
  L5_2 = 2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = SetCamActive
  L5_2 = L6_1
  L6_2 = false
  L4_2(L5_2, L6_2)
  return L3_2
end
GetRotationThruCamera = L7_1
