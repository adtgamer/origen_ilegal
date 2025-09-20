local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = RegisterKeyMapping
L1_1 = "+radiotalk_org"
L2_1 = Lang
L3_1 = Config
L3_1 = L3_1.Locales
L2_1 = L2_1[L3_1]
L2_1 = L2_1.keybinds
L2_1 = L2_1.talk_radio
L3_1 = "keyboard"
L4_1 = RadioConfig
L4_1 = L4_1.DefaultKey
L0_1(L1_1, L2_1, L3_1, L4_1)
L0_1 = RegisterCommand
L1_1 = "+radiotalk_org"
function L2_1()
  local L0_2, L1_2
  L0_2 = StartTalkRadio
  L0_2()
end
L0_1(L1_1, L2_1)
L0_1 = RegisterCommand
L1_1 = "-radiotalk_org"
function L2_1()
  local L0_2, L1_2
  L0_2 = StopTalkRadio
  L0_2()
end
L0_1(L1_1, L2_1)
L0_1 = RegisterCommand
L1_1 = "+r_keybind"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2[1]
  if L2_2 then
    L2_2 = Radio
    L2_2 = L2_2.Binds
    L3_2 = A1_2[1]
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L2_2 = RadioConfig
      L2_2 = L2_2.Whisper
      L3_2 = Radio
      L3_2 = L3_2.Binds
      L4_2 = A1_2[1]
      L3_2 = L3_2[L4_2]
      L2_2 = L2_2[L3_2]
      if L2_2 then
        L2_2 = StartTalkRadio
        L3_2 = RadioConfig
        L3_2 = L3_2.Whisper
        L4_2 = Radio
        L4_2 = L4_2.Binds
        L5_2 = A1_2[1]
        L4_2 = L4_2[L5_2]
        L3_2 = L3_2[L4_2]
        L2_2(L3_2)
      else
        L2_2 = DoAction
        L3_2 = Radio
        L3_2 = L3_2.Binds
        L4_2 = A1_2[1]
        L3_2 = L3_2[L4_2]
        L2_2(L3_2)
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterCommand
L1_1 = "-r_keybind"
function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = StopTalkRadio
  L2_2()
end
L0_1(L1_1, L2_1)
