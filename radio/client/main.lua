local L0_1, L1_1
L0_1 = Citizen
L0_1 = L0_1.CreateThread
function L1_1()
  local L0_2, L1_2, L2_2
  L0_2 = FW_GetPlayerData
  L0_2 = L0_2()
  if L0_2 then
    L1_2 = LoadPlayer
    L2_2 = L0_2
    L1_2(L2_2)
  end
end
L0_1(L1_1)
