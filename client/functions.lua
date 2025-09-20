local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = GetStreetNameAtCoord
  L2_2 = A0_2.x
  L3_2 = A0_2.y
  L4_2 = A0_2.z
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = GetStreetNameFromHashKey
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L1_2 = L3_2
  L3_2 = GetStreetNameFromHashKey
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  if "" == L2_2 then
    return L1_2
  else
    L3_2 = L1_2
    L4_2 = " & "
    L5_2 = L2_2
    L3_2 = L3_2 .. L4_2 .. L5_2
    return L3_2
  end
end
GetStreetName = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = ""
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = ""
    while L7_2 > 0 do
      L9_2 = math
      L9_2 = L9_2.fmod
      L10_2 = L7_2
      L11_2 = 16
      L9_2 = L9_2(L10_2, L11_2)
      L9_2 = L9_2 + 1
      L10_2 = math
      L10_2 = L10_2.floor
      L11_2 = L7_2 / 16
      L10_2 = L10_2(L11_2)
      L7_2 = L10_2
      L10_2 = string
      L10_2 = L10_2.sub
      L11_2 = "0123456789ABCDEF"
      L12_2 = L9_2
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L8_2
      L10_2 = L10_2 .. L11_2
      L8_2 = L10_2
    end
    L9_2 = string
    L9_2 = L9_2.len
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if 0 == L9_2 then
      L8_2 = "00"
    else
      L9_2 = string
      L9_2 = L9_2.len
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if 1 == L9_2 then
        L9_2 = "0"
        L10_2 = L8_2
        L9_2 = L9_2 .. L10_2
        L8_2 = L9_2
      end
    end
    L9_2 = L1_2
    L10_2 = L8_2
    L9_2 = L9_2 .. L10_2
    L1_2 = L9_2
  end
  return L1_2
