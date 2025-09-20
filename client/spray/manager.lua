local L0_1, L1_1, L2_1
L0_1 = {}
Sprays = L0_1
L0_1 = Citizen
L0_1 = L0_1.CreateThread
function L1_1()
  local L0_2, L1_2, L2_2
  L0_2 = lib
  L0_2 = L0_2.callback
  L0_2 = L0_2.await
  L1_2 = "origen_ilegal:server:GetSprays"
  L2_2 = false
  L0_2 = L0_2(L1_2, L2_2)
  Sprays = L0_2
end
L0_1(L1_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:UpdateSpray"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = Sprays
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = Sprays
    L5_2 = L5_2[L4_2]
    L5_2 = L5_2.id
    L6_2 = A0_2.id
    if L5_2 == L6_2 then
      L5_2 = Sprays
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.dui
      if L5_2 then
        L5_2 = UpdateSprayCoords
        L6_2 = Sprays
        L6_2 = L6_2[L4_2]
        L6_2 = L6_2.dui
        L7_2 = A0_2.coords
        L5_2(L6_2, L7_2)
      end
      L5_2 = Sprays
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2.coords
      L5_2.coords = L6_2
      L5_2 = Sprays
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2.url
      L5_2.url = L6_2
      L5_2 = Sprays
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2.gang
      L5_2.gang = L6_2
      return
    end
  end
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = Sprays
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:RemoveSpray"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = Sprays
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = Sprays
    L5_2 = L5_2[L4_2]
    L5_2 = L5_2.id
    if L5_2 == A0_2 then
      L5_2 = Sprays
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.dui
      if L5_2 then
        L5_2 = duiCreateds
        L6_2 = Sprays
        L6_2 = L6_2[L4_2]
        L6_2 = L6_2.dui
        L5_2[L6_2] = nil
        L5_2 = DestroyDui
        L6_2 = Sprays
        L6_2 = L6_2[L4_2]
        L6_2 = L6_2.dui
        L5_2(L6_2)
      end
      L5_2 = table
      L5_2 = L5_2.remove
      L6_2 = Sprays
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      return
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = Citizen
L0_1 = L0_1.CreateThread
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 2000
    L0_2(L1_2)
    L0_2 = GetEntityCoords
    L1_2 = PlayerPedId
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L1_2 = 1
    L2_2 = Sprays
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = Sprays
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.coords
      L5_2 = L5_2.xyz
      L5_2 = L0_2 - L5_2
      L5_2 = #L5_2
      if L5_2 < 100 then
        L5_2 = Sprays
        L5_2 = L5_2[L4_2]
        L5_2 = L5_2.dui
        if not L5_2 then
          L5_2 = Sprays
          L5_2 = L5_2[L4_2]
          L6_2 = DrawSpray
          L7_2 = Sprays
          L7_2 = L7_2[L4_2]
          L7_2 = L7_2.coords
          L8_2 = Sprays
          L8_2 = L8_2[L4_2]
          L8_2 = L8_2.url
          L6_2 = L6_2(L7_2, L8_2)
          L5_2.dui = L6_2
        end
      else
        L5_2 = Sprays
        L5_2 = L5_2[L4_2]
        L5_2 = L5_2.dui
        if L5_2 then
          L5_2 = duiCreateds
          L6_2 = Sprays
          L6_2 = L6_2[L4_2]
          L6_2 = L6_2.dui
          L5_2[L6_2] = nil
          L5_2 = DestroyDui
          L6_2 = Sprays
          L6_2 = L6_2[L4_2]
          L6_2 = L6_2.dui
          L5_2(L6_2)
          L5_2 = Sprays
          L5_2 = L5_2[L4_2]
          L5_2.dui = nil
        end
      end
    end
  end
end
L0_1(L1_1)
function L0_1()
  local L0_2, L1_2
  L0_2 = Sprays
  return L0_2
end
GetSprays = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A0_2 then
    L1_2 = GetEntityCoords
    L2_2 = PlayerPedId
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2()
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    A0_2 = L1_2
  end
  L1_2 = false
  L2_2 = false
  L3_2 = 1
  L4_2 = Sprays
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = Sprays
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.coords
    L7_2 = L7_2.xyz
    L7_2 = A0_2 - L7_2
    L7_2 = #L7_2
    if not L2_2 or L2_2 > L7_2 then
      L8_2 = Sprays
      L1_2 = L8_2[L6_2]
      L2_2 = L7_2
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end
GetClosestSpray = L0_1
