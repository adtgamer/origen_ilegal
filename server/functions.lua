local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.lower
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.gsub
  L3_2 = "%s+"
  L4_2 = "_"
  return L1_2(L2_2, L3_2, L4_2)
end
GenerateGangId = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = pairs
  L2_2 = Gangs
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2 in L1_2, L2_2, L3_2, L4_2 do
    L6_2 = L5_2.Data
    L6_2 = L6_2.territories
    if L6_2 then
      L6_2 = 1
      L7_2 = L5_2.Data
      L7_2 = L7_2.territories
      L7_2 = #L7_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = vector3
        L11_2 = L5_2.Data
        L11_2 = L11_2.territories
        L11_2 = L11_2[L9_2]
        L11_2 = L11_2.x
        L12_2 = L5_2.Data
        L12_2 = L12_2.territories
        L12_2 = L12_2[L9_2]
        L12_2 = L12_2.y
        L13_2 = L5_2.Data
        L13_2 = L13_2.territories
        L13_2 = L13_2[L9_2]
        L13_2 = L13_2.z
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L10_2 = A0_2 - L10_2
        L10_2 = #L10_2
        L11_2 = Config
        L11_2 = L11_2.Gangs
        L11_2 = L11_2.TerritoryRadius
        if L10_2 < L11_2 then
          L10_2 = L5_2.Data
          L10_2 = L10_2.id
          return L10_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end
IsCoordsInTerritorie = L0_1
L0_1 = {}
L1_1 = {}
L2_1 = 48
L3_1 = 57
L4_1 = 1
for L5_1 = L2_1, L3_1, L4_1 do
  L6_1 = table
  L6_1 = L6_1.insert
  L7_1 = L0_1
  L8_1 = string
  L8_1 = L8_1.char
  L9_1 = L5_1
  L8_1, L9_1 = L8_1(L9_1)
  L6_1(L7_1, L8_1)
end
L2_1 = 65
L3_1 = 90
L4_1 = 1
for L5_1 = L2_1, L3_1, L4_1 do
  L6_1 = table
  L6_1 = L6_1.insert
  L7_1 = L1_1
  L8_1 = string
  L8_1 = L8_1.char
  L9_1 = L5_1
  L8_1, L9_1 = L8_1(L9_1)
  L6_1(L7_1, L8_1)
end
L2_1 = 97
L3_1 = 122
L4_1 = 1
for L5_1 = L2_1, L3_1, L4_1 do
  L6_1 = table
  L6_1 = L6_1.insert
  L7_1 = L1_1
  L8_1 = string
  L8_1 = L8_1.char
  L9_1 = L5_1
  L8_1, L9_1 = L8_1(L9_1)
  L6_1(L7_1, L8_1)
end
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Citizen
  L1_2 = L1_2.Wait
  L2_2 = 1
  L1_2(L2_2)
  L1_2 = math
  L1_2 = L1_2.randomseed
  L2_2 = GetGameTimer
  L2_2, L3_2, L4_2 = L2_2()
  L1_2(L2_2, L3_2, L4_2)
  if A0_2 > 0 then
    L1_2 = GetRandomNumber
    L2_2 = A0_2 - 1
    L1_2 = L1_2(L2_2)
    L2_2 = math
    L2_2 = L2_2.random
    L3_2 = 1
    L4_2 = L0_1
    L4_2 = #L4_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L0_1
    L2_2 = L3_2[L2_2]
    L1_2 = L1_2 .. L2_2
    return L1_2
  else
    L1_2 = ""
    return L1_2
  end
end
GetRandomNumber = L2_1
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Citizen
  L1_2 = L1_2.Wait
  L2_2 = 1
  L1_2(L2_2)
  L1_2 = math
  L1_2 = L1_2.randomseed
  L2_2 = GetGameTimer
  L2_2, L3_2, L4_2 = L2_2()
  L1_2(L2_2, L3_2, L4_2)
  if A0_2 > 0 then
    L1_2 = GetRandomLetter
    L2_2 = A0_2 - 1
    L1_2 = L1_2(L2_2)
    L2_2 = math
    L2_2 = L2_2.random
    L3_2 = 1
    L4_2 = L1_1
    L4_2 = #L4_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L1_1
    L2_2 = L3_2[L2_2]
    L1_2 = L1_2 .. L2_2
    return L1_2
  else
    L1_2 = ""
    return L1_2
  end
end
GetRandomLetter = L2_1
