local L0_1, L1_1, L2_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  if nil ~= A0_2 then
    L1_2 = Radio
    L1_2.Enabled = A0_2
  else
    L1_2 = Radio
    L2_2 = Radio
    L2_2 = L2_2.Enabled
    L2_2 = not L2_2
    L1_2.Enabled = L2_2
  end
  L1_2 = Radio
  L1_2 = L1_2.Enabled
  if not L1_2 then
    L1_2 = TriggerEvent
    L2_2 = "origen_menu:client:CloseRadioTab"
    L1_2(L2_2)
  end
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "status"
  L3_2 = Radio
  L3_2 = L3_2.Enabled
  L2_2.status = L3_2
  L1_2(L2_2)
end
Toggle = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Radio
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = 0
  end
  L1_2.Frec = L2_2
  L1_2 = TriggerServerEvent
  L2_2 = "origen_ilegal:server:SetFreq"
  L3_2 = Radio
  L3_2 = L3_2.Frec
  L1_2(L2_2, L3_2)
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "set_freq"
  L3_2 = Radio
  L3_2 = L3_2.Frec
  L2_2.new_freq = L3_2
  L1_2(L2_2)
end
SetFreq = L0_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = Radio
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = {}
  end
  L1_2.Targets = L2_2
end
SetTargets = L0_1
function L0_1(A0_2)
  local L1_2
  L1_2 = Radio
  L1_2 = L1_2.Targets
  L1_2[A0_2] = true
end
AddPlayerTarget = L0_1
function L0_1(A0_2)
  local L1_2
  L1_2 = Radio
  L1_2 = L1_2.Targets
  L1_2[A0_2] = nil
end
RemovePlayerTarget = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Radio
  L3_2 = A0_2 or L3_2
  if not A0_2 then
    L3_2 = "none"
  end
  L2_2.MultiGroup = L3_2
  L2_2 = Radio
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = "none"
  end
  L2_2.MultiFrec = L3_2
  L2_2 = TriggerServerEvent
  L3_2 = "origen_ilegal:server:SetMultiFrec"
  L4_2 = Radio
  L4_2 = L4_2.MultiGroup
  L5_2 = Radio
  L5_2 = L5_2.MultiFrec
  L2_2(L3_2, L4_2, L5_2)
end
SetMultiFrec = L0_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = Radio
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = {}
  end
  L1_2.MultiFrecTargets = L2_2
end
SetMultiFrecTargets = L0_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = pairs
  L4_2 = Radio
  L4_2 = L4_2.MultiFrecTargets
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2[A0_2]
    if L9_2 then
      L8_2[A0_2] = nil
      break
    end
  end
  L3_2 = Radio
  L3_2 = L3_2.MultiFrecTargets
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = Radio
    L3_2 = L3_2.MultiFrecTargets
    L4_2 = {}
    L3_2[A1_2] = L4_2
  end
  L3_2 = Radio
  L3_2 = L3_2.MultiFrecTargets
  L3_2 = L3_2[A1_2]
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = true
  end
  L3_2[A0_2] = L4_2
end
AddPlayerMultiFrec = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = Radio
    L2_2 = L2_2.MultiFrecTargets
    L2_2 = L2_2[A1_2]
    if L2_2 then
      L2_2 = Radio
      L2_2 = L2_2.MultiFrecTargets
      L2_2 = L2_2[A1_2]
      L2_2[A0_2] = nil
  end
  else
    L2_2 = pairs
    L3_2 = Radio
    L3_2 = L3_2.MultiFrecTargets
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = L7_2[A0_2]
      if L8_2 then
        L7_2[A0_2] = nil
        break
      end
    end
  end
end
RemovePlayerMultiFrec = L0_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = tonumber
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2 = L3_2
  L3_2 = RemovePlayerMultiFrec
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = AddPlayerMultiFrec
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = TriggerServerEvent
  L4_2 = "origen_ilegal:server:moveplayer"
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end
MovePlayerMultiFrec = L0_1
function L0_1(A0_2)
  local L1_2, L2_2
  if nil ~= A0_2 then
    L1_2 = Radio
    L1_2.Muted = A0_2
  else
    L1_2 = Radio
    L2_2 = Radio
    L2_2 = L2_2.Muted
    L2_2 = not L2_2
    L1_2.Muted = L2_2
  end
end
ToggleMute = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = Radio
  L3_2 = L3_2.MultiFrecTargets
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2[A0_2]
    if L8_2 then
      L8_2 = L7_2[A0_2]
      L8_2.muted = A1_2
      break
    end
  end
