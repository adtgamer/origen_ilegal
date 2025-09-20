local L0_1, L1_1, L2_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = exports
  L3_2 = L3_2.origen_ilegal
  L4_2 = L3_2
  L3_2 = L3_2.GetGang
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.Functions
    L4_2 = L4_2.CreateTerritory
    L5_2 = {}
    L5_2.coords = A0_2
    L6_2 = Config
    L6_2 = L6_2.Gangs
    L6_2 = L6_2.TerritoryRadius
    L5_2.radius = L6_2
    L5_2.name = A2_2
    L4_2(L5_2)
  end
end
AddTerritory = L0_1
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:server:AddTerritory"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = AddTerritory
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end
L0_1(L1_1, L2_1)
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = exports
  L3_2 = L3_2.origen_ilegal
  L4_2 = L3_2
  L3_2 = L3_2.GetGang
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = exports
  L4_2 = L4_2.origen_ilegal
  L5_2 = L4_2
  L4_2 = L4_2.GetGang
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L5_2 = 1
    L6_2 = L3_2.Data
    L6_2 = L6_2.territories
    L6_2 = #L6_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = vector3
      L10_2 = L3_2.Data
      L10_2 = L10_2.territories
      L10_2 = L10_2[L8_2]
      L10_2 = L10_2.coords
      L10_2 = L10_2.x
      L11_2 = L3_2.Data
      L11_2 = L11_2.territories
      L11_2 = L11_2[L8_2]
      L11_2 = L11_2.coords
      L11_2 = L11_2.y
      L12_2 = L3_2.Data
      L12_2 = L12_2.territories
      L12_2 = L12_2[L8_2]
      L12_2 = L12_2.coords
      L12_2 = L12_2.z
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L9_2 = L9_2 - A0_2
      L9_2 = #L9_2
      if L9_2 < 10 then
        L9_2 = L3_2.Functions
        L9_2 = L9_2.RemoveTerritory
        L10_2 = L3_2.Data
        L10_2 = L10_2.territories
        L10_2 = L10_2[L8_2]
        L10_2 = L10_2.code
        L9_2(L10_2)
        if L4_2 then
          L9_2 = Citizen
          L9_2 = L9_2.Wait
          L10_2 = 1000
          L9_2(L10_2)
          L9_2 = L4_2.Functions
          L9_2 = L9_2.CreateTerritory
          L10_2 = L3_2.Data
          L10_2 = L10_2.territories
          L10_2 = L10_2[L8_2]
          L9_2(L10_2)
        end
        break
      end
    end
  end
end
ChangeTerritoryOwnership = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = exports
  L2_2 = L2_2.origen_ilegal
  L3_2 = L2_2
  L2_2 = L2_2.GetGang
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = 1
    L4_2 = L2_2.Data
    L4_2 = L4_2.territories
    L4_2 = #L4_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = vector3
      L8_2 = L2_2.Data
      L8_2 = L8_2.territories
      L8_2 = L8_2[L6_2]
      L8_2 = L8_2.coords
      L8_2 = L8_2.x
      L9_2 = L2_2.Data
      L9_2 = L9_2.territories
      L9_2 = L9_2[L6_2]
      L9_2 = L9_2.coords
      L9_2 = L9_2.y
      L10_2 = L2_2.Data
      L10_2 = L10_2.territories
      L10_2 = L10_2[L6_2]
      L10_2 = L10_2.coords
      L10_2 = L10_2.z
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L7_2 = L7_2 - A0_2
      L7_2 = #L7_2
      if L7_2 < 10 then
        L7_2 = L2_2.Functions
        L7_2 = L7_2.RemoveTerritory
        L8_2 = L2_2.Data
        L8_2 = L8_2.territories
        L8_2 = L8_2[L6_2]
        L8_2 = L8_2.code
        L7_2(L8_2)
        break
      end
    end
  end
end
RemoveTerritory = L0_1
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:server:RemoveTerritory"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RemoveTerritory
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end
L0_1(L1_1, L2_1)
