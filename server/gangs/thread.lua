local L0_1, L1_1
L0_1 = Citizen
L0_1 = L0_1.CreateThread
function L1_1()
  local L0_2, L1_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 60000
    L0_2(L1_2)
    L0_2 = os
    L0_2 = L0_2.date
    L1_2 = "*t"
    L0_2 = L0_2(L1_2)
    L1_2 = L0_2.hour
    if 0 == L1_2 then
      L1_2 = L0_2.min
      if 0 == L1_2 then
        L1_2 = SaveGangDayStats
        L1_2()
      end
    end
  end
end
L0_1(L1_1)