end
SetMuted = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Radio
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = 1
  end
  L1_2.Anim = L2_2
  L1_2 = RequestAnimDict
  L2_2 = RadioConfig
  L2_2 = L2_2.Anims
  L3_2 = Radio
  L3_2 = L3_2.Anim
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.Dict
  L1_2(L2_2)
  L1_2 = SetPlayerConfig
  L2_2 = "radio.anim"
  L3_2 = Radio
  L3_2 = L3_2.Anim
  L1_2(L2_2, L3_2)
end
SetAnim = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Radio
  L1_2.Clicks = A0_2
  L1_2 = SetPlayerConfig
  L2_2 = "radio.clicks"
  L3_2 = Radio
  L3_2 = L3_2.Clicks
  L1_2(L2_2, L3_2)
end
ToggleClicks = L0_1
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = RegisterKeyMapping
  L4_2 = "+r_keybind "
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L5_2 = ""
  L6_2 = A0_2
  L7_2 = A1_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = pairs
  L4_2 = Radio
  L4_2 = L4_2.Binds
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    if A2_2 == L8_2 then
      L9_2 = Radio
      L9_2 = L9_2.Binds
      L9_2[L7_2] = nil
      break
    end
  end
  L3_2 = Radio
  L3_2 = L3_2.Binds
  L3_2[A1_2] = A2_2
  L3_2 = SetPlayerConfig
  L4_2 = "radio.binds"
  L5_2 = Radio
  L5_2 = L5_2.Binds
  L3_2(L4_2, L5_2)
end
RadioAddKeyBind = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Radio
  L1_2 = L1_2.Binds
  L1_2[A0_2] = nil
  L1_2 = SetPlayerConfig
  L2_2 = "radio.binds"
  L3_2 = Radio
  L3_2 = L3_2.Binds
  L1_2(L2_2, L3_2)
end
RadioRemoveKeyBind = L0_1
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:Toggle"
L2_1 = Toggle
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetFreq"
L2_1 = SetFreq
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetTargets"
L2_1 = SetTargets
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:AddPlayerTarget"
L2_1 = AddPlayerTarget
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:RemovePlayerTarget"
L2_1 = RemovePlayerTarget
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetMultiFrec"
L2_1 = SetMultiFrec
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetMultiFrecTargets"
L2_1 = SetMultiFrecTargets
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:AddPlayerMultiFrec"
L2_1 = AddPlayerMultiFrec
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:RemovePlayerMultiFrec"
L2_1 = RemovePlayerMultiFrec
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:MovePlayerMultiFrec"
L2_1 = MovePlayerMultiFrec
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetMuted"
L2_1 = SetMuted
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:SetAnim"
L2_1 = SetAnim
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:ToggleClicks"
L2_1 = ToggleClicks
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:RadioAddKeyBind"
L2_1 = RadioAddKeyBind
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:RadioRemoveKeyBind"
L2_1 = RadioRemoveKeyBind
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "Toggle"
L2_1 = Toggle
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "SetFreq"
L2_1 = SetFreq
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "SetTargets"
L2_1 = SetTargets
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "AddPlayerTarget"
L2_1 = AddPlayerTarget
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "RemovePlayerTarget"
L2_1 = RemovePlayerTarget
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "SetMultiFrec"
L2_1 = SetMultiFrec
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "SetMultiFrecTargets"
L2_1 = SetMultiFrecTargets
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "AddPlayerMultiFrec"
L2_1 = AddPlayerMultiFrec
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "RemovePlayerMultiFrec"
L2_1 = RemovePlayerMultiFrec
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "MovePlayerMultiFrec"
L2_1 = MovePlayerMultiFrec
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "SetMuted"
L2_1 = SetMuted
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "SetAnim"
L2_1 = SetAnim
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "ToggleClicks"
L2_1 = ToggleClicks
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "RadioAddKeyBind"
L2_1 = RadioAddKeyBind
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "RadioRemoveKeyBind"
L2_1 = RadioRemoveKeyBind
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "Toggle"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Toggle
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "SetFreq"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetFreq
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "SetTargets"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetTargets
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "AddPlayerTarget"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = AddPlayerTarget
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "RemovePlayerTarget"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RemovePlayerTarget
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "SetMultiFrec"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetMultiFrec
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "SetMultiFrecTargets"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetMultiFrecTargets
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "AddPlayerMultiFrec"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = AddPlayerMultiFrec
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "RemovePlayerMultiFrec"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RemovePlayerMultiFrec
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "MovePlayerMultiFrec"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = MovePlayerMultiFrec
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "SetMuted"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetMuted
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "SetAnim"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetAnim
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "ToggleClicks"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = ToggleClicks
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "RadioAddKeyBind"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RadioAddKeyBind
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "RadioRemoveKeyBind"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RadioRemoveKeyBind
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "GetMultiFrec"
function L2_1()
  local L0_2, L1_2
  L0_2 = Radio
  L0_2 = L0_2.MultiFrec
  return L0_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "GetBinds"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = Radio
  L3_2 = L3_2.Binds
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