end
rgbToHex = L0_1
L0_1 = RegisterNUICallback
L1_1 = "TriggerCallback"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = A0_2.name
  L4_2 = false
  L5_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "ExecuteCommand"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = ExecuteCommand
  L3_2 = A0_2.command
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "ExecuteEvent"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = TriggerEvent
  L3_2 = A0_2.event
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "CloseNuiFocus"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNuiFocus
  L3_2 = false
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if A1_2 then
    L2_2 = 0
    L3_2 = 11
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = SetPedComponentVariation
      L7_2 = A0_2
      L8_2 = L5_2
      L9_2 = 0
      L10_2 = 0
      L11_2 = 0
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
    L2_2 = 0
    L3_2 = 7
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = ClearPedProp
      L7_2 = A0_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
    L2_2 = A1_2.face_md_weight
    if L2_2 then
      L2_2 = A1_2.skin_md_weight
      if L2_2 then
        L2_2 = GetEntityModel
        L3_2 = A0_2
        L2_2 = L2_2(L3_2)
        L3_2 = GetHashKey
        L4_2 = "mp_f_freemode_01"
        L3_2 = L3_2(L4_2)
        if L2_2 ~= L3_2 then
          L2_2 = GetEntityModel
          L3_2 = A0_2
          L2_2 = L2_2(L3_2)
          L3_2 = GetHashKey
          L4_2 = "mp_m_freemode_01"
          L3_2 = L3_2(L4_2)
          if L2_2 ~= L3_2 then
            goto lbl_75
          end
        end
        L2_2 = A1_2.face_md_weight
        L2_2 = L2_2.item
        L2_2 = L2_2 / 100
        L2_2 = L2_2 + 0.0
        L3_2 = A1_2.skin_md_weight
        L3_2 = L3_2.item
        L3_2 = L3_2 / 100
        L3_2 = L3_2 + 0.0
        L4_2 = SetPedHeadBlendData
        L5_2 = A0_2
        L6_2 = A1_2.mom
        L6_2 = L6_2.item
        L7_2 = A1_2.dad
        L7_2 = L7_2.item
        L8_2 = 0
        L9_2 = A1_2.mom_skin
        L9_2 = L9_2.item
        L10_2 = A1_2.dad_skin
        L10_2 = L10_2.item
        L11_2 = 0
        L12_2 = L2_2
        L13_2 = L3_2
        L14_2 = 0.0
        L15_2 = false
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      end
    end
    ::lbl_75::
    L2_2 = A1_2.pants
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 4
      L5_2 = A1_2.pants
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 4
      L5_2 = A1_2.pants
      L5_2 = L5_2.item
      L6_2 = A1_2.pants
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.hair
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 2
      L5_2 = A1_2.hair
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedHairColor
      L3_2 = A0_2
      L4_2 = A1_2.hair
      L4_2 = L4_2.texture
      L5_2 = A1_2.hair
      L5_2 = L5_2.texture2
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = A1_2.eyebrows
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 2
      L5_2 = A1_2.eyebrows
      L5_2 = L5_2.item
      L6_2 = A1_2.eyebrows
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 2
      L5_2 = 1
      L6_2 = A1_2.eyebrows
      L6_2 = L6_2.texture
      L7_2 = A1_2.eyebrows
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.beard
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 1
      L5_2 = A1_2.beard
      L5_2 = L5_2.item
      L6_2 = A1_2.beard
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 1
      L5_2 = 1
      L6_2 = A1_2.beard
      L6_2 = L6_2.texture
      L7_2 = A1_2.beard
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.blush
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 5
      L5_2 = A1_2.blush
      L5_2 = L5_2.item
      L6_2 = A1_2.blush
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 5
      L5_2 = 1
      L6_2 = A1_2.blush
      L6_2 = L6_2.texture
      L7_2 = A1_2.blush
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.lipstick
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 8
      L5_2 = A1_2.lipstick
      L5_2 = L5_2.item
      L6_2 = A1_2.lipstick
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 8
      L5_2 = 1
      L6_2 = A1_2.lipstick
      L6_2 = L6_2.texture
      L7_2 = A1_2.lipstick
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.makeup
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 4
      L5_2 = A1_2.makeup
      L5_2 = L5_2.item
      L6_2 = A1_2.makeup
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 4
      L5_2 = 1
      L6_2 = A1_2.makeup
      L6_2 = L6_2.texture
      L7_2 = A1_2.makeup
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.ageing
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 3
      L5_2 = A1_2.ageing
      L5_2 = L5_2.item
      L6_2 = A1_2.ageing
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 3
      L5_2 = 1
      L6_2 = A1_2.ageing
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.arms
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 3
      L5_2 = A1_2.arms
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 3
      L5_2 = A1_2.arms
      L5_2 = L5_2.item
      L6_2 = A1_2.arms
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2["t-shirt"]
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 8
      L5_2 = A1_2["t-shirt"]
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 8
      L5_2 = A1_2["t-shirt"]
      L5_2 = L5_2.item
      L6_2 = A1_2["t-shirt"]
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.vest
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 9
      L5_2 = A1_2.vest
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 9
      L5_2 = A1_2.vest
      L5_2 = L5_2.item
      L6_2 = A1_2.vest
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.torso2
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 11
      L5_2 = A1_2.torso2
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 11
      L5_2 = A1_2.torso2
      L5_2 = L5_2.item
      L6_2 = A1_2.torso2
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.shoes
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 6
      L5_2 = A1_2.shoes
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 6
      L5_2 = A1_2.shoes
      L5_2 = L5_2.item
      L6_2 = A1_2.shoes
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.mask
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 1
      L5_2 = A1_2.mask
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 1
      L5_2 = A1_2.mask
      L5_2 = L5_2.item
      L6_2 = A1_2.mask
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.decals
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 10
      L5_2 = A1_2.decals
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 10
      L5_2 = A1_2.decals
      L5_2 = L5_2.item
      L6_2 = A1_2.decals
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.accessory
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 7
      L5_2 = A1_2.accessory
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 7
      L5_2 = A1_2.accessory
      L5_2 = L5_2.item
      L6_2 = A1_2.accessory
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.bag
    if L2_2 then
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 5
      L5_2 = A1_2.bag
      L5_2 = L5_2.item
      L6_2 = 0
      L7_2 = 2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      L2_2 = SetPedComponentVariation
      L3_2 = A0_2
      L4_2 = 5
      L5_2 = A1_2.bag
      L5_2 = L5_2.item
      L6_2 = A1_2.bag
      L6_2 = L6_2.texture
      L7_2 = 0
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.hat
    if L2_2 then
      L2_2 = A1_2.hat
      L2_2 = L2_2.item
      if -1 ~= L2_2 then
        L2_2 = A1_2.hat
        L2_2 = L2_2.item
        if 0 ~= L2_2 then
          L2_2 = SetPedPropIndex
          L3_2 = A0_2
          L4_2 = 0
          L5_2 = A1_2.hat
          L5_2 = L5_2.item
          L6_2 = A1_2.hat
          L6_2 = L6_2.texture
          L7_2 = true
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      end
      else
        L2_2 = ClearPedProp
        L3_2 = A0_2
        L4_2 = 0
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A1_2.glass
    if L2_2 then
      L2_2 = A1_2.glass
      L2_2 = L2_2.item
      if -1 ~= L2_2 then
        L2_2 = A1_2.glass
        L2_2 = L2_2.item
        if 0 ~= L2_2 then
          L2_2 = SetPedPropIndex
          L3_2 = A0_2
          L4_2 = 1
          L5_2 = A1_2.glass
          L5_2 = L5_2.item
          L6_2 = A1_2.glass
          L6_2 = L6_2.texture
          L7_2 = true
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      end
      else
        L2_2 = ClearPedProp
        L3_2 = A0_2
        L4_2 = 1
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A1_2.ear
    if L2_2 then
      L2_2 = A1_2.ear
      L2_2 = L2_2.item
      if -1 ~= L2_2 then
        L2_2 = A1_2.ear
        L2_2 = L2_2.item
        if 0 ~= L2_2 then
          L2_2 = SetPedPropIndex
          L3_2 = A0_2
          L4_2 = 2
          L5_2 = A1_2.ear
          L5_2 = L5_2.item
          L6_2 = A1_2.ear
          L6_2 = L6_2.texture
          L7_2 = true
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      end
      else
        L2_2 = ClearPedProp
        L3_2 = A0_2
        L4_2 = 2
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A1_2.watch
    if L2_2 then
      L2_2 = A1_2.watch
      L2_2 = L2_2.item
      if -1 ~= L2_2 then
        L2_2 = A1_2.watch
        L2_2 = L2_2.item
        if 0 ~= L2_2 then
          L2_2 = SetPedPropIndex
          L3_2 = A0_2
          L4_2 = 6
          L5_2 = A1_2.watch
          L5_2 = L5_2.item
          L6_2 = A1_2.watch
          L6_2 = L6_2.texture
          L7_2 = true
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      end
      else
        L2_2 = ClearPedProp
        L3_2 = A0_2
        L4_2 = 6
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A1_2.bracelet
    if L2_2 then
      L2_2 = A1_2.bracelet
      L2_2 = L2_2.item
      if -1 ~= L2_2 then
        L2_2 = A1_2.bracelet
        L2_2 = L2_2.item
        if 0 ~= L2_2 then
          L2_2 = SetPedPropIndex
          L3_2 = A0_2
          L4_2 = 7
          L5_2 = A1_2.bracelet
          L5_2 = L5_2.item
          L6_2 = A1_2.bracelet
          L6_2 = L6_2.texture
          L7_2 = true
          L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      end
      else
        L2_2 = ClearPedProp
        L3_2 = A0_2
        L4_2 = 7
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A1_2.eye_color
    if L2_2 then
      L2_2 = A1_2.eye_color
      L2_2 = L2_2.item
      if -1 ~= L2_2 then
        L2_2 = A1_2.eye_color
        L2_2 = L2_2.item
        if 0 ~= L2_2 then
          L2_2 = SetPedEyeColor
          L3_2 = A0_2
          L4_2 = A1_2.eye_color
          L4_2 = L4_2.item
          L2_2(L3_2, L4_2)
        else
        end
      end
    end
    L2_2 = A1_2.moles
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 9
      L5_2 = A1_2.moles
      L5_2 = L5_2.item
      L6_2 = A1_2.moles
      L6_2 = L6_2.texture
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
    L2_2 = A1_2.chest_hair
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 10
      L5_2 = A1_2.chest_hair
      L5_2 = L5_2.item
      L6_2 = A1_2.chest_hair
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 10
      L5_2 = 1
      L6_2 = A1_2.chest_hair
      L6_2 = L6_2.item
      L7_2 = A1_2.chest_hair
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.body_blemishes
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 11
      L5_2 = A1_2.body_blemishes
      L5_2 = L5_2.item
      L6_2 = A1_2.body_blemishes
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 11
      L5_2 = 1
      L6_2 = A1_2.body_blemishes
      L6_2 = L6_2.item
      L7_2 = A1_2.body_blemishes
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.sundamage
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 7
      L5_2 = A1_2.sundamage
      L5_2 = L5_2.item
      L6_2 = A1_2.sundamage
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 7
      L5_2 = 1
      L6_2 = A1_2.sundamage
      L6_2 = L6_2.item
      L7_2 = A1_2.sundamage
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = A1_2.complexion
    if L2_2 then
      L2_2 = SetPedHeadOverlay
      L3_2 = A0_2
      L4_2 = 6
      L5_2 = A1_2.complexion
      L5_2 = L5_2.item
      L6_2 = A1_2.complexion
      L6_2 = L6_2.opacity
      L6_2 = L6_2 / 100
      L6_2 = L6_2 + 0.0
      L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = SetPedHeadOverlayColor
      L3_2 = A0_2
      L4_2 = 6
      L5_2 = 1
      L6_2 = A1_2.complexion
      L6_2 = L6_2.item
      L7_2 = A1_2.complexion
      L7_2 = L7_2.texture2
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    L2_2 = GetEntityModel
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = GetHashKey
    L4_2 = "mp_f_freemode_01"
    L3_2 = L3_2(L4_2)
    if L2_2 ~= L3_2 then
      L2_2 = GetEntityModel
      L3_2 = A0_2
      L2_2 = L2_2(L3_2)
      L3_2 = GetHashKey
      L4_2 = "mp_m_freemode_01"
      L3_2 = L3_2(L4_2)
      if L2_2 ~= L3_2 then
        goto lbl_925
      end
    end
    L2_2 = A1_2.nose_0
    if L2_2 then
      L2_2 = A1_2.nose_1
      if L2_2 then
        L2_2 = A1_2.nose_2
        if L2_2 then
          L2_2 = A1_2.nose_3
          if L2_2 then
            L2_2 = A1_2.nose_4
            if L2_2 then
              L2_2 = A1_2.nose_5
              if L2_2 then
                L2_2 = SetPedFaceFeature
                L3_2 = A0_2
                L4_2 = 0
                L5_2 = A1_2.nose_0
                L5_2 = L5_2.item
                L5_2 = L5_2 / 10
                L2_2(L3_2, L4_2, L5_2)
                L2_2 = SetPedFaceFeature
                L3_2 = A0_2
                L4_2 = 1
                L5_2 = A1_2.nose_1
                L5_2 = L5_2.item
                L5_2 = L5_2 / 10
                L2_2(L3_2, L4_2, L5_2)
                L2_2 = SetPedFaceFeature
                L3_2 = A0_2
                L4_2 = 2
                L5_2 = A1_2.nose_2
                L5_2 = L5_2.item
                L5_2 = L5_2 / 10
                L2_2(L3_2, L4_2, L5_2)
                L2_2 = SetPedFaceFeature
                L3_2 = A0_2
                L4_2 = 3
                L5_2 = A1_2.nose_3
                L5_2 = L5_2.item
                L5_2 = L5_2 / 10
                L2_2(L3_2, L4_2, L5_2)
                L2_2 = SetPedFaceFeature
                L3_2 = A0_2
                L4_2 = 4
                L5_2 = A1_2.nose_4
                L5_2 = L5_2.item
                L5_2 = L5_2 / 10
                L2_2(L3_2, L4_2, L5_2)
                L2_2 = SetPedFaceFeature
                L3_2 = A0_2
                L4_2 = 5
                L5_2 = A1_2.nose_5
                L5_2 = L5_2.item
                L5_2 = L5_2 / 10
                L2_2(L3_2, L4_2, L5_2)
              end
            end
          end
        end
      end
    end
    L2_2 = A1_2.eyebrown_high
    if L2_2 then
      L2_2 = A1_2.eyebrown_forward
      if L2_2 then
        L2_2 = SetPedFaceFeature
        L3_2 = A0_2
        L4_2 = 6
        L5_2 = A1_2.eyebrown_high
        L5_2 = L5_2.item
        L5_2 = L5_2 / 10
        L2_2(L3_2, L4_2, L5_2)
        L2_2 = SetPedFaceFeature
        L3_2 = A0_2
        L4_2 = 7
        L5_2 = A1_2.eyebrown_forward
        L5_2 = L5_2.item
        L5_2 = L5_2 / 10
        L2_2(L3_2, L4_2, L5_2)
      end
    end
    L2_2 = A1_2.cheek_1
    if L2_2 then
      L2_2 = A1_2.cheek_2
      if L2_2 then
        L2_2 = A1_2.cheek_3
        if L2_2 then
          L2_2 = SetPedFaceFeature
          L3_2 = A0_2
          L4_2 = 8
          L5_2 = A1_2.cheek_1
          L5_2 = L5_2.item
          L5_2 = L5_2 / 10
          L2_2(L3_2, L4_2, L5_2)
          L2_2 = SetPedFaceFeature
          L3_2 = A0_2
          L4_2 = 9
          L5_2 = A1_2.cheek_2
          L5_2 = L5_2.item
          L5_2 = L5_2 / 10
          L2_2(L3_2, L4_2, L5_2)
          L2_2 = SetPedFaceFeature
          L3_2 = A0_2
          L4_2 = 10
          L5_2 = A1_2.cheek_3
          L5_2 = L5_2.item
          L5_2 = L5_2 / 10
          L2_2(L3_2, L4_2, L5_2)
        end
      end
    end
    L2_2 = A1_2.eye_opening
    if L2_2 then
      L2_2 = SetPedFaceFeature
      L3_2 = A0_2
      L4_2 = 11
      L5_2 = A1_2.eye_opening
      L5_2 = L5_2.item
      L5_2 = L5_2 / 10
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = A1_2.lips_thickness
    if L2_2 then
      L2_2 = SetPedFaceFeature
      L3_2 = A0_2
      L4_2 = 12
      L5_2 = A1_2.lips_thickness
      L5_2 = L5_2.item
      L5_2 = L5_2 / 10
      L2_2(L3_2, L4_2, L5_2)
    end
    L2_2 = A1_2.jaw_bone_width
    if L2_2 then
      L2_2 = A1_2.jaw_bone_back_lenght
      if L2_2 then
        L2_2 = SetPedFaceFeature
        L3_2 = A0_2
        L4_2 = 13
        L5_2 = A1_2.jaw_bone_width
        L5_2 = L5_2.item
        L5_2 = L5_2 / 10
        L2_2(L3_2, L4_2, L5_2)
        L2_2 = SetPedFaceFeature
        L3_2 = A0_2
        L4_2 = 14
        L5_2 = A1_2.jaw_bone_back_lenght
        L5_2 = L5_2.item
        L5_2 = L5_2 / 10
        L2_2(L3_2, L4_2, L5_2)
      end
    end
    L2_2 = A1_2.chimp_bone_lowering
    if L2_2 then
      L2_2 = A1_2.chimp_bone_lenght
      if L2_2 then
        L2_2 = A1_2.chimp_bone_width
        if L2_2 then
          L2_2 = A1_2.chimp_hole
          if L2_2 then
            L2_2 = SetPedFaceFeature
            L3_2 = A0_2
            L4_2 = 15
            L5_2 = A1_2.chimp_bone_lowering
            L5_2 = L5_2.item
            L5_2 = L5_2 / 10
            L2_2(L3_2, L4_2, L5_2)
            L2_2 = SetPedFaceFeature
            L3_2 = A0_2
            L4_2 = 16
            L5_2 = A1_2.chimp_bone_lenght
            L5_2 = L5_2.item
            L5_2 = L5_2 / 10
            L2_2(L3_2, L4_2, L5_2)
            L2_2 = SetPedFaceFeature
            L3_2 = A0_2
            L4_2 = 17
            L5_2 = A1_2.chimp_bone_width
            L5_2 = L5_2.item
            L5_2 = L5_2 / 10
            L2_2(L3_2, L4_2, L5_2)
            L2_2 = SetPedFaceFeature
            L3_2 = A0_2
            L4_2 = 18
            L5_2 = A1_2.chimp_hole
            L5_2 = L5_2.item
            L5_2 = L5_2 / 10
            L2_2(L3_2, L4_2, L5_2)
          end
        end
      end
    end
    L2_2 = A1_2.neck_thikness
    if L2_2 then
      L2_2 = SetPedFaceFeature
      L3_2 = A0_2
      L4_2 = 19
      L5_2 = A1_2.neck_thikness
      L5_2 = L5_2.item
      L5_2 = L5_2 / 10
      L2_2(L3_2, L4_2, L5_2)
    end
  end
  ::lbl_925::
