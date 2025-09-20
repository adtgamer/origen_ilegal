local L0_1, L1_1, L2_1
L0_1 = 0
L1_1 = {}
L2_1 = {}
duiCreateds = L2_1
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = heading
  if 90 == L2_2 then
    heading = 90.01
  end
  L2_2 = L0_1
  L2_2 = L2_2 + 1
  L0_1 = L2_2
  L2_2 = "texture_graffiti_"
  L3_2 = L0_1
  L2_2 = L2_2 .. L3_2
  L3_2 = "graffiti_"
  L4_2 = L0_1
  L3_2 = L3_2 .. L4_2
  L4_2 = CreateDui
  L5_2 = "nui://origen_ilegal/html/graffiti.html"
  L6_2 = 512
  L7_2 = 512
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = CreateRuntimeTxd
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = GetDuiHandle
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = CreateRuntimeTextureFromDuiHandle
  L8_2 = L5_2
  L9_2 = L3_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  while true do
    L7_2 = IsDuiAvailable
    L8_2 = L4_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      break
    end
    L7_2 = Citizen
    L7_2 = L7_2.Wait
    L8_2 = 500
    L7_2(L8_2)
  end
  L7_2 = duiCreateds
  L7_2[L4_2] = true
  L7_2 = SendDuiMessage
  L8_2 = L4_2
  L9_2 = json
  L9_2 = L9_2.encode
  L10_2 = {}
  L10_2.image = A1_2
  L9_2, L10_2 = L9_2(L10_2)
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = Citizen
  L7_2 = L7_2.CreateThread
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3
    L1_3 = L4_2
    L0_3 = L1_1
    L2_3 = A0_2
    L0_3[L1_3] = L2_3
    while true do
      L0_3 = duiCreateds
      L1_3 = L4_2
      L0_3 = L0_3[L1_3]
      if not L0_3 then
        break
      end
      L0_3 = L4_2
      if not L0_3 then
        break
      end
      L0_3 = IsDuiAvailable
      L1_3 = L4_2
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        break
      end
      L0_3 = Citizen
      L0_3 = L0_3.Wait
      L1_3 = 0
      L0_3(L1_3)
      L0_3 = DrawMarker
      L1_3 = 3
      L3_3 = L4_2
      L2_3 = L1_1
      L2_3 = L2_3[L3_3]
      L2_3 = L2_3.x
      L4_3 = L4_2
      L3_3 = L1_1
      L3_3 = L3_3[L4_3]
      L3_3 = L3_3.y
      L5_3 = L4_2
      L4_3 = L1_1
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.z
      L5_3 = 0.0
      L6_3 = 0.0
      L7_3 = 0.0
      L9_3 = L4_2
      L8_3 = L1_1
      L8_3 = L8_3[L9_3]
      L8_3 = L8_3.w
      L9_3 = 0.0
      L8_3 = L9_3 - L8_3
      L9_3 = 90.0
      L10_3 = 0.0
      L11_3 = 1.0
      L12_3 = 1.0
      L13_3 = 1.0
      L14_3 = 255
      L15_3 = 255
      L16_3 = 255
      L17_3 = 255
      L18_3 = false
      L19_3 = false
      L20_3 = 2
      L21_3 = false
      L22_3 = L2_2
      L23_3 = L3_2
      L24_3 = false
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3, L24_3)
    end
    L1_3 = L4_2
    L0_3 = L1_1
    L0_3[L1_3] = nil
  end
  L7_2(L8_2)
  return L4_2
end
DrawSpray = L2_1
function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = L1_1
  L2_2[A0_2] = A1_2
end
UpdateSprayCoords = L2_1
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = "scr_recartheft"
  L2_2 = "scr_wheel_burnout"
  L3_2 = PlayerPedId
  L3_2 = L3_2()
  L4_2 = GetEntityForwardVector
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetEntityCoords
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2 * 0.5
  L5_2 = L5_2 + L6_2
  L6_2 = vector3
  L7_2 = 0.0
  L8_2 = 0.0
  L9_2 = -0.5
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L5_2 = L5_2 + L6_2
  L6_2 = RequestNamedPtfxAsset
  L7_2 = L1_2
  L6_2(L7_2)
  while true do
    L6_2 = HasNamedPtfxAssetLoaded
    L7_2 = L1_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      break
    end
    L6_2 = Citizen
    L6_2 = L6_2.Wait
    L7_2 = 0
    L6_2(L7_2)
  end
  L6_2 = {}
  L7_2 = GetEntityHeading
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L8_2 = UseParticleFxAssetNextCall
  L9_2 = L1_2
  L8_2(L9_2)
  L8_2 = SetParticleFxNonLoopedColour
  L9_2 = A0_2[1]
  L9_2 = L9_2 / 255
  L10_2 = A0_2[2]
  L10_2 = L10_2 / 255
  L11_2 = A0_2[3]
  L11_2 = L11_2 / 255
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = SetParticleFxNonLoopedAlpha
  L9_2 = 1.0
  L8_2(L9_2)
  L8_2 = StartNetworkedParticleFxNonLoopedAtCoord
  L9_2 = L2_2
  L10_2 = L5_2.x
  L11_2 = L5_2.y
  L12_2 = L5_2.z
  L12_2 = L12_2 + 2.0
  L13_2 = 0.0
  L14_2 = 0.0
  L15_2 = L7_2
  L16_2 = 0.7
  L17_2 = 0.0
  L18_2 = 0.0
  L19_2 = 0.0
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L9_2 = RemoveNamedPtfxAsset
  L10_2 = L1_2
  L9_2(L10_2)
end
SprayEffects = L2_1
