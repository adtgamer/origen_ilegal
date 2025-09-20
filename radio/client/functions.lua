local L0_1, L1_1, L2_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = Radio
  L1_2 = L1_2.Talking
  if not L1_2 then
    L1_2 = Radio
    L1_2 = L1_2.Enabled
    if L1_2 then
      goto lbl_14
    end
    L1_2 = Radio
    L1_2 = L1_2.MultiFrec
    if "none" ~= L1_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  if A0_2 then
    L1_2 = Radio
    L1_2 = L1_2.MultiFrec
    if "none" ~= L1_2 then
      L1_2 = Radio
      L1_2 = L1_2.Muted
      if not L1_2 then
        L1_2 = Radio
        L2_2 = {}
        L1_2.Talking = L2_2
        L1_2 = 1
        L2_2 = #A0_2
        L3_2 = 1
        for L4_2 = L1_2, L2_2, L3_2 do
          L5_2 = Radio
          L5_2 = L5_2.MultiFrecTargets
          L6_2 = A0_2[L4_2]
          L5_2 = L5_2[L6_2]
          if L5_2 then
            L5_2 = pairs
            L6_2 = Radio
            L6_2 = L6_2.MultiFrecTargets
            L7_2 = A0_2[L4_2]
            L6_2 = L6_2[L7_2]
            L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
            for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
              L11_2 = Radio
              L11_2 = L11_2.Talking
              L11_2[L9_2] = true
            end
          end
        end
    end
  end
  else
    L1_2 = Radio
    L1_2 = L1_2.Frec
    if L1_2 > 0 then
      L1_2 = Radio
      L1_2 = L1_2.Enabled
      if L1_2 then
        L1_2 = Radio
        L1_2 = L1_2.Muted
        if not L1_2 then
          L1_2 = Radio
          L2_2 = Radio
          L2_2 = L2_2.Targets
          L1_2.Talking = L2_2
      end
    end
    else
      L1_2 = Radio
      L1_2 = L1_2.MultiFrec
      if "none" ~= L1_2 then
        L1_2 = Radio
        L1_2 = L1_2.Muted
        if not L1_2 then
          L1_2 = Radio
          L2_2 = Radio
          L2_2 = L2_2.MultiFrecTargets
          L3_2 = Radio
          L3_2 = L3_2.MultiFrec
          L2_2 = L2_2[L3_2]
          L1_2.Talking = L2_2
          L1_2 = pairs
          L2_2 = Radio
          L2_2 = L2_2.Talking
          L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
          for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
            L6_2 = true
          end
        end
      end
    end
  end
  L1_2 = Radio
  L1_2 = L1_2.Talking
  if L1_2 then
    L1_2 = Citizen
    L1_2 = L1_2.CreateThread
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L0_3 = exports
      L0_3 = L0_3["pma-voice"]
      L1_3 = L0_3
      L0_3 = L0_3.playerTargets
      L2_3 = Radio
      L2_3 = L2_3.Talking
      L0_3(L1_3, L2_3)
      L0_3 = TriggerEvent
      L1_3 = "origen_hud:mostrarRadio"
      L0_3(L1_3)
      L0_3 = TriggerServerEvent
      L1_3 = "origen_ilegal:server:talking"
      L2_3 = Radio
      L2_3 = L2_3.Talking
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = PlayerPedId
      L0_3 = L0_3()
      L1_3 = TaskPlayAnim
      L2_3 = L0_3
      L3_3 = RadioConfig
      L3_3 = L3_3.Anims
      L4_3 = Radio
      L4_3 = L4_3.Anim
      L3_3 = L3_3[L4_3]
      L3_3 = L3_3.Dict
      L4_3 = RadioConfig
      L4_3 = L4_3.Anims
      L5_3 = Radio
      L5_3 = L5_3.Anim
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.Anim
      L5_3 = 4.0
      L6_3 = 8.0
      L7_3 = -1
      L8_3 = 49
      L9_3 = 0
      L10_3 = 0
      L11_3 = 0
      L12_3 = 0
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
      L1_3 = Radio
      L1_3 = L1_3.Clicks
      if L1_3 then
      end
      while true do
        L1_3 = Radio
        L1_3 = L1_3.Talking
        if not L1_3 then
          break
        end
        L1_3 = Wait
        L2_3 = 0
        L1_3(L2_3)
        L1_3 = SetControlNormal
        L2_3 = 0
        L3_3 = 249
        L4_3 = 1.0
        L1_3(L2_3, L3_3, L4_3)
        L1_3 = SetControlNormal
        L2_3 = 1
        L3_3 = 249
        L4_3 = 1.0
        L1_3(L2_3, L3_3, L4_3)
        L1_3 = SetControlNormal
        L2_3 = 2
        L3_3 = 249
        L4_3 = 1.0
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    L1_2(L2_2)
  end