end
SetNPCSkin = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Config
  L2_2 = L2_2.Gangs
  L2_2 = L2_2.Activity
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L3_2 = L2_2.minlevel
    if L3_2 then
      L3_2 = FW_GetPlayerData
      L3_2 = L3_2()
      L4_2 = exports
      L4_2 = L4_2.origen_ilegal
      L5_2 = L4_2
      L4_2 = L4_2.GetGangID
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = lib
        L4_2 = L4_2.callback
        L4_2 = L4_2.await
        L5_2 = "origen_ilegal:server:GetGang"
        L6_2 = false
        L7_2 = {}
        L7_2.admin = true
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        if L4_2 then
          L5_2 = L2_2.minlevel
          L5_2 = L5_2.type
          if "gang" == L5_2 then
            L5_2 = L4_2.level
            L6_2 = L2_2.minlevel
            L6_2 = L6_2.level
            if L5_2 >= L6_2 then
              L5_2 = false
              return L5_2
            else
              L5_2 = true
              return L5_2
            end
          else
            L5_2 = L2_2.minlevel
            L5_2 = L5_2.level
            if 0 ~= L5_2 then
              L5_2 = L4_2.skills
              L6_2 = L2_2.minlevel
              L6_2 = L6_2.type
              L5_2 = L5_2[L6_2]
              if not L5_2 then
                goto lbl_66
              end
              L5_2 = L4_2.skills
              L6_2 = L2_2.minlevel
              L6_2 = L6_2.type
              L5_2 = L5_2[L6_2]
              L5_2 = L5_2.level
              L6_2 = L2_2.minlevel
              L6_2 = L6_2.level
              if not (L5_2 >= L6_2) then
                goto lbl_66
              end
            end
            L5_2 = false
            do return L5_2 end
            goto lbl_76
            ::lbl_66::
            L5_2 = true
            return L5_2
          end
        else
          L5_2 = false
          return L5_2
        end
      elseif A1_2 then
        L4_2 = false
        return L4_2
      end
    end
  end
  ::lbl_76::
  L3_2 = true
  return L3_2
