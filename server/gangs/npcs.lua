local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = L0_1
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = TriggerClientEvent
  L2_2 = "origen_ilegal:client:AddNPC"
  L3_2 = -1
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
end
AddNPC = L1_1
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L0_1
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_1
    L5_2 = L5_2[L4_2]
    L5_2 = L5_2.code
    if L5_2 == A0_2 then
      L5_2 = table
      L5_2 = L5_2.remove
      L6_2 = L0_1
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      break
    end
  end
  L1_2 = TriggerClientEvent
  L2_2 = "origen_ilegal:client:RemoveNPC"
  L3_2 = -1
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
end
RemoveNPC = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 1
  L4_2 = L0_1
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.code
    if L7_2 == A0_2 then
      L7_2 = L0_1
      L7_2 = L7_2[L6_2]
      L7_2[A1_2] = A2_2
      break
    end
  end
  L3_2 = TriggerClientEvent
  L4_2 = "origen_ilegal:client:UpdateNPC"
  L5_2 = -1
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end
UpdateNPC = L1_1
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:server:GetNPCs"
function L3_1(A0_2)
  local L1_2
  L1_2 = L0_1
  return L1_2
end
L1_1(L2_1, L3_1)
