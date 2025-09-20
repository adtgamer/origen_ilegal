local L0_1, L1_1
L0_1 = Internal
function L1_1(A0_2)
  local L1_2
end
L0_1.ShowHelpNotification = L1_1
L0_1 = Internal
function L1_1()
  local L0_2, L1_2
end
L0_1.HideHelpNotification = L1_1
L0_1 = Internal
function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Config
  L1_2 = L1_2.CustomNotify
  if L1_2 then
    L1_2 = Custom
    L1_2 = L1_2.ShowNotification
    L2_2 = A0_2
    L1_2(L2_2)
    return
  end
  L1_2 = Config
  L1_2 = L1_2.Framework
  if "qb-core" == L1_2 then
    L1_2 = Framework
    L1_2 = L1_2.Functions
    L1_2 = L1_2.Notify
    L2_2 = A0_2
    L3_2 = "primary"
    L1_2(L2_2, L3_2)
  else
    L1_2 = Config
    L1_2 = L1_2.Framework
    if "esx" == L1_2 then
      L1_2 = Framework
      L1_2 = L1_2.ShowNotification
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end
end
L0_1.ShowNotification = L1_1