end
IsActivityBlocked = L0_1
L0_1 = exports
L1_1 = "IsActivityBlocked"
L2_1 = IsActivityBlocked
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:ShowNotification"
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = Internal
  L1_2 = L1_2.ShowNotification
  L2_2 = A0_2
  L1_2(L2_2)
end
L0_1(L1_1, L2_1)
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = RayCastGamePlayCamera
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = 1000.0
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end
GetScreenCoords = L0_1
function L0_1(A0_2)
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
  return L2_2
end
RotationToDirection = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = GetGameplayCamRot
  L1_2 = L1_2()
  L2_2 = GetGameplayCamCoord
  L2_2 = L2_2()
  L3_2 = RotationToDirection
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = L2_2.x
  L6_2 = L3_2.x
  L6_2 = L6_2 * A0_2
  L5_2 = L5_2 + L6_2
  L4_2.x = L5_2
  L5_2 = L2_2.y
  L6_2 = L3_2.y
  L6_2 = L6_2 * A0_2
  L5_2 = L5_2 + L6_2
  L4_2.y = L5_2
  L5_2 = L2_2.z
  L6_2 = L3_2.z
  L6_2 = L6_2 * A0_2
  L5_2 = L5_2 + L6_2
  L4_2.z = L5_2
  L5_2 = GetShapeTestResult
  L6_2 = StartShapeTestRay
  L7_2 = L2_2.x
  L8_2 = L2_2.y
  L9_2 = L2_2.z
  L10_2 = L4_2.x
  L11_2 = L4_2.y
  L12_2 = L4_2.z
  L13_2 = -1
  L14_2 = PlayerPedId
  L14_2 = L14_2()
  L15_2 = 0
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L6_2
  L11_2 = L7_2
  L12_2 = L9_2
  return L10_2, L11_2, L12_2
