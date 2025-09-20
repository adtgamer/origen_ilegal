local L0_1, L1_1, L2_1, L3_1
L0_1 = "origen_ilegal"
L1_1 = RegisterNUICallback
L2_1 = "LoadRadio"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = FW_GetPlayerData
  L2_2 = L2_2()
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = exports
    L1_3 = L0_1
    L0_3 = L0_3[L1_3]
    L1_3 = L0_3
    L0_3 = L0_3.Toggle
    L2_3 = true
    L0_3(L1_3, L2_3)
    L0_3 = A1_2
    L1_3 = {}
    L2_3 = Config
    L2_3 = L2_3.GangMultifrec
    L1_3.freclist = L2_3
    L2_3 = exports
    L3_3 = L0_1
    L2_3 = L2_3[L3_3]
    L3_3 = L2_3
    L2_3 = L2_3.GetMultiFrec
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L2_3 = "none"
    end
    L1_3.myfrec = L2_3
    return L0_3(L1_3)
  end
  L4_2 = Internal
  L4_2 = L4_2.HasItem
  L5_2 = "radio"
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L5_2()
  else
    L5_2 = A1_2
    L6_2 = false
    L5_2(L6_2)
  end
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = L0_1
L3_1 = ":client:AddPlayerMultiFrec"
L2_1 = L2_1 .. L3_1
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = SendNUIMessage
  L4_2 = {}
  L4_2.radio = "AddPlayerMultiFrec"
  L4_2.id = A0_2
  L4_2.frec = A1_2
  L4_2.data = A2_2
  L5_2 = GetPlayerServerId
  L6_2 = PlayerId
  L6_2 = L6_2()
  L5_2 = L5_2(L6_2)
  L5_2 = A0_2 == L5_2
  L4_2.i = L5_2
  L3_2(L4_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = L0_1
L3_1 = ":client:Disconnected"
L2_1 = L2_1 .. L3_1
function L3_1()
  local L0_2, L1_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.radio = "Disconnected"
  L0_2(L1_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = L0_1
L3_1 = ":client:talking"
L2_1 = L2_1 .. L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.radio = "Talking"
  L3_2.target = A0_2
  L3_2.value = A1_2
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = L0_1
L3_1 = ":client:RemovePlayerMultiFrec"
L2_1 = L2_1 .. L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.radio = "RemovePlayerMultiFrec"
  L3_2.id = A0_2
  L3_2.frec = A1_2
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = L0_1
L3_1 = ":client:SetMuted"
L2_1 = L2_1 .. L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.radio = "SetMuted"
  L3_2.id = A0_2
  L3_2.value = A1_2
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = L0_1
L3_1 = ":client:SetReady"
L2_1 = L2_1 .. L3_1
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.radio = "SetReady"
  L3_2.id = A0_2
  L3_2.value = A1_2
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