end
StartTalkRadio = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = Radio
  L0_2 = L0_2.Talking
  if not L0_2 then
    return
  end
  L0_2 = TriggerServerEvent
  L1_2 = "origen_ilegal:server:talking"
  L2_2 = Radio
  L2_2 = L2_2.Talking
  L3_2 = false
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = Radio
  L0_2.Talking = false
  L0_2 = MumbleClearVoiceTargetPlayers
  L1_2 = 1
  L0_2(L1_2)
  L0_2 = exports
  L0_2 = L0_2["pma-voice"]
  L1_2 = L0_2
  L0_2 = L0_2.playerTargets
  L0_2(L1_2)
  L0_2 = StopAnimTask
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = RadioConfig
  L2_2 = L2_2.Anims
  L3_2 = Radio
  L3_2 = L3_2.Anim
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.Dict
  L3_2 = RadioConfig
  L3_2 = L3_2.Anims
  L4_2 = Radio
  L4_2 = L4_2.Anim
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.Anim
  L4_2 = 3.0
  L0_2(L1_2, L2_2, L3_2, L4_2)
  L0_2 = TriggerEvent
  L1_2 = "origen_hud:ocultarRadio"
  L0_2(L1_2)
  L0_2 = Radio
  L0_2 = L0_2.Clicks
  if L0_2 then
  end
end
StopTalkRadio = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  if not A0_2 then
    L1_2 = FW_GetPlayerData
    L1_2 = L1_2()
    A0_2 = L1_2
  end
  while true do
    L1_2 = A0_2.citizenid
    if L1_2 then
      break
    end
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 500
    L1_2(L2_2)
    L1_2 = FW_GetPlayerData
    L1_2 = L1_2()
    A0_2 = L1_2
  end
  L1_2 = A0_2.metadata
  L1_2 = L1_2["radio.anim"]
  if L1_2 then
    L1_2 = Radio
    L2_2 = A0_2.metadata
    L2_2 = L2_2["radio.anim"]
    L1_2.Anim = L2_2
  end
  L1_2 = A0_2.metadata
  L1_2 = L1_2["radio.clicks"]
  if L1_2 then
    L1_2 = Radio
    L2_2 = A0_2.metadata
    L2_2 = L2_2["radio.clicks"]
    L1_2.Clicks = L2_2
  end
  L1_2 = A0_2.metadata
  L1_2 = L1_2["radio.binds"]
  if L1_2 then
    L1_2 = Radio
    L2_2 = A0_2.metadata
    L2_2 = L2_2["radio.binds"]
    L1_2.Binds = L2_2
  end
  L1_2 = RadioConfig
  L1_2 = L1_2.Anims
  L2_2 = Radio
  L2_2 = L2_2.Anim
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = Radio
    L1_2.Anim = 1
  end
  L1_2 = RequestAnimDict
  L2_2 = RadioConfig
  L2_2 = L2_2.Anims
  L3_2 = Radio
  L3_2 = L3_2.Anim
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.Dict
  L1_2(L2_2)
end
LoadPlayer = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = {}
  L0_2.Enabled = false
  L0_2.Frec = 0
  L0_2.Anim = 1
  L1_2 = {}
  L0_2.Targets = L1_2
  L0_2.Talking = false
  L0_2.MultiGroup = "none"
  L0_2.MultiFrec = "none"
  L1_2 = {}
  L0_2.MultiFrecTargets = L1_2
  L0_2.Clicks = true
  L1_2 = {}
  L0_2.Binds = L1_2
  L0_2.Muted = false
  Radio = L0_2
  L0_2 = TriggerServerEvent
  L1_2 = "origen_ilegal:server:SetFreq"
  L2_2 = Radio
  L2_2 = L2_2.Frec
  L0_2(L1_2, L2_2)
  L0_2 = TriggerServerEvent
  L1_2 = "origen_ilegal:server:SetMultiFrec"
  L2_2 = Radio
  L2_2 = L2_2.MultiGroup
  L3_2 = Radio
  L3_2 = L3_2.MultiFrec
  L0_2(L1_2, L2_2, L3_2)
end
UnLoadPlayer = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = TriggerServerEvent
  L3_2 = "origen_ilegal:server:SetMetaData"
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end
SetPlayerConfig = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if "mute" == A0_2 then
    L1_2 = ToggleMute
    L1_2()
    L1_2 = TriggerServerEvent
    L2_2 = "origen_ilegal:server:Mute"
    L3_2 = Radio
    L3_2 = L3_2.MultiGroup
    L4_2 = Radio
    L4_2 = L4_2.Muted
    L1_2(L2_2, L3_2, L4_2)
  end
end
DoAction = L0_1
L0_1 = RegisterNUICallback
L1_1 = "StartTalkRadio"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = StartTalkRadio
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "StartTalkSAPD"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = StartTalkRadio
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "StartTalkSAFD"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = StartTalkRadio
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "StopTalkRadio"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = StopTalkRadio
  L2_2()
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:client:RadioDisconnect"
function L2_1()
  local L0_2, L1_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.radio = "forceDisconnect"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