end
RayCastGamePlayCamera = L0_1
L0_1 = {}
L1_1 = {}
L2_1 = {}
L3_1 = "Tyler"
L4_1 = "Jim"
L5_1 = "Derek"
L6_1 = "Jhon"
L7_1 = "Maverick"
L8_1 = "Yuuto"
L9_1 = "Eiden"
L10_1 = "Aiden"
L11_1 = "Nathan"
L12_1 = "Jay"
L13_1 = "Ray"
L14_1 = "Nael"
L15_1 = "Rick"
L16_1 = "Jason"
L17_1 = "Frank"
L18_1 = "John"
L19_1 = "Michael"
L20_1 = "Robert"
L21_1 = "David"
L22_1 = "James"
L23_1 = "William"
L24_1 = "Richard"
L25_1 = "Charles"
L26_1 = "Joseph"
L27_1 = "Thomas"
L28_1 = "Christopher"
L29_1 = "Daniel"
L30_1 = "Paul"
L31_1 = "Mark"
L32_1 = "Donald"
L33_1 = "George"
L34_1 = "Kenneth"
L35_1 = "Steven"
L36_1 = "Edward"
L37_1 = "Brian"
L38_1 = "Ronald"
L39_1 = "Anthony"
L40_1 = "Kevin"
L41_1 = "Jason"
L42_1 = "Matthew"
L43_1 = "Gary"
L44_1 = "Timothy"
L45_1 = "Jose"
L46_1 = "Larry"
L47_1 = "Jeffrey"
L48_1 = "Mike"
L2_1[1] = L3_1
L2_1[2] = L4_1
L2_1[3] = L5_1
L2_1[4] = L6_1
L2_1[5] = L7_1
L2_1[6] = L8_1
L2_1[7] = L9_1
L2_1[8] = L10_1
L2_1[9] = L11_1
L2_1[10] = L12_1
L2_1[11] = L13_1
L2_1[12] = L14_1
L2_1[13] = L15_1
L2_1[14] = L16_1
L2_1[15] = L17_1
L2_1[16] = L18_1
L2_1[17] = L19_1
L2_1[18] = L20_1
L2_1[19] = L21_1
L2_1[20] = L22_1
L2_1[21] = L23_1
L2_1[22] = L24_1
L2_1[23] = L25_1
L2_1[24] = L26_1
L2_1[25] = L27_1
L2_1[26] = L28_1
L2_1[27] = L29_1
L2_1[28] = L30_1
L2_1[29] = L31_1
L2_1[30] = L32_1
L2_1[31] = L33_1
L2_1[32] = L34_1
L2_1[33] = L35_1
L2_1[34] = L36_1
L2_1[35] = L37_1
L2_1[36] = L38_1
L2_1[37] = L39_1
L2_1[38] = L40_1
L2_1[39] = L41_1
L2_1[40] = L42_1
L2_1[41] = L43_1
L2_1[42] = L44_1
L2_1[43] = L45_1
L2_1[44] = L46_1
L2_1[45] = L47_1
L2_1[46] = L48_1
L1_1.male = L2_1
L2_1 = {}
L3_1 = "Dannyel"
L4_1 = "Mirella"
L5_1 = "Zowy"
L6_1 = "Carolina"
L7_1 = "Chiara"
L8_1 = "Lauren"
L9_1 = "Veronica"
L10_1 = "Evelyn"
L11_1 = "Ray"
L12_1 = "Angela"
L13_1 = "Danitza"
L14_1 = "Noa"
L15_1 = "Naomi"
L16_1 = "Sarah"
L17_1 = "Sophie"
L18_1 = "Kiara"
L19_1 = "Akuma"
L20_1 = "Arch"
L21_1 = "Sandra"
L22_1 = "Alma"
L23_1 = "Kira"
L24_1 = "Daniel"
L2_1[1] = L3_1
L2_1[2] = L4_1
L2_1[3] = L5_1
L2_1[4] = L6_1
L2_1[5] = L7_1
L2_1[6] = L8_1
L2_1[7] = L9_1
L2_1[8] = L10_1
L2_1[9] = L11_1
L2_1[10] = L12_1
L2_1[11] = L13_1
L2_1[12] = L14_1
L2_1[13] = L15_1
L2_1[14] = L16_1
L2_1[15] = L17_1
L2_1[16] = L18_1
L2_1[17] = L19_1
L2_1[18] = L20_1
L2_1[19] = L21_1
L2_1[20] = L22_1
L2_1[21] = L23_1
L2_1[22] = L24_1
L1_1.female = L2_1
L2_1 = {}
L3_1 = "Kawasaki"
L4_1 = "Leon"
L5_1 = "Locket"
L6_1 = "Williams"
L7_1 = "Scott"
L8_1 = "White"
L9_1 = "Rodriguez"
L10_1 = "Park"
L11_1 = "Charlin"
L12_1 = "Brooks"
L13_1 = "Hunter"
L14_1 = "Smith"
L15_1 = "Carter"
L16_1 = "Walker"
L17_1 = "Wallace"
L18_1 = "Stark"
L19_1 = "Berry"
L20_1 = "Troya"
L21_1 = "Street"
L22_1 = "Thompson"
L23_1 = "Salvatore"
L24_1 = "Miller"
L25_1 = "Clark"
L26_1 = "Jones"
L27_1 = "Black"
L28_1 = "Blue"
L29_1 = "Red"
L30_1 = "O Connor"
L31_1 = "O Neil"
L32_1 = "Oreo"
L33_1 = "Parker"
L34_1 = "Rivera"
L35_1 = "Martin"
L36_1 = "Diaz"
L37_1 = "Grimes"
L38_1 = "Walter"
L39_1 = "Smith"
L40_1 = "Johnson"
L41_1 = "Williams"
L42_1 = "Brown"
L43_1 = "Jones"
L44_1 = "Garc\195\173a"
L45_1 = "Miller"
L46_1 = "Davis"
L47_1 = "Rodr\195\173guez"
L48_1 = "Mart\195\173nez"
L49_1 = "Hern\195\161ndez"
L50_1 = "L\195\179pez"
L51_1 = "Gonz\195\161lez"
L52_1 = "P\195\169rez"
L2_1[1] = L3_1
L2_1[2] = L4_1
L2_1[3] = L5_1
L2_1[4] = L6_1
L2_1[5] = L7_1
L2_1[6] = L8_1
L2_1[7] = L9_1
L2_1[8] = L10_1
L2_1[9] = L11_1
L2_1[10] = L12_1
L2_1[11] = L13_1
L2_1[12] = L14_1
L2_1[13] = L15_1
L2_1[14] = L16_1
L2_1[15] = L17_1
L2_1[16] = L18_1
L2_1[17] = L19_1
L2_1[18] = L20_1
L2_1[19] = L21_1
L2_1[20] = L22_1
L2_1[21] = L23_1
L2_1[22] = L24_1
L2_1[23] = L25_1
L2_1[24] = L26_1
L2_1[25] = L27_1
L2_1[26] = L28_1
L2_1[27] = L29_1
L2_1[28] = L30_1
L2_1[29] = L31_1
L2_1[30] = L32_1
L2_1[31] = L33_1
L2_1[32] = L34_1
L2_1[33] = L35_1
L2_1[34] = L36_1
L2_1[35] = L37_1
L2_1[36] = L38_1
L2_1[37] = L39_1
L2_1[38] = L40_1
L2_1[39] = L41_1
L2_1[40] = L42_1
L2_1[41] = L43_1
L2_1[42] = L44_1
L2_1[43] = L45_1
L2_1[44] = L46_1
L2_1[45] = L47_1
L2_1[46] = L48_1
L2_1[47] = L49_1
L2_1[48] = L50_1
L2_1[49] = L51_1
L2_1[50] = L52_1
L3_1 = "Taylor"
L4_1 = "Anderson"
L5_1 = "Wilson"
L6_1 = "Jackson"
L7_1 = "Moore"
L8_1 = "Martin"
L9_1 = "Lee"
L10_1 = "P\195\169rez"
L11_1 = "Harris"
L12_1 = "Clark"
L13_1 = "Lewis"
L14_1 = "Robinson"
L15_1 = "Walker"
L16_1 = "Hall"
L17_1 = "Allen"
L18_1 = "King"
L19_1 = "Nabosky"
L2_1[51] = L3_1
L2_1[52] = L4_1
L2_1[53] = L5_1
L2_1[54] = L6_1
L2_1[55] = L7_1
L2_1[56] = L8_1
L2_1[57] = L9_1
L2_1[58] = L10_1
L2_1[59] = L11_1
L2_1[60] = L12_1
L2_1[61] = L13_1
L2_1[62] = L14_1
L2_1[63] = L15_1
L2_1[64] = L16_1
L2_1[65] = L17_1
L2_1[66] = L18_1
L2_1[67] = L19_1
L0_1[1] = L1_1
L0_1[2] = L2_1
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  if not A0_2 or "male" ~= A0_2 and "female" ~= A0_2 then
    A0_2 = "male"
  end
  L1_2 = L0_1
  L1_2 = L1_2[1]
  L1_2 = L1_2[A0_2]
  L2_2 = math
  L2_2 = L2_2.random
  L3_2 = 1
  L4_2 = L0_1
  L4_2 = L4_2[1]
  L4_2 = L4_2[A0_2]
  L4_2 = #L4_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2[L2_2]
  L2_2 = " "
  L3_2 = L0_1
  L3_2 = L3_2[2]
  L4_2 = math
  L4_2 = L4_2.random
  L5_2 = 1
  L6_2 = L0_1
  L6_2 = L6_2[2]
  L6_2 = #L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end
GetRandomName = L1_1
function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "ControlsNotify"
  L2_2.keys = A0_2
  L1_2(L2_2)
end
ControlsNotify = L1_1
L1_1 = RegisterNetEvent
L2_1 = "origen_ilegal:client:open_ilegal_panel"
function L3_1()
  local L0_2, L1_2, L2_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "open_admin_panel"
  L0_2(L1_2)
  L0_2 = SetNuiFocus
  L1_2 = true
  L2_2 = true
  L0_2(L1_2, L2_2)
end
L1_1(L2_1, L3_1)
