local L0_1, L1_1, L2_1, L3_1
L0_1 = false
L1_1 = RegisterNetEvent
L2_1 = "origen_ilegal:client:talking"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = Radio
    L2_2 = L2_2.Enabled
    if not L2_2 then
      L2_2 = Radio
      L2_2 = L2_2.MultiFrec
      if "none" == L2_2 then
        goto lbl_15
      end
    end
  end
  L2_2 = Radio
  L2_2 = L2_2.Muted
  ::lbl_15::
  if L2_2 then
    return
  end
  L2_2 = exports
  L2_2 = L2_2["pma-voice"]
  L3_2 = L2_2
  L2_2 = L2_2.toggleVoice
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = "radio"
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = Config
L2_1 = L2_1.Framework
if "qb-core" == L2_1 then
  L2_1 = "QBCore:Client:OnPlayerLoaded"
  if L2_1 then
    goto lbl_16
  end
end
L2_1 = "esx:onPlayerSpawn"
::lbl_16::
function L3_1()
  local L0_2, L1_2
  L0_2 = LoadPlayer
  L0_2()
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = Config
L2_1 = L2_1.Framework
if "qb-core" == L2_1 then
  L2_1 = "QBCore:Client:OnPlayerUnload"
  if L2_1 then
    goto lbl_27
  end
end
L2_1 = "esx:onPlayerLogout"
::lbl_27::
function L3_1()
  local L0_2, L1_2
  L0_2 = UnLoadPlayer
  L0_2()
end
L1_1(L2_1, L3_1)
L1_1 = AddEventHandler
L2_1 = "qb-ambulancejob:onplayerdeath"
function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = Toggle
  L2_2 = false
  L1_2(L2_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEvent
L2_1 = "someEvent"
function L3_1()
  local L0_2, L1_2
  L0_2 = lib
  L0_2 = L0_2.callback
  L0_2 = L0_2.await
  L1_2 = "radio:server:someCallback"
  L0_2 = L0_2(L1_2)
end
L1_1(L2_1, L3_1)
