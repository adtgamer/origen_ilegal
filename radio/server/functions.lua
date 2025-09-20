local L0_1, L1_1, L2_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = pairs
  L3_2 = Frecs
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2[A0_2]
    if L8_2 then
      L7_2[A0_2] = nil
      L8_2 = pairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
      for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
        L14_2 = TriggerClientEvent
        L15_2 = "origen_ilegal:client:RemovePlayerTarget"
        L16_2 = L12_2
        L17_2 = A0_2
        L14_2(L15_2, L16_2, L17_2)
      end
      break
    end
  end
  if A1_2 > 0 then
    L2_2 = Frecs
    L2_2 = L2_2[A1_2]
    if not L2_2 then
      L2_2 = Frecs
      L3_2 = {}
      L2_2[A1_2] = L3_2
    end
    L2_2 = Frecs
    L2_2 = L2_2[A1_2]
    L2_2[A0_2] = true
    L2_2 = pairs
    L3_2 = Frecs
    L3_2 = L3_2[A1_2]
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      if L6_2 ~= A0_2 then
        L8_2 = TriggerClientEvent
        L9_2 = "origen_ilegal:client:AddPlayerTarget"
        L10_2 = L6_2
        L11_2 = A0_2
        L8_2(L9_2, L10_2, L11_2)
      else
        L8_2 = TriggerClientEvent
        L9_2 = "origen_ilegal:client:SetTargets"
        L10_2 = L6_2
        L11_2 = Frecs
        L11_2 = L11_2[A1_2]
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end
SetFreq = L0_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = false
  L4_2 = true
  L5_2 = false
  L6_2 = MultiFrecs
  L6_2 = L6_2[A1_2]
  if not L6_2 then
    L6_2 = MultiFrecs
    L7_2 = {}
    L6_2[A1_2] = L7_2
  end
  L6_2 = pairs
  L7_2 = MultiFrecs
  L7_2 = L7_2[A1_2]
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
    L12_2 = L11_2[A0_2]
    if L12_2 then
      L12_2 = L11_2[A0_2]
      L12_2 = L12_2.muted
      L13_2 = L11_2[A0_2]
      L4_2 = L13_2.ready
      L3_2 = L12_2
      L11_2[A0_2] = nil
      L5_2 = L10_2
      break
    end
  end
  if L5_2 then
    L6_2 = TriggerClientEvent
    L7_2 = "origen_ilegal:client:RemovePlayerMultiFrec"
    L8_2 = A0_2
    L9_2 = A0_2
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = pairs
    L7_2 = MultiFrecs
    L7_2 = L7_2[A1_2]
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
      L12_2 = pairs
      L13_2 = L11_2
      L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
      for L16_2, L17_2 in L12_2, L13_2, L14_2, L15_2 do
        L18_2 = TriggerClientEvent
        L19_2 = "origen_ilegal:client:RemovePlayerMultiFrec"
        L20_2 = L16_2
        L21_2 = A0_2
        L22_2 = L5_2
        L18_2(L19_2, L20_2, L21_2, L22_2)
      end
    end
    if "entrada" == L5_2 then
      L6_2 = TriggerEvent
      L7_2 = "origen_ilegal:server:PlayerReady"
      L8_2 = A0_2
      L9_2 = true
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L6_2 = TriggerEvent
    L7_2 = "origen_ilegal:server:PlayerReady"
    L8_2 = A0_2
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
  end
  if "none" ~= A2_2 then
    L6_2 = MultiFrecs
    L6_2 = L6_2[A1_2]
    L6_2 = L6_2[A2_2]
    if not L6_2 then
      L6_2 = MultiFrecs
      L6_2 = L6_2[A1_2]
      L7_2 = {}
      L6_2[A2_2] = L7_2
    end
    L6_2 = GetPlayerIcName
    L7_2 = A0_2
    L8_2 = A1_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = MultiFrecs
    L8_2 = L8_2[A1_2]
    L8_2 = L8_2[A2_2]
    L9_2 = {}
    L9_2.name = L6_2
    L9_2.muted = L3_2
    L9_2.ready = L4_2
    L9_2.grade = L7_2
    L8_2[A0_2] = L9_2
    L8_2 = pairs
    L9_2 = MultiFrecs
    L9_2 = L9_2[A1_2]
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L14_2 = pairs
      L15_2 = L13_2
      L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2)
      for L18_2, L19_2 in L14_2, L15_2, L16_2, L17_2 do
        L20_2 = TriggerClientEvent
        L21_2 = "origen_ilegal:client:AddPlayerMultiFrec"
        L22_2 = L18_2
        L23_2 = A0_2
        L24_2 = A2_2
        L25_2 = MultiFrecs
        L25_2 = L25_2[A1_2]
        L25_2 = L25_2[A2_2]
        L25_2 = L25_2[A0_2]
        L20_2(L21_2, L22_2, L23_2, L24_2, L25_2)
      end
    end
  else
    L6_2 = TriggerClientEvent
    L7_2 = "origen_ilegal:client:Disconnected"
    L8_2 = A0_2
    L6_2(L7_2, L8_2)
  end
