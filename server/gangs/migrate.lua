local L0_1, L1_1, L2_1, L3_1
L0_1 = RegisterCommand
L1_1 = "origen_ilegal_migrate"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2
  if 0 == L1_2 then
    L2_2 = MySQL
    L2_2 = L2_2.Sync
    L2_2 = L2_2.fetchAll
    L3_2 = "SELECT * FROM origen_ilegal_gangs"
    L2_2 = L2_2(L3_2)
    L3_2 = pairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = L8_2.id
      L10_2 = json
      L10_2 = L10_2.decode
      L11_2 = L8_2.players
      L10_2 = L10_2(L11_2)
      L11_2 = pairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2)
      for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
        L17_2 = L16_2.citizenid
        L18_2 = L16_2.grade
        L19_2 = MySQL
        L19_2 = L19_2.Async
        L19_2 = L19_2.execute
        L20_2 = "INSERT INTO `origen_ilegal_gangs_members` (`gang_id`, `citizenid`, `grade`) VALUES (@gang_id, @citizenid, @grade) ON DUPLICATE KEY UPDATE `grade` = VALUES(`grade`)"
        L21_2 = {}
        L21_2["@gang_id"] = L9_2
        L21_2["@citizenid"] = L17_2
        L21_2["@grade"] = L18_2
        L19_2(L20_2, L21_2)
        L19_2 = PlayerGangData
        L20_2 = {}
        L20_2.gang_id = L9_2
        L20_2.grade = L18_2
        L19_2[L17_2] = L20_2
        L19_2 = print
        L20_2 = "Migrating data for player: ^3"
        L21_2 = L17_2
        L22_2 = "^0 to gang: ^3"
        L23_2 = L9_2
        L24_2 = "^0 in origen_ilegal_gangs_members table"
        L20_2 = L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2
        L19_2(L20_2)
      end
    end
  end
end
L3_1 = false
L0_1(L1_1, L2_1, L3_1)
