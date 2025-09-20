local L0_1, L1_1
L0_1 = {}
_JT = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = {}
  L1_2.values = L2_2
  L2_2 = {}
  L1_2.positions = L2_2
  L2_2 = {}
  L1_2.directions = L2_2
  L1_2.sign = 1
  L2_2 = setmetatable
  L3_2 = L1_2
  L4_2 = {}
  L5_2 = _JT
  L4_2.__index = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = 1
  L3_2 = A0_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2.values
    L6_2[L5_2] = L5_2
    L6_2 = L1_2.positions
    L6_2[L5_2] = L5_2
    L6_2 = L1_2.directions
    L6_2[L5_2] = -1
  end
  return L1_2
end
JT = L0_1
L0_1 = _JT
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.values
  L1_2 = #L1_2
  L2_2 = 1
  L3_2 = -1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.positions
    L5_2 = L5_2[L4_2]
    L6_2 = A0_2.directions
    L6_2 = L6_2[L4_2]
    L5_2 = L5_2 + L6_2
    if L5_2 >= 1 then
      L6_2 = A0_2.values
      L6_2 = #L6_2
      if L5_2 <= L6_2 then
        L6_2 = A0_2.values
        L6_2 = L6_2[L5_2]
        if L4_2 > L6_2 then
          return L4_2
        end
      end
    end
  end
  L1_2 = 0
  return L1_2
end
L0_1.largestMobile = L1_1
L0_1 = _JT
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.largestMobile
  L1_2 = L1_2(L2_2)
  if 0 == L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.positions
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.directions
  L3_2 = L3_2[L1_2]
  L3_2 = L2_2 + L3_2
  L4_2 = A0_2.values
  L4_2 = L4_2[L3_2]
  L5_2 = A0_2.values
  L6_2 = A0_2.values
  L7_2 = A0_2.values
  L7_2 = L7_2[L2_2]
  L8_2 = A0_2.values
  L8_2 = L8_2[L3_2]
  L6_2[L2_2] = L8_2
  L5_2[L3_2] = L7_2
  L5_2 = A0_2.positions
  L6_2 = A0_2.positions
  L7_2 = A0_2.positions
  L7_2 = L7_2[L1_2]
  L8_2 = A0_2.positions
  L8_2 = L8_2[L4_2]
  L6_2[L1_2] = L8_2
  L5_2[L4_2] = L7_2
  L5_2 = A0_2.sign
  L5_2 = -L5_2
  A0_2.sign = L5_2
  L5_2 = L1_2 + 1
  L6_2 = A0_2.directions
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.directions
    L10_2 = A0_2.directions
    L10_2 = L10_2[L8_2]
    L10_2 = -L10_2
    L9_2[L8_2] = L10_2
  end
  L5_2 = true
  return L5_2
end
L0_1.next = L1_1
L0_1 = {}
_MTX = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = setmetatable
  L2_2 = A0_2
  L3_2 = {}
  L4_2 = _MTX
  L3_2.__index = L4_2
  L1_2(L2_2, L3_2)
  L1_2 = #A0_2
  A0_2.rows = L1_2
  L1_2 = A0_2[1]
  L1_2 = #L1_2
  A0_2.cols = L1_2
  return A0_2
end
MTX = L0_1
L0_1 = _MTX
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
  end
end
L0_1.dump = L1_1
L0_1 = _MTX
function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.det
  L3_2 = 1
  return L1_2(L2_2, L3_2)
end
L0_1.perm = L1_1
L0_1 = _MTX
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0
  L3_2 = JT
  L4_2 = A0_2.cols
  L3_2 = L3_2(L4_2)
  repeat
    L4_2 = A1_2 or L4_2
    if not A1_2 then
      L4_2 = L3_2.sign
    end
    L5_2 = ipairs
    L6_2 = L3_2.values
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
    for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
      L11_2 = A0_2[L9_2]
      L11_2 = L11_2[L10_2]
      L4_2 = L4_2 * L11_2
    end
    L2_2 = L2_2 + L4_2
    L6_2 = L3_2
    L5_2 = L3_2.next
    L5_2 = L5_2(L6_2)
  until not L5_2
  return L2_2
end
L0_1.det = L1_1
function L0_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L6_2 = MTX
  L7_2 = {}
  L8_2 = {}
  L9_2 = A0_2.x
  L10_2 = A1_2.x
  L11_2 = A2_2.x
  L12_2 = A3_2.x
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L9_2 = {}
  L10_2 = A0_2.y
  L11_2 = A1_2.y
  L12_2 = A2_2.y
  L13_2 = A3_2.y
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L10_2 = {}
  L11_2 = A0_2.z
  L12_2 = A1_2.z
  L13_2 = A2_2.z
  L14_2 = A3_2.z
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L11_2 = {}
  L12_2 = 1
  L13_2 = 1
  L14_2 = 1
  L15_2 = 1
  L16_2 = 1
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L11_2[5] = L16_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L6_2 = L6_2(L7_2)
  L7_2 = MTX
  L8_2 = {}
  L9_2 = {}
  L10_2 = A0_2.x
  L11_2 = A2_2.x
  L12_2 = A4_2.x
  L13_2 = A5_2.x
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L10_2 = {}
  L11_2 = A0_2.y
  L12_2 = A2_2.y
  L13_2 = A4_2.y
  L14_2 = A5_2.y
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L11_2 = {}
  L12_2 = A0_2.z
  L13_2 = A2_2.z
  L14_2 = A4_2.z
  L15_2 = A5_2.z
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L12_2 = {}
  L13_2 = 1
  L14_2 = 1
  L15_2 = 1
  L16_2 = 1
  L17_2 = 1
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L12_2[5] = L17_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.abs
  L10_2 = L6_2
  L9_2 = L6_2.det
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = 0.1
  L8_2 = L8_2 < L9_2
  return L8_2
end
IsOnPlane = L0_1