end
SetMultiFrec = L0_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = pairs
  L4_2 = MultiFrecs
  L4_2 = L4_2[A1_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2[A0_2]
    if L9_2 then
      L9_2 = L8_2[A0_2]
      L9_2.muted = A2_2
      break
    end
  end
  L3_2 = pairs
  L4_2 = MultiFrecs
  L4_2 = L4_2[A1_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = pairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
    for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
      L15_2 = TriggerClientEvent
      L16_2 = "origen_ilegal:client:SetMuted"
      L17_2 = L13_2
      L18_2 = A0_2
      L19_2 = A2_2
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
  end
end
MutePlayer = L0_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = pairs
  L4_2 = MultiFrecs
  L4_2 = L4_2[A1_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2[A0_2]
    if L9_2 then
      L9_2 = L8_2[A0_2]
      L9_2.ready = A2_2
      break
    end
  end
  L3_2 = pairs
  L4_2 = MultiFrecs
  L4_2 = L4_2[A1_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = pairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
    for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
      L15_2 = TriggerClientEvent
      L16_2 = "origen_ilegal:client:SetReady"
      L17_2 = L13_2
      L18_2 = A0_2
      L19_2 = A2_2
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
  end
  L3_2 = TriggerEvent
  L4_2 = "origen_ilegal:server:PlayerReady"
  L5_2 = A0_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end
ReadyPlayer = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if "police" == A1_2 then
    if L2_2 then
      L3_2 = L2_2.PlayerData
      L3_2 = L3_2.charinfo
      L3_2 = L3_2.firstname
      L4_2 = " "
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.charinfo
      L5_2 = L5_2.lastname
      L6_2 = ")"
      L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
      if L3_2 then
        goto lbl_22
      end
    end
    L3_2 = GetPlayerName
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    ::lbl_22::
    if L2_2 then
      L4_2 = L2_2.PlayerData
      L4_2 = L4_2.job
      L4_2 = L4_2.grade
      L4_2 = L4_2.name
      if L4_2 then
        goto lbl_31
      end
    end
    L4_2 = "Desempleado"
    ::lbl_31::
    return L3_2, L4_2
  else
    if L2_2 then
      L3_2 = L2_2.PlayerData
      L3_2 = L3_2.charinfo
      L3_2 = L3_2.firstname
      L4_2 = " "
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.charinfo
      L5_2 = L5_2.lastname
      L3_2 = L3_2 .. L4_2 .. L5_2
      if L3_2 then
        goto lbl_48
      end
    end
    L3_2 = GetPlayerName
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    ::lbl_48::
    L4_2 = ""
    return L3_2, L4_2
  end
end
GetPlayerIcName = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = MultiFrecs
  L3_2 = L3_2[A0_2]
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = pairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L14_2 = L13_2.ready
      if L14_2 then
        L1_2[L12_2] = true
      end
    end
  end
  return L1_2
end
GetPlayersReady = L0_1
function L0_1(A0_2)
  local L1_2
  L1_2 = MultiFrecs
  L1_2 = L1_2[A0_2]
  return L1_2
end
GetMultiFrecs = L0_1
L0_1 = exports
L1_1 = "GetPlayersReady"
L2_1 = GetPlayersReady
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "GetMultiFrecs"
L2_1 = GetMultiFrecs
L0_1(L1_1, L2_1)
