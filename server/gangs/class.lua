local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = {}
L1_1 = {}
PlayerGangData = L1_1
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L0_2 = L0_2.await
  L1_2 = "SELECT * FROM origen_ilegal_gangs_members"
  L0_2 = L0_2(L1_2)
  L1_2 = 1
  L2_2 = #L0_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = PlayerGangData
    L6_2 = L0_2[L4_2]
    L6_2 = L6_2.citizenid
    L7_2 = L0_2[L4_2]
    L5_2[L6_2] = L7_2
  end
end
L2_1 = MySQL
L2_1 = L2_1.ready
function L3_1()
  local L0_2, L1_2
  L0_2 = L1_1
  L0_2()
end
L2_1(L3_1)
L2_1 = Citizen
L2_1 = L2_1.CreateThread
function L3_1()
  local L0_2, L1_2, L2_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L1_2 = "SELECT * FROM origen_ilegal_gangs"
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = 1
    L2_3 = #A0_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.skills
      L6_3 = L6_3(L7_3)
      L5_3.skills = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.grades
      L6_3 = L6_3(L7_3)
      L5_3.grades = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.players
      L6_3 = L6_3(L7_3)
      L5_3.players = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.missions
      L6_3 = L6_3(L7_3)
      L5_3.missions = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.vehicles
      L6_3 = L6_3(L7_3)
      L5_3.vehicles = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.territories
      L6_3 = L6_3(L7_3)
      L5_3.territories = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.metadata
      L6_3 = L6_3(L7_3)
      L5_3.metadata = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.discovered
      L6_3 = L6_3(L7_3)
      L5_3.discovered = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.stats
      L6_3 = L6_3(L7_3)
      L5_3.stats = L6_3
      L5_3 = CreateGang
      L6_3 = A0_3[L4_3]
      L5_3(L6_3)
    end
  end
  L0_2(L1_2, L2_2)
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 60000
    L0_2(L1_2)
    L0_2 = SaveGangs
    L0_2()
  end
end
L2_1(L3_1)
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = pairs
  L1_2 = L0_1
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = L5_2.update
    if L6_2 then
      L6_2 = L5_2.Functions
      L6_2 = L6_2.Save
      L6_2()
    end
  end
end
SaveGangs = L2_1
L2_1 = AddEventHandler
L3_1 = "txAdmin:events:serverShuttingDown"
function L4_1()
  local L0_2, L1_2
  L0_2 = SaveGangs
  L0_2()
end
L2_1(L3_1, L4_1)
L2_1 = AddEventHandler
L3_1 = "txAdmin:events:scheduledRestart"
function L4_1(A0_2)
  local L1_2
  L1_2 = SaveGangs
  L1_2()
end
L2_1(L3_1, L4_1)
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.id
  if not L1_2 then
    L1_2 = GenerateGangId
    L2_2 = A0_2.label
    L1_2 = L1_2(L2_2)
    A0_2.id = L1_2
  end
  L2_2 = A0_2.id
  L1_2 = L0_1
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = A0_2.id
    L1_2 = L0_1
    L1_2 = L1_2[L2_2]
    return L1_2
  end
  L1_2 = {}
  L1_2.Data = A0_2
  L2_2 = {}
  L1_2.Functions = L2_2
  L1_2.loading = true
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.label
  if not L3_2 then
    L3_2 = "Error al cargar el nombre"
  end
  L2_2.label = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.color
  if not L3_2 then
    L3_2 = "#ffffff"
  end
  L2_2.color = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.max_members
  if not L3_2 then
    L3_2 = Config
    L3_2 = L3_2.MaxMembersGang
    L3_2 = L3_2.max
  end
  L2_2.max_members = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.level
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.level = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.experience
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.experience = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.logo
  if not L3_2 then
    L3_2 = nil
  end
  L2_2.logo = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.focus
  if not L3_2 then
    L3_2 = nil
  end
  L2_2.focus = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.skills
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.skills = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.grades
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.grades = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.players
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.players = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.missions
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.missions = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.vehicles
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.vehicles = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.territories
  if not L3_2 or type(L3_2) ~= "table" then
    L3_2 = {}
  end
  L2_2.territories = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.metadata
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.metadata = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.discovered
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.discovered = L3_2
  L2_2 = L1_2.Data
  L3_2 = L1_2.Data
  L3_2 = L3_2.stats
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.stats = L3_2
  L2_2 = L1_2.Functions
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3
    L0_3 = debugPrint
    L1_3 = "Gang "
    L2_3 = L1_2.Data
    L2_3 = L2_3.id
    L3_3 = " saved"
    L1_3 = L1_3 .. L2_3 .. L3_3
    L0_3(L1_3)
    L0_3 = MySQL
    L0_3 = L0_3.update
    L1_3 = "UPDATE origen_ilegal_gangs SET label = ?, color = ?, max_members = ?, level = ?, experience = ?, logo = ?, focus = ?, skills = ?, grades = ?, players = ?, missions = ?, vehicles = ?, territories = ?, metadata = ?, discovered = ?, stats = ? WHERE id = ?"
    L2_3 = {}
    L3_3 = L1_2.Data
    L3_3 = L3_3.label
    L4_3 = L1_2.Data
    L4_3 = L4_3.color
    L5_3 = L1_2.Data
    L5_3 = L5_3.max_members
    L6_3 = L1_2.Data
    L6_3 = L6_3.level
    L7_3 = L1_2.Data
    L7_3 = L7_3.experience
    L8_3 = L1_2.Data
    L8_3 = L8_3.logo
    L9_3 = L1_2.Data
    L9_3 = L9_3.focus
    L10_3 = json
    L10_3 = L10_3.encode
    L11_3 = L1_2.Data
    L11_3 = L11_3.skills
    L10_3 = L10_3(L11_3)
    L11_3 = json
    L11_3 = L11_3.encode
    L12_3 = L1_2.Data
    L12_3 = L12_3.grades
    L11_3 = L11_3(L12_3)
    L12_3 = json
    L12_3 = L12_3.encode
    L13_3 = L1_2.Data
    L13_3 = L13_3.players
    L12_3 = L12_3(L13_3)
    L13_3 = json
    L13_3 = L13_3.encode
    L14_3 = L1_2.Data
    L14_3 = L14_3.missions
    L13_3 = L13_3(L14_3)
    L14_3 = json
    L14_3 = L14_3.encode
    L15_3 = L1_2.Data
    L15_3 = L15_3.vehicles
    L14_3 = L14_3(L15_3)
    L15_3 = json
    L15_3 = L15_3.encode
    L16_3 = L1_2.Data
    L16_3 = L16_3.territories
    L15_3 = L15_3(L16_3)
    L16_3 = json
    L16_3 = L16_3.encode
    L17_3 = L1_2.Data
    L17_3 = L17_3.metadata
    L16_3 = L16_3(L17_3)
    L17_3 = json
    L17_3 = L17_3.encode
    L18_3 = L1_2.Data
    L18_3 = L18_3.discovered
    L17_3 = L17_3(L18_3)
    L18_3 = json
    L18_3 = L18_3.encode
    L19_3 = L1_2.Data
    L19_3 = L19_3.stats
    L18_3 = L18_3(L19_3)
    L19_3 = L1_2.Data
    L19_3 = L19_3.id
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L2_3[3] = L5_3
    L2_3[4] = L6_3
    L2_3[5] = L7_3
    L2_3[6] = L8_3
    L2_3[7] = L9_3
    L2_3[8] = L10_3
    L2_3[9] = L11_3
    L2_3[10] = L12_3
    L2_3[11] = L13_3
    L2_3[12] = L14_3
    L2_3[13] = L15_3
    L2_3[14] = L16_3
    L2_3[15] = L17_3
    L2_3[16] = L18_3
    L2_3[17] = L19_3
    function L3_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4, L16_4, L17_4, L18_4, L19_4, L20_4, L21_4
      if 0 == A0_4 then
        L1_4 = MySQL
        L1_4 = L1_4.insert
        L2_4 = "INSERT INTO origen_ilegal_gangs (id, label, color, max_members, level, experience, logo, focus, skills, grades, players, missions, vehicles, territories, metadata, discovered, stats) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
        L3_4 = {}
        L4_4 = L1_2.Data
        L4_4 = L4_4.id
        L5_4 = L1_2.Data
        L5_4 = L5_4.label
        L6_4 = L1_2.Data
        L6_4 = L6_4.color
        L7_4 = L1_2.Data
        L7_4 = L7_4.max_members
        L8_4 = L1_2.Data
        L8_4 = L8_4.level
        L9_4 = L1_2.Data
        L9_4 = L9_4.experience
        L10_4 = L1_2.Data
        L10_4 = L10_4.logo
        L11_4 = L1_2.Data
        L11_4 = L11_4.focus
        L12_4 = json
        L12_4 = L12_4.encode
        L13_4 = L1_2.Data
        L13_4 = L13_4.skills
        L12_4 = L12_4(L13_4)
        L13_4 = json
        L13_4 = L13_4.encode
        L14_4 = L1_2.Data
        L14_4 = L14_4.grades
        L13_4 = L13_4(L14_4)
        L14_4 = json
        L14_4 = L14_4.encode
        L15_4 = L1_2.Data
        L15_4 = L15_4.players
        L14_4 = L14_4(L15_4)
        L15_4 = json
        L15_4 = L15_4.encode
        L16_4 = L1_2.Data
        L16_4 = L16_4.missions
        L15_4 = L15_4(L16_4)
        L16_4 = json
        L16_4 = L16_4.encode
        L17_4 = L1_2.Data
        L17_4 = L17_4.vehicles
        L16_4 = L16_4(L17_4)
        L17_4 = json
        L17_4 = L17_4.encode
        L18_4 = L1_2.Data
        L18_4 = L18_4.territories
        L17_4 = L17_4(L18_4)
        L18_4 = json
        L18_4 = L18_4.encode
        L19_4 = L1_2.Data
        L19_4 = L19_4.metadata
        L18_4 = L18_4(L19_4)
        L19_4 = json
        L19_4 = L19_4.encode
        L20_4 = L1_2.Data
        L20_4 = L20_4.discovered
        L19_4 = L19_4(L20_4)
        L20_4 = json
        L20_4 = L20_4.encode
        L21_4 = L1_2.Data
        L21_4 = L21_4.stats
        L20_4, L21_4 = L20_4(L21_4)
        L3_4[1] = L4_4
        L3_4[2] = L5_4
        L3_4[3] = L6_4
        L3_4[4] = L7_4
        L3_4[5] = L8_4
        L3_4[6] = L9_4
        L3_4[7] = L10_4
        L3_4[8] = L11_4
        L3_4[9] = L12_4
        L3_4[10] = L13_4
        L3_4[11] = L14_4
        L3_4[12] = L15_4
        L3_4[13] = L16_4
        L3_4[14] = L17_4
        L3_4[15] = L18_4
        L3_4[16] = L19_4
        L3_4[17] = L20_4
        L3_4[18] = L21_4
        L1_4(L2_4, L3_4)
        L1_4 = debugPrint
        L2_4 = "Gang "
        L3_4 = L1_2.Data
        L3_4 = L3_4.id
        L4_4 = " saved [INSERT]"
        L2_4 = L2_4 .. L3_4 .. L4_4
        L1_4(L2_4)
      else
        L1_4 = debugPrint
        L2_4 = "Gang "
        L3_4 = L1_2.Data
        L3_4 = L3_4.id
        L4_4 = " saved [UPDATE]"
        L2_4 = L2_4 .. L3_4 .. L4_4
        L1_4(L2_4)
      end
      L1_2.update = false
    end
    L0_3(L1_3, L2_3, L3_3)
  end
  L2_2.Save = L3_2
  L2_2 = L1_2.Functions
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = ipairs
    L1_3 = L1_2.Data
    L1_3 = L1_3.territories
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = ipairs
      L7_3 = L5_3.markers
      L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3)
      for L10_3, L11_3 in L6_3, L7_3, L8_3, L9_3 do
        L12_3 = GetLab
        L13_3 = L11_3.code
        L12_3 = L12_3(L13_3)
        if L12_3 then
          L13_3 = L12_3.Functions
          L13_3 = L13_3.Delete
          L13_3()
        end
      end
      L6_3 = ipairs
      L7_3 = L5_3.npcs
      L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3)
      for L10_3, L11_3 in L6_3, L7_3, L8_3, L9_3 do
        L12_3 = RemoveNPC
        L13_3 = L11_3.code
        L12_3(L13_3)
      end
    end
    L0_3 = L1_2.Data
    L0_3 = L0_3.id
    L1_3 = MySQL
    L1_3 = L1_3.query
    L2_3 = "DELETE FROM origen_ilegal_gangs WHERE id = @id"
    L3_3 = {}
    L3_3["@id"] = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = MySQL
    L1_3 = L1_3.query
    L2_3 = "DELETE FROM origen_ilegal_gangs_members WHERE gang_id = @gang_id"
    L3_3 = {}
    L3_3["@gang_id"] = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = MySQL
    L1_3 = L1_3.query
    L2_3 = "DELETE FROM origen_ilegal_garage WHERE gang_id = @gang_id"
    L3_3 = {}
    L3_3["@gang_id"] = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = ipairs
    L2_3 = L1_2.Data
    L2_3 = L2_3.players
    L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
    for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
      L7_3 = FW_GetPlayerFromCitizenid
      L8_3 = L6_3.citizenid
      L7_3 = L7_3(L8_3)
      if L7_3 then
        L8_3 = PlayerGangData
        L9_3 = L6_3.citizenid
        L8_3[L9_3] = nil
        L8_3 = TriggerClientEvent
        L9_3 = "origen_ilegal:client:OnGangUpdate"
        L10_3 = L7_3.PlayerData
        L10_3 = L10_3.source
        L11_3 = false
        L8_3(L9_3, L10_3, L11_3)
      end
    end
    L1_3 = L0_1
    L1_3[L0_3] = nil
  end
  L2_2.Delete = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_2.update = true
    L1_3 = Citizen
    L1_3 = L1_3.CreateThread
    function L2_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
      L0_4 = L1_2.updating
      if L0_4 then
        L0_4 = L1_2.updating
        if L0_4 > 1 then
          L0_4 = A0_3
          if not L0_4 then
            return
        end
      end
      else
        L0_4 = L1_2.updating
        if L0_4 then
          L0_4 = L1_2.updating
          if 1 == L0_4 then
            L0_4 = A0_3
            if not L0_4 then
              L1_2.updating = 2
              while true do
                L0_4 = L1_2.updating
                if 2 ~= L0_4 then
                  break
                end
                L0_4 = Citizen
                L0_4 = L0_4.Wait
                L1_4 = 100
                L0_4(L1_4)
              end
          end
        end
        else
          L0_4 = A0_3
          if not L0_4 then
            L1_2.updating = 1
          end
        end
      end
      L0_4 = 1
      L1_4 = L1_2.Data
      L1_4 = L1_4.players
      L1_4 = #L1_4
      L2_4 = 1
      for L3_4 = L0_4, L1_4, L2_4 do
        L4_4 = FW_GetPlayerFromCitizenid
        L5_4 = L1_2.Data
        L5_4 = L5_4.players
        L5_4 = L5_4[L3_4]
        L5_4 = L5_4.citizenid
        L4_4 = L4_4(L5_4)
        if L4_4 then
          L5_4 = TriggerClientEvent
          L6_4 = "origen_ilegal:client:OnGangUpdate"
          L7_4 = L4_4.PlayerData
          L7_4 = L7_4.source
          L8_4 = L1_2.Data
          L5_4(L6_4, L7_4, L8_4)
        end
      end
      L0_4 = Citizen
      L0_4 = L0_4.Wait
      L1_4 = 1000
      L0_4(L1_4)
      L1_2.updating = 0
    end
    L1_3(L2_3)
  end
  L2_2.Update = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    if A0_3 then
      L1_3 = L1_2.Data
      L1_3 = L1_3.metadata
      L1_3 = L1_3.LabelChanged
      if not L1_3 then
        L1_3 = L1_2.Data
        L1_3 = L1_3.metadata
        L1_3.LabelChanged = true
        L1_3 = L1_2.Data
        L1_3.label = A0_3
        L1_3 = L1_2.Functions
        L1_3 = L1_3.Update
        L1_3()
        L1_3 = true
        return L1_3
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.ChangeLabel = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    if A0_3 then
      L1_3 = L1_2.Data
      L1_3 = L1_3.metadata
      L1_3 = L1_3.ColorChanged
      if not L1_3 then
        L1_3 = L1_2.Data
        L1_3 = L1_3.metadata
        L1_3.ColorChanged = true
        L1_3 = L1_2.Data
        L1_3.color = A0_3
        L1_3 = L1_2.Functions
        L1_3 = L1_3.Update
        L1_3()
        L1_3 = true
        return L1_3
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.ChangeColor = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    L1_3 = L1_2.Data
    L1_3.logo = A0_3
    L1_3 = L1_2.Functions
    L1_3 = L1_3.Update
    L1_3()
    L1_3 = true
    return L1_3
  end
  L2_2.ChangeLogo = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    L1_3 = L1_2.Data
    L1_3.focus = A0_3
    L1_3 = L1_2.Functions
    L1_3 = L1_3.Update
    L1_3()
    L1_3 = true
    return L1_3
  end
  L2_2.ChangeFocus = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3
    if A0_3 and A1_3 then
      L2_3 = L1_2.Data
      L2_3 = L2_3.metadata
      L2_3[A0_3] = A1_3
      L2_3 = L1_2.Functions
      L2_3 = L2_3.Update
      L2_3()
      L2_3 = true
      return L2_3
    end
    L2_3 = false
    return L2_3
  end
  L2_2.SetMetaData = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    if A0_3 then
      L1_3 = L1_2.Data
      L1_3.max_members = A0_3
      L1_3 = L1_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    end
    L1_3 = false
    return L1_3
  end
  L2_2.SetMaxMembers = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3
    if A0_3 then
      L1_3 = L1_2.Data
      L2_3 = L1_2.Data
      L2_3 = L2_3.max_members
      L2_3 = L2_3 + A0_3
      L1_3.max_members = L2_3
      L1_3 = L1_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    end
    L1_3 = false
    return L1_3
  end
  L2_2.AddMaxMembers = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    if A0_3 then
      L1_3 = L1_2.Data
      L2_3 = L1_2.Data
      L2_3 = L2_3.level
      L2_3 = L2_3 + A0_3
      L1_3.level = L2_3
      L1_3 = L1_2.Functions
      L1_3 = L1_3.TriggerClientEvent
      L2_3 = "origen_ilegal:ShowNotification"
      L3_3 = Lang
      L4_3 = Config
      L4_3 = L4_3.Locales
      L3_3 = L3_3[L4_3]
      L3_3 = L3_3.notifications
      L3_3 = L3_3.level_up
      L4_3 = L3_3
      L3_3 = L3_3.format
      L5_3 = L1_2.Data
      L5_3 = L5_3.level
      L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
      L1_3(L2_3, L3_3, L4_3, L5_3)
      L1_3 = L1_2.Functions
      L1_3 = L1_3.Update
      L1_3()
      L1_3 = true
      return L1_3
    end
    L1_3 = false
    return L1_3
  end
  L2_2.AddLevel = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = debugPrint
    L3_3 = "Functions AddExperience: "
    L4_3 = A0_3
    L5_3 = " "
    L6_3 = tostring
    L7_3 = A1_3
    L6_3 = L6_3(L7_3)
    L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
    L2_3(L3_3)
    L2_3 = tonumber
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    A0_3 = L2_3
    if A0_3 then
      if not A1_3 then
        L2_3 = L1_2.Data
        L3_3 = L1_2.Data
        L3_3 = L3_3.experience
        L3_3 = L3_3 + A0_3
        L2_3.experience = L3_3
        while true do
          L2_3 = L1_2.Data
          L2_3 = L2_3.experience
          L3_3 = L1_2.Data
          L3_3 = L3_3.level
          L3_3 = L3_3 + 1
          L4_3 = Config
          L4_3 = L4_3.Gangs
          L4_3 = L4_3.LevelFactor
          L3_3 = L3_3 * L4_3
          if not (L2_3 >= L3_3) then
            break
          end
          L2_3 = L1_2.Data
          L3_3 = L1_2.Data
          L3_3 = L3_3.experience
          L4_3 = L1_2.Data
          L4_3 = L4_3.level
          L4_3 = L4_3 + 1
          L5_3 = Config
          L5_3 = L5_3.Gangs
          L5_3 = L5_3.LevelFactor
          L4_3 = L4_3 * L5_3
          L3_3 = L3_3 - L4_3
          L2_3.experience = L3_3
          L2_3 = L1_2.Data
          L3_3 = L1_2.Data
          L3_3 = L3_3.level
          L3_3 = L3_3 + 1
          L2_3.level = L3_3
          L2_3 = L1_2.Functions
          L2_3 = L2_3.TriggerClientEvent
          L3_3 = "origen_ilegal:ShowNotification"
          L4_3 = Lang
          L5_3 = Config
          L5_3 = L5_3.Locales
          L4_3 = L4_3[L5_3]
          L4_3 = L4_3.notifications
          L4_3 = L4_3.level_up
          L5_3 = L4_3
          L4_3 = L4_3.format
          L6_3 = L1_2.Data
          L6_3 = L6_3.level
          L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3, L6_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
          L2_3 = Citizen
          L2_3 = L2_3.Wait
          L3_3 = 10
          L2_3(L3_3)
        end
        L2_3 = L1_2.Functions
        L2_3 = L2_3.Update
        L2_3()
        L2_3 = true
        return L2_3
      else
        L2_3 = L1_2.Data
        L2_3 = L2_3.skills
        L2_3 = L2_3[A1_3]
        if L2_3 then
          L2_3 = L1_2.Data
          L2_3 = L2_3.skills
          L2_3 = L2_3[A1_3]
          L3_3 = L1_2.Data
          L3_3 = L3_3.skills
          L3_3 = L3_3[A1_3]
          L3_3 = L3_3.experience
          L3_3 = L3_3 + A0_3
          L2_3.experience = L3_3
        else
          L2_3 = L1_2.Data
          L2_3 = L2_3.skills
          L3_3 = {}
          L3_3.level = 0
          L3_3.experience = A0_3
          L2_3[A1_3] = L3_3
          L2_3 = true
          return L2_3
        end
        while true do
          L2_3 = L1_2.Data
          L2_3 = L2_3.skills
          L2_3 = L2_3[A1_3]
          L2_3 = L2_3.experience
          L3_3 = L1_2.Data
          L3_3 = L3_3.skills
          L3_3 = L3_3[A1_3]
          L3_3 = L3_3.level
          L3_3 = L3_3 + 1
          L4_3 = Config
          L4_3 = L4_3.Gangs
          L4_3 = L4_3.LevelFactor
          L3_3 = L3_3 * L4_3
          if not (L2_3 >= L3_3) then
            break
          end
          L2_3 = L1_2.Data
          L2_3 = L2_3.skills
          L2_3 = L2_3[A1_3]
          L3_3 = L1_2.Data
          L3_3 = L3_3.skills
          L3_3 = L3_3[A1_3]
          L3_3 = L3_3.experience
          L4_3 = L1_2.Data
          L4_3 = L4_3.skills
          L4_3 = L4_3[A1_3]
          L4_3 = L4_3.level
          L4_3 = L4_3 + 1
          L5_3 = Config
          L5_3 = L5_3.Gangs
          L5_3 = L5_3.LevelFactor
          L4_3 = L4_3 * L5_3
          L3_3 = L3_3 - L4_3
          L2_3.experience = L3_3
          L2_3 = L1_2.Data
          L2_3 = L2_3.skills
          L2_3 = L2_3[A1_3]
          L3_3 = L1_2.Data
          L3_3 = L3_3.skills
          L3_3 = L3_3[A1_3]
          L3_3 = L3_3.level
          L3_3 = L3_3 + 1
          L2_3.level = L3_3
          L2_3 = L1_2.Functions
          L2_3 = L2_3.TriggerClientEvent
          L3_3 = "origen_ilegal:ShowNotification"
          L4_3 = Lang
          L5_3 = Config
          L5_3 = L5_3.Locales
          L4_3 = L4_3[L5_3]
          L4_3 = L4_3.notifications
          L4_3 = L4_3.skill_level_up
          L5_3 = L4_3
          L4_3 = L4_3.format
          L6_3 = L1_2.Data
          L6_3 = L6_3.skills
          L6_3 = L6_3[A1_3]
          L6_3 = L6_3.level
          L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3, L6_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
          L2_3 = L1_2.Functions
          L2_3 = L2_3.AddExperience
          L3_3 = 150
          L2_3(L3_3)
          L2_3 = Citizen
          L2_3 = L2_3.Wait
          L3_3 = 10
          L2_3(L3_3)
        end
        L2_3 = L1_2.Functions
        L2_3 = L2_3.Update
        L2_3()
        L2_3 = true
        return L2_3
      end
    end
    L2_3 = false
    return L2_3
  end
  L2_2.AddExperience = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = os
    L1_3 = L1_3.time
    L1_3 = L1_3()
    L2_3 = math
    L2_3 = L2_3.random
    L3_3 = 1000
    L4_3 = 9999
    L2_3 = L2_3(L3_3, L4_3)
    L1_3 = L1_3 .. L2_3
    A0_3.id = L1_3
    L1_3 = A0_3.todo
    if not L1_3 then
      L1_3 = 1
    end
    A0_3.todo = L1_3
    L1_3 = A0_3.done
    if not L1_3 then
      L1_3 = 0
    end
    A0_3.done = L1_3
    L1_3 = A0_3.rewards
    if not L1_3 then
      L1_3 = {}
    end
    A0_3.rewards = L1_3
    L1_3 = table
    L1_3 = L1_3.insert
    L2_3 = L1_2.Data
    L2_3 = L2_3.missions
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
    L1_3 = L1_2.Functions
    L1_3 = L1_3.Update
    L1_3()
    L1_3 = true
    return L1_3
  end
  L2_2.AddMission = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = 1
    L2_3 = L1_2.Data
    L2_3 = L2_3.missions
    L2_3 = #L2_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L1_2.Data
      L5_3 = L5_3.missions
      L5_3 = L5_3[L4_3]
      L5_3 = L5_3.id
      if L5_3 == A0_3 then
        L5_3 = table
        L5_3 = L5_3.remove
        L6_3 = L1_2.Data
        L6_3 = L6_3.missions
        L7_3 = L4_3
        L5_3(L6_3, L7_3)
        L5_3 = L1_2.Functions
        L5_3 = L5_3.Update
        L5_3()
        L5_3 = true
        return L5_3
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.RemoveMission = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = 1
    L3_3 = L1_2.Data
    L3_3 = L3_3.missions
    L3_3 = #L3_3
    L4_3 = 1
    for L5_3 = L2_3, L3_3, L4_3 do
      L6_3 = L1_2.Data
      L6_3 = L6_3.missions
      L6_3 = L6_3[L5_3]
      L6_3 = L6_3.id
      if L6_3 == A0_3 then
        L6_3 = L1_2.Data
        L6_3 = L6_3.missions
        L6_3 = L6_3[L5_3]
        L7_3 = L1_2.Data
        L7_3 = L7_3.missions
        L7_3 = L7_3[L5_3]
        L7_3 = L7_3.done
        L7_3 = L7_3 + A1_3
        L6_3.done = L7_3
        L6_3 = L1_2.Data
        L6_3 = L6_3.missions
        L6_3 = L6_3[L5_3]
        L6_3 = L6_3.done
        L7_3 = L1_2.Data
        L7_3 = L7_3.missions
        L7_3 = L7_3[L5_3]
        L7_3 = L7_3.todo
        if L6_3 >= L7_3 then
          L6_3 = L1_2.Data
          L6_3 = L6_3.missions
          L6_3 = L6_3[L5_3]
          L7_3 = L1_2.Data
          L7_3 = L7_3.missions
          L7_3 = L7_3[L5_3]
          L7_3 = L7_3.todo
          L6_3.done = L7_3
        end
        L6_3 = L1_2.Functions
        L6_3 = L6_3.Update
        L6_3()
        L6_3 = true
        return L6_3
      end
    end
    L2_3 = false
    return L2_3
  end
  L2_2.UpdateMission = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L3_3 = FW_GetPlayerFromCitizenid
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L4_3 = Config
      L4_3 = L4_3.MaxMembersGang
      L4_3 = L4_3.enable
      if L4_3 then
        L4_3 = L1_2.Data
        L4_3 = L4_3.players
        L4_3 = #L4_3
        L5_3 = tonumber
        L6_3 = L1_2.Data
        L6_3 = L6_3.max_members
        L5_3 = L5_3(L6_3)
        if L4_3 >= L5_3 then
          L5_3 = TriggerClientEvent
          L6_3 = "origen_ilegal:ShowNotification"
          L7_3 = L3_3.PlayerData
          L7_3 = L7_3.source
          L8_3 = Lang
          L9_3 = Config
          L9_3 = L9_3.Locales
          L8_3 = L8_3[L9_3]
          L8_3 = L8_3.notifications
          L8_3 = L8_3.gang_full
          L5_3(L6_3, L7_3, L8_3)
          L5_3 = debugPrint
          L6_3 = "Gang "
          L7_3 = L1_2.Data
          L7_3 = L7_3.id
          L8_3 = " is full, max members: "
          L9_3 = L1_2.Data
          L9_3 = L9_3.max_members
          L6_3 = L6_3 .. L7_3 .. L8_3 .. L9_3
          L5_3(L6_3)
          L5_3 = false
          return L5_3
        end
      end
      L4_3 = PlayerGangData
      L4_3 = L4_3[A0_3]
      if L4_3 then
        L4_3 = PlayerGangData
        L4_3 = L4_3[A0_3]
        L4_3 = L4_3.gang_id
        L5_3 = L1_2.Data
        L5_3 = L5_3.id
        if L4_3 == L5_3 then
          L4_3 = L1_2.Functions
          L4_3 = L4_3.RemovePlayer
          L5_3 = A0_3
          L6_3 = true
          L4_3(L5_3, L6_3)
        else
          L4_3 = PlayerGangData
          L4_3 = L4_3[A0_3]
          if L4_3 then
            L4_3 = GetGang
            L5_3 = PlayerGangData
            L5_3 = L5_3[A0_3]
            L5_3 = L5_3.gang_id
            L4_3 = L4_3(L5_3)
            if L4_3 then
              L5_3 = L4_3.Functions
              L5_3 = L5_3.RemovePlayer
              L6_3 = A0_3
              L5_3(L6_3)
            end
          end
        end
      end
      L4_3 = PlayerGangData
      L5_3 = {}
      L5_3.citizenid = A0_3
      L6_3 = L1_2.Data
      L6_3 = L6_3.id
      L5_3.gang_id = L6_3
      L5_3.grade = A2_3
      L4_3[A0_3] = L5_3
      L4_3 = MySQL
      L4_3 = L4_3.insert
      L4_3 = L4_3.await
      L5_3 = "INSERT INTO origen_ilegal_gangs_members (citizenid, gang_id, grade) VALUES (@citizenid, @gang_id, @grade) ON DUPLICATE KEY UPDATE gang_id = @gang_id, grade = @grade"
      L6_3 = {}
      L6_3["@citizenid"] = A0_3
      L7_3 = L1_2.Data
      L7_3 = L7_3.id
      L6_3["@gang_id"] = L7_3
      L6_3["@grade"] = A2_3
      L4_3(L5_3, L6_3)
      L4_3 = table
      L4_3 = L4_3.insert
      L5_3 = L1_2.Data
      L5_3 = L5_3.players
      L6_3 = {}
      L6_3.citizenid = A0_3
      L6_3.name = A1_3
      L6_3.grade = A2_3
      L7_3 = L3_3.PlayerData
      L7_3 = L7_3.charinfo
      L7_3 = L7_3.phone
      L6_3.phone = L7_3
      L4_3(L5_3, L6_3)
      L4_3 = table
      L4_3 = L4_3.sort
      L5_3 = L1_2.Data
      L5_3 = L5_3.players
      function L6_3(A0_4, A1_4)
        local L2_4, L3_4
        L2_4 = A0_4.grade
        L3_4 = A1_4.grade
        L2_4 = L2_4 < L3_4
        return L2_4
      end
      L4_3(L5_3, L6_3)
      L4_3 = L1_2.Functions
      L4_3 = L4_3.Update
      L4_3()
      L4_3 = true
      return L4_3
    end
    L4_3 = false
    return L4_3
  end
  L2_2.AddPlayer = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L2_3 = L1_2.Data
    L2_3 = L2_3.players
    if L2_3 then
      L2_3 = 1
      L3_3 = L1_2.Data
      L3_3 = L3_3.players
      L3_3 = #L3_3
      L4_3 = 1
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = L1_2.Data
        L6_3 = L6_3.players
        L6_3 = L6_3[L5_3]
        L6_3 = L6_3.citizenid
        if L6_3 == A0_3 then
          L6_3 = table
          L6_3 = L6_3.remove
          L7_3 = L1_2.Data
          L7_3 = L7_3.players
          L8_3 = L5_3
          L6_3(L7_3, L8_3)
          if not A1_3 then
            L6_3 = FW_GetPlayerFromCitizenid
            L7_3 = A0_3
            L6_3 = L6_3(L7_3)
            if L6_3 then
              L7_3 = MySQL
              L7_3 = L7_3.query
              L7_3 = L7_3.await
              L8_3 = "DELETE FROM origen_ilegal_gangs_members WHERE citizenid = @citizenid"
              L9_3 = {}
              L9_3["@citizenid"] = A0_3
              L7_3(L8_3, L9_3)
              L7_3 = PlayerGangData
              L7_3[A0_3] = nil
              L7_3 = TriggerClientEvent
              L8_3 = "origen_ilegal:client:OnGangUpdate"
              L9_3 = L6_3.PlayerData
              L9_3 = L9_3.source
              L10_3 = false
              L7_3(L8_3, L9_3, L10_3)
            end
          end
          L6_3 = L1_2.Functions
          L6_3 = L6_3.Update
          L6_3()
          L6_3 = true
          return L6_3
        end
      end
    end
    L2_3 = false
    return L2_3
  end
  L2_2.RemovePlayer = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L1_2.Data
    L2_3 = L2_3.players
    if L2_3 then
      L2_3 = 1
      L3_3 = L1_2.Data
      L3_3 = L3_3.players
      L3_3 = #L3_3
      L4_3 = 1
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = L1_2.Data
        L6_3 = L6_3.players
        L6_3 = L6_3[L5_3]
        L6_3 = L6_3.citizenid
        if L6_3 == A0_3 then
          L6_3 = L1_2.Data
          L6_3 = L6_3.players
          L6_3 = L6_3[L5_3]
          L6_3.grade = A1_3
          L6_3 = L1_2.Functions
          L6_3 = L6_3.Update
          L6_3()
          L6_3 = true
          return L6_3
        end
      end
    end
    L2_3 = false
    return L2_3
  end
  L2_2.ModifyPlayer = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L1_2.Data
    L2_3 = L2_3.grades
    L2_3 = L2_3[A1_3]
    if L2_3 then
      L2_3 = FW_GetPlayerFromCitizenid
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L3_3 = TriggerClientEvent
        L4_3 = "origen_ilegal:client:InvitePlayer"
        L5_3 = L2_3.PlayerData
        L5_3 = L5_3.source
        L6_3 = {}
        L7_3 = L1_2.Data
        L7_3 = L7_3.id
        L6_3.id = L7_3
        L7_3 = L1_2.Data
        L7_3 = L7_3.label
        L6_3.label = L7_3
        L6_3.grade = A1_3
        L7_3 = L1_2.Data
        L7_3 = L7_3.grades
        L7_3 = L7_3[A1_3]
        L7_3 = L7_3.label
        L6_3.gradelabel = L7_3
        L3_3(L4_3, L5_3, L6_3)
        L3_3 = true
        return L3_3
      end
    end
    L2_3 = false
    return L2_3
  end
  L2_2.InvitePlayer = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = L1_2.Data
    L1_3 = L1_3.players
    if L1_3 then
      L1_3 = 1
      L2_3 = L1_2.Data
      L2_3 = L2_3.players
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = L1_2.Data
        L5_3 = L5_3.players
        L5_3 = L5_3[L4_3]
        L5_3 = L5_3.citizenid
        if L5_3 == A0_3 then
          L5_3 = L1_2.Data
          L5_3 = L5_3.players
          L5_3 = L5_3[L4_3]
          return L5_3
        end
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.GetPlayer = L3_2
  L2_2 = L1_2.Functions
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = {}
    L1_3 = 1
    L2_3 = L1_2.Data
    L2_3 = L2_3.players
    L2_3 = #L2_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = FW_GetPlayerFromCitizenid
      L6_3 = L1_2.Data
      L6_3 = L6_3.players
      L6_3 = L6_3[L4_3]
      L6_3 = L6_3.citizenid
      L5_3 = L5_3(L6_3)
      if L5_3 then
        L6_3 = table
        L6_3 = L6_3.insert
        L7_3 = L0_3
        L8_3 = {}
        L9_3 = L1_2.Data
        L9_3 = L9_3.players
        L9_3 = L9_3[L4_3]
        L9_3 = L9_3.citizenid
        L8_3.citizenid = L9_3
        L9_3 = L1_2.Data
        L9_3 = L9_3.players
        L9_3 = L9_3[L4_3]
        L9_3 = L9_3.name
        L8_3.name = L9_3
        L9_3 = L1_2.Data
        L9_3 = L9_3.players
        L9_3 = L9_3[L4_3]
        L9_3 = L9_3.grade
        L8_3.grade = L9_3
        L9_3 = L1_2.Data
        L9_3 = L9_3.players
        L9_3 = L9_3[L4_3]
        L9_3 = L9_3.phone
        L8_3.phone = L9_3
        L9_3 = L5_3.PlayerData
        L9_3 = L9_3.source
        L8_3.source = L9_3
        L6_3(L7_3, L8_3)
      end
    end
    return L0_3
  end
  L2_2.GetConnectedPlayers = L3_2
  L2_2 = L1_2.Functions
  function L3_2()
    local L0_3, L1_3
    L0_3 = L1_2.Data
    L0_3 = L0_3.players
    return L0_3
  end
  L2_2.GetAllPlayers = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.coords
    if L1_3 then
      L1_3 = {}
      L2_3 = A0_3.coords
      L2_3 = L2_3.x
      L1_3.x = L2_3
      L2_3 = A0_3.coords
      L2_3 = L2_3.y
      L1_3.y = L2_3
      L2_3 = A0_3.coords
      L2_3 = L2_3.z
      L1_3.z = L2_3
      A0_3.coords = L1_3
      L1_3 = A0_3.code
      if not L1_3 then
        L1_3 = os
        L1_3 = L1_3.time
        L1_3 = L1_3()
        L2_3 = math
        L2_3 = L2_3.random
        L3_3 = 100
        L4_3 = 999
        L2_3 = L2_3(L3_3, L4_3)
        L1_3 = L1_3 .. L2_3
        A0_3.code = L1_3
      end
      L1_3 = A0_3.npcs
      if not L1_3 then
        L1_3 = {}
        A0_3.npcs = L1_3
      end
      L1_3 = A0_3.markers
      if not L1_3 then
        L1_3 = {}
        A0_3.markers = L1_3
      end
      L1_3 = table
      L1_3 = L1_3.insert
      L2_3 = L1_2.Data
      L2_3 = L2_3.territories
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
      L1_3 = A0_3.npcs
      if L1_3 then
        L1_3 = L1_2.Functions
        L1_3 = L1_3.SetupNPCs
        L2_3 = A0_3.npcs
        L1_3(L2_3)
      end
      L1_3 = L1_2.Functions
      L1_3 = L1_3.Save
      L1_3()
      L1_3 = true
      return L1_3
    end
    L1_3 = false
    return L1_3
  end
  L2_2.CreateTerritory = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = L1_2.Data
    L1_3 = L1_3.territories
    if L1_3 then
      L1_3 = 1
      L2_3 = L1_2.Data
      L2_3 = L2_3.territories
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = L1_2.Data
        L5_3 = L5_3.territories
        L5_3 = L5_3[L4_3]
        L5_3 = L5_3.code
        if L5_3 == A0_3 then
          L5_3 = table
          L5_3 = L5_3.remove
          L6_3 = L1_2.Data
          L6_3 = L6_3.territories
          L7_3 = L4_3
          L5_3(L6_3, L7_3)
          L5_3 = CheckDiscovereds
          L6_3 = A0_3
          L5_3(L6_3)
          L5_3 = L1_2.Functions
          L5_3 = L5_3.Update
          L5_3()
          L5_3 = L1_2.Functions
          L5_3 = L5_3.Save
          L5_3()
          L5_3 = true
          return L5_3
        end
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.RemoveTerritory = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = L1_2.Data
    L1_3 = L1_3.territories
    if L1_3 then
      L1_3 = 1
      L2_3 = L1_2.Data
      L2_3 = L2_3.territories
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = L1_2.Data
        L5_3 = L5_3.territories
        L5_3 = L5_3[L4_3]
        L5_3 = L5_3.code
        if L5_3 == A0_3 then
          L5_3 = L1_2.Data
          L5_3 = L5_3.territories
          L5_3 = L5_3[L4_3]
          return L5_3
        end
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.GetTerritory = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = L1_2.Data
    L1_3 = L1_3.territories
    if L1_3 then
      L1_3 = 1
      L2_3 = L1_2.Data
      L2_3 = L2_3.territories
      L2_3 = #L2_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = vector3
        L6_3 = L1_2.Data
        L6_3 = L6_3.territories
        L6_3 = L6_3[L4_3]
        L6_3 = L6_3.coords
        L6_3 = L6_3.x
        L7_3 = L1_2.Data
        L7_3 = L7_3.territories
        L7_3 = L7_3[L4_3]
        L7_3 = L7_3.coords
        L7_3 = L7_3.y
        L8_3 = L1_2.Data
        L8_3 = L8_3.territories
        L8_3 = L8_3[L4_3]
        L8_3 = L8_3.coords
        L8_3 = L8_3.z
        L5_3 = L5_3(L6_3, L7_3, L8_3)
        L5_3 = L5_3 - A0_3
        L5_3 = #L5_3
        if L5_3 < 10 then
          L5_3 = L1_2.Data
          L5_3 = L5_3.territories
          L5_3 = L5_3[L4_3]
          return L5_3
        end
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.GetTerritoryByCoords = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L1_2.Functions
    L2_3 = L2_3.GetTerritory
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = A1_3.x
      if L3_3 then
        L3_3 = A1_3.y
        if L3_3 then
          L3_3 = A1_3.z
          if L3_3 then
            L3_3 = A1_3.w
            if L3_3 then
              L3_3 = A1_3.type
              if L3_3 then
                L3_3 = A1_3.code
                if not L3_3 then
                  L3_3 = os
                  L3_3 = L3_3.time
                  L3_3 = L3_3()
                  L4_3 = math
                  L4_3 = L4_3.random
                  L5_3 = 100
                  L6_3 = 999
                  L4_3 = L4_3(L5_3, L6_3)
                  L3_3 = L3_3 .. L4_3
                  A1_3.code = L3_3
                end
                L3_3 = A1_3.type
                if "garage" == L3_3 then
                  A1_3.upgrade = 1
                end
                L3_3 = table
                L3_3 = L3_3.insert
                L4_3 = L2_3.markers
                L5_3 = A1_3
                L3_3(L4_3, L5_3)
                L3_3 = Config
                L3_3 = L3_3.Labs
                L4_3 = A1_3.type
                L3_3 = L3_3[L4_3]
                if L3_3 then
                  L3_3 = L1_2.Functions
                  L3_3 = L3_3.RemoveOtherLabs
                  L4_3 = A1_3.type
                  L5_3 = A0_3
                  L3_3(L4_3, L5_3)
                end
                L3_3 = debugPrint
                L4_3 = "Update territory marker"
                L3_3(L4_3)
                L3_3 = L1_2.Functions
                L3_3 = L3_3.Update
                L3_3()
                L3_3 = true
                return L3_3
              end
            end
          end
        end
      end
    end
    L3_3 = false
    return L3_3
  end
  L2_2.AddTerritoryMarker = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L2_3 = L1_2.Data
    L2_3 = L2_3.territories
    if not L2_3 then
      return
    end
    L2_3 = L1_2.Data
    L2_3 = L2_3.territories
    L2_3 = #L2_3
    L3_3 = 1
    L4_3 = -1
    for L5_3 = L2_3, L3_3, L4_3 do
      L6_3 = L1_2.Data
      L6_3 = L6_3.territories
      L6_3 = L6_3[L5_3]
      L6_3 = L6_3.markers
      if L6_3 then
        L6_3 = L1_2.Data
        L6_3 = L6_3.territories
        L6_3 = L6_3[L5_3]
        L6_3 = L6_3.markers
        L6_3 = #L6_3
        L7_3 = 1
        L8_3 = -1
        for L9_3 = L6_3, L7_3, L8_3 do
          L10_3 = L1_2.Data
          L10_3 = L10_3.territories
          L10_3 = L10_3[L5_3]
          L10_3 = L10_3.markers
          L10_3 = L10_3[L9_3]
          L11_3 = L10_3.type
          if "weed" ~= L11_3 then
            L11_3 = L10_3.type
            if "meth" ~= L11_3 then
              L11_3 = L10_3.type
              if "coke" ~= L11_3 then
                L11_3 = L10_3.type
                if "bunker" ~= L11_3 then
                  goto lbl_106
                  ::lbl_106::
                end
              end
            end
          end
          L11_3 = L1_2.Data
          L11_3 = L11_3.territories
          L11_3 = L11_3[L5_3]
          L11_3 = L11_3.code
          if L11_3 == A1_3 then
            L11_3 = Config
            L11_3 = L11_3.DeleteOldLabInZone
            if L11_3 then
              L11_3 = L1_2.Data
              L11_3 = L11_3.territories
              L11_3 = L11_3[L5_3]
              L11_3 = L11_3.code
              if L11_3 == A1_3 then
                L11_3 = L10_3.type
                if L11_3 ~= A0_3 then
                  L11_3 = table
                  L11_3 = L11_3.remove
                  L12_3 = L1_2.Data
                  L12_3 = L12_3.territories
                  L12_3 = L12_3[L5_3]
                  L12_3 = L12_3.markers
                  L13_3 = L9_3
                  L11_3(L12_3, L13_3)
                  L11_3 = GetLab
                  L12_3 = L10_3.code
                  L11_3 = L11_3(L12_3)
                  if L11_3 then
                    L12_3 = L11_3.Functions
                    L12_3 = L12_3.Delete
                    L12_3()
                  end
                end
              end
            end
            L11_3 = L10_3.type
            if L11_3 ~= A0_3 then
              if A1_3 then
                L11_3 = L1_2.Data
                L11_3 = L11_3.territories
                L11_3 = L11_3[L5_3]
                L11_3 = L11_3.code
                if L11_3 == A1_3 then
                  goto lbl_135
                end
              end
              L11_3 = table
              L11_3 = L11_3.remove
              L12_3 = L1_2.Data
              L12_3 = L12_3.territories
              L12_3 = L12_3[L5_3]
              L12_3 = L12_3.markers
              L13_3 = L9_3
              L11_3(L12_3, L13_3)
              L11_3 = GetLab
              L12_3 = L10_3.code
              L11_3 = L11_3(L12_3)
              if L11_3 then
                L12_3 = L11_3.Functions
                L12_3 = L12_3.Delete
                L12_3()
                goto lbl_135
                ::lbl_106::
                L11_3 = Config
                L11_3 = L11_3.Labs
                L12_3 = L10_3.type
                L11_3 = L11_3[L12_3]
                if L11_3 then
                  L11_3 = L10_3.type
                  if L11_3 ~= A0_3 then
                    L11_3 = table
                    L11_3 = L11_3.remove
                    L12_3 = L1_2.Data
                    L12_3 = L12_3.territories
                    L12_3 = L12_3[L5_3]
                    L12_3 = L12_3.markers
                    L13_3 = L9_3
                    L11_3(L12_3, L13_3)
                    L11_3 = L1_2.Functions
                    L11_3 = L11_3.RemoveOtherLabs
                    L12_3 = A0_3
                    L11_3(L12_3)
                    L11_3 = GetLab
                    L12_3 = L10_3.code
                    L11_3 = L11_3(L12_3)
                    if L11_3 then
                      L12_3 = L11_3.Functions
                      L12_3 = L12_3.Delete
                      L12_3()
                    end
                  end
                end
              end
            end
          end
          ::lbl_135::
        end
      end
    end
  end
  L2_2.RemoveOtherLabs = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L3_3 = L1_2.Functions
    L3_3 = L3_3.GetTerritory
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L4_3 = L3_3.markers
      if L4_3 then
        L4_3 = 1
        L5_3 = L3_3.markers
        L5_3 = #L5_3
        L6_3 = 1
        for L7_3 = L4_3, L5_3, L6_3 do
          L8_3 = L3_3.markers
          L8_3 = L8_3[L7_3]
          L8_3 = L8_3.code
          if L8_3 == A1_3 then
            L8_3 = L3_3.markers
            L8_3 = L8_3[L7_3]
            L9_3 = A2_3.x
            L8_3.x = L9_3
            L8_3 = L3_3.markers
            L8_3 = L8_3[L7_3]
            L9_3 = A2_3.y
            L8_3.y = L9_3
            L8_3 = L3_3.markers
            L8_3 = L8_3[L7_3]
            L9_3 = A2_3.z
            L8_3.z = L9_3
            L8_3 = L3_3.markers
            L8_3 = L8_3[L7_3]
            L9_3 = A2_3.w
            L8_3.w = L9_3
            L8_3 = L1_2.Functions
            L8_3 = L8_3.Update
            L8_3()
            L8_3 = true
            return L8_3
          end
        end
      end
    end
    L4_3 = false
    return L4_3
  end
  L2_2.UpdateTerritoryMarker = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L1_2.Functions
    L2_3 = L2_3.GetTerritory
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = A1_3.coords
      if L3_3 then
        L3_3 = A1_3.model
        if L3_3 then
          L3_3 = A1_3.code
          if not L3_3 then
            L3_3 = os
            L3_3 = L3_3.time
            L3_3 = L3_3()
            L4_3 = math
            L4_3 = L4_3.random
            L5_3 = 100
            L6_3 = 999
            L4_3 = L4_3(L5_3, L6_3)
            L3_3 = L3_3 .. L4_3
            A1_3.code = L3_3
          end
          L3_3 = A1_3.clothing
          if not L3_3 then
            L3_3 = {}
            A1_3.clothing = L3_3
          end
          L3_3 = table
          L3_3 = L3_3.insert
          L4_3 = L2_3.npcs
          L5_3 = A1_3
          L3_3(L4_3, L5_3)
          L3_3 = L1_2.Functions
          L3_3 = L3_3.SetupNPCs
          L4_3 = {}
          L5_3 = A1_3
          L4_3[1] = L5_3
          L3_3(L4_3)
          L3_3 = L1_2.Functions
          L3_3 = L3_3.Update
          L3_3()
          L3_3 = true
          return L3_3
        end
      end
    end
    L3_3 = false
    return L3_3
  end
  L2_2.AddNPC = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L3_3 = L1_2.Functions
    L3_3 = L3_3.GetTerritory
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L4_3 = L3_3.npcs
      if L4_3 then
        L4_3 = 1
        L5_3 = L3_3.npcs
        L5_3 = #L5_3
        L6_3 = 1
        for L7_3 = L4_3, L5_3, L6_3 do
          L8_3 = L3_3.npcs
          L8_3 = L8_3[L7_3]
          L8_3 = L8_3.code
          if L8_3 == A1_3 then
            L8_3 = L3_3.npcs
            L8_3 = L8_3[L7_3]
            L8_3 = L8_3.coords
            L9_3 = A2_3.x
            L8_3.x = L9_3
            L8_3 = L3_3.npcs
            L8_3 = L8_3[L7_3]
            L8_3 = L8_3.coords
            L9_3 = A2_3.y
            L8_3.y = L9_3
            L8_3 = L3_3.npcs
            L8_3 = L8_3[L7_3]
            L8_3 = L8_3.coords
            L9_3 = A2_3.z
            L8_3.z = L9_3
            L8_3 = L3_3.npcs
            L8_3 = L8_3[L7_3]
            L8_3 = L8_3.coords
            L9_3 = A2_3.w
            L8_3.w = L9_3
            L8_3 = UpdateNPC
            L9_3 = A1_3
            L10_3 = "coords"
            L11_3 = vector4
            L12_3 = A2_3.x
            L13_3 = A2_3.y
            L14_3 = A2_3.z
            L15_3 = A2_3.w
            L11_3, L12_3, L13_3, L14_3, L15_3 = L11_3(L12_3, L13_3, L14_3, L15_3)
            L8_3(L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
            L8_3 = L1_2.Functions
            L8_3 = L8_3.Update
            L8_3()
            L8_3 = true
            return L8_3
          end
        end
      end
    end
    L4_3 = false
    return L4_3
  end
  L2_2.MoveNPC = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    if A0_3 then
      L1_3 = 1
      L2_3 = #A0_3
      L3_3 = 1
      for L4_3 = L1_3, L2_3, L3_3 do
        L5_3 = A0_3[L4_3]
        L5_3 = L5_3.code
        if not L5_3 then
          L5_3 = A0_3[L4_3]
          L6_3 = os
          L6_3 = L6_3.time
          L6_3 = L6_3()
          L7_3 = math
          L7_3 = L7_3.random
          L8_3 = 100
          L9_3 = 999
          L7_3 = L7_3(L8_3, L9_3)
          L6_3 = L6_3 .. L7_3
          L5_3.code = L6_3
        end
        L5_3 = Citizen
        L5_3 = L5_3.Wait
        L6_3 = 100
        L5_3(L6_3)
        L5_3 = A0_3[L4_3]
        L5_3 = L5_3.clothing
        if L5_3 then
          L5_3 = AddNPC
          L6_3 = {}
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.code
          L6_3.code = L7_3
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.model
          L6_3.model = L7_3
          L7_3 = {}
          L6_3.clothing = L7_3
          L7_3 = vector4
          L8_3 = A0_3[L4_3]
          L8_3 = L8_3.coords
          L8_3 = L8_3.x
          L9_3 = A0_3[L4_3]
          L9_3 = L9_3.coords
          L9_3 = L9_3.y
          L10_3 = A0_3[L4_3]
          L10_3 = L10_3.coords
          L10_3 = L10_3.z
          L11_3 = A0_3[L4_3]
          L11_3 = L11_3.coords
          L11_3 = L11_3.w
          L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
          L6_3.coords = L7_3
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.anim
          L6_3.anim = L7_3
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.speech
          L6_3.speech = L7_3
          L5_3(L6_3)
        else
          L5_3 = AddNPC
          L6_3 = {}
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.code
          L6_3.code = L7_3
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.model
          L6_3.model = L7_3
          L7_3 = {}
          L6_3.clothing = L7_3
          L7_3 = vector4
          L8_3 = A0_3[L4_3]
          L8_3 = L8_3.coords
          L8_3 = L8_3.x
          L9_3 = A0_3[L4_3]
          L9_3 = L9_3.coords
          L9_3 = L9_3.y
          L10_3 = A0_3[L4_3]
          L10_3 = L10_3.coords
          L10_3 = L10_3.z
          L11_3 = A0_3[L4_3]
          L11_3 = L11_3.coords
          L11_3 = L11_3.w
          L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
          L6_3.coords = L7_3
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.anim
          L6_3.anim = L7_3
          L7_3 = A0_3[L4_3]
          L7_3 = L7_3.speech
          L6_3.speech = L7_3
          L5_3(L6_3)
        end
      end
    else
      L1_3 = L1_2.Data
      L1_3 = L1_3.territories
      if type(L1_3) == "table" and #L1_3 > 0 then
        L1_3 = 1
        L2_3 = L1_2.Data
        L2_3 = L2_3.territories
        L2_3 = #L2_3
        L3_3 = 1
        for L4_3 = L1_3, L2_3, L3_3 do
          L5_3 = L1_2.Data
          L5_3 = L5_3.territories
          L5_3 = L5_3[L4_3]
          L5_3 = L5_3.npcs
          if L5_3 then
            L5_3 = L1_2.Functions
            L5_3 = L5_3.SetupNPCs
            L6_3 = L1_2.Data
            L6_3 = L6_3.territories
            L6_3 = L6_3[L4_3]
            L6_3 = L6_3.npcs
            L5_3(L6_3)
          end
        end
      end
    end
  end
  L2_2.SetupNPCs = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = UpdateNPC
    L3_3 = A0_3
    L4_3 = "clothing"
    L5_3 = A1_3
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = false
    return L2_3
  end
  L2_2.UpdateNpcClothing = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L3_3 = L1_2.Functions
    L3_3 = L3_3.GetTerritory
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L4_3 = L3_3.npcs
      if L4_3 then
        L4_3 = 1
        L5_3 = L3_3.npcs
        L5_3 = #L5_3
        L6_3 = 1
        for L7_3 = L4_3, L5_3, L6_3 do
          L8_3 = L3_3.npcs
          L8_3 = L8_3[L7_3]
          L8_3 = L8_3.code
          if L8_3 == A1_3 then
            L8_3 = L3_3.npcs
            L8_3 = L8_3[L7_3]
            L8_3.anim = A2_3
            L8_3 = UpdateNPC
            L9_3 = A1_3
            L10_3 = "anim"
            L11_3 = A2_3
            L8_3(L9_3, L10_3, L11_3)
            L8_3 = L1_2.Functions
            L8_3 = L8_3.Update
            L8_3()
            L8_3 = true
            return L8_3
          end
        end
      end
    end
    L4_3 = false
    return L4_3
  end
  L2_2.UpdateNpcAnim = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L3_3 = L1_2.Functions
    L3_3 = L3_3.GetTerritory
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    if L3_3 then
      L4_3 = L3_3.npcs
      if L4_3 then
        L4_3 = 1
        L5_3 = L3_3.npcs
        L5_3 = #L5_3
        L6_3 = 1
        for L7_3 = L4_3, L5_3, L6_3 do
          L8_3 = L3_3.npcs
          L8_3 = L8_3[L7_3]
          L8_3 = L8_3.code
          if L8_3 == A1_3 then
            L8_3 = L3_3.npcs
            L8_3 = L8_3[L7_3]
            L8_3.speech = A2_3
            L8_3 = UpdateNPC
            L9_3 = A1_3
            L10_3 = "speech"
            L11_3 = A2_3
            L8_3(L9_3, L10_3, L11_3)
            L8_3 = L1_2.Functions
            L8_3 = L8_3.Update
            L8_3()
            L8_3 = true
            return L8_3
          end
        end
      end
    end
    L4_3 = false
    return L4_3
  end
  L2_2.UpdateNpcSpeech = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3
    L3_3 = L1_2.Data
    L3_3 = L3_3.grades
    L3_3 = L3_3[A0_3]
    if L3_3 then
      L3_3 = L1_2.Data
      L3_3 = L3_3.grades
      L3_3 = L3_3[A0_3]
      L3_3[A1_3] = A2_3
      L3_3 = L1_2.Functions
      L3_3 = L3_3.Update
      L3_3()
      L3_3 = true
      return L3_3
    end
    L3_3 = false
    return L3_3
  end
  L2_2.UpdateGrade = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = 0
    L2_3 = pairs
    L3_3 = L1_2.Data
    L3_3 = L3_3.grades
    L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
    for L6_3, L7_3 in L2_3, L3_3, L4_3, L5_3 do
      L8_3 = tonumber
      L9_3 = L6_3
      L8_3 = L8_3(L9_3)
      if L1_3 < L8_3 then
        L8_3 = tonumber
        L9_3 = L6_3
        L8_3 = L8_3(L9_3)
        L1_3 = L8_3
      end
    end
    L2_3 = tostring
    L3_3 = L1_3 + 1
    L2_3 = L2_3(L3_3)
    L1_3 = L2_3
    L2_3 = L1_2.Data
    L2_3 = L2_3.grades
    L2_3[L1_3] = A0_3
    L2_3 = L1_2.Functions
    L2_3 = L2_3.Update
    L2_3()
    return L1_3
  end
  L2_2.AddGrade = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = L1_2.Data
    L1_3 = L1_3.grades
    L1_3 = L1_3[A0_3]
    if L1_3 then
      L1_3 = L1_2.Data
      L1_3 = L1_3.grades
      L1_3[A0_3] = nil
      L1_3 = pairs
      L2_3 = L1_2.Data
      L2_3 = L2_3.players
      L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
      for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
        L7_3 = L6_3.grade
        if L7_3 == A0_3 then
          L7_3 = L1_2.Functions
          L7_3 = L7_3.RemovePlayer
          L8_3 = L6_3.citizenid
          L7_3(L8_3)
        end
      end
      L1_3 = L1_2.Functions
      L1_3 = L1_3.Update
      L2_3 = true
      L1_3(L2_3)
      L1_3 = true
      return L1_3
    end
    L1_3 = false
    return L1_3
  end
  L2_2.RemoveGrade = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2.Functions
    L2_3 = L2_3.GetPlayer
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    if L2_3 then
      L3_3 = L2_3.grade
      if L3_3 then
        L3_3 = L1_2.Data
        L3_3 = L3_3.grades
        L4_3 = L2_3.grade
        L3_3 = L3_3[L4_3]
        if L3_3 then
          L3_3 = L1_2.Data
          L3_3 = L3_3.grades
          L4_3 = L2_3.grade
          L3_3 = L3_3[L4_3]
          if L3_3 then
            L3_3 = L1_2.Data
            L3_3 = L3_3.grades
            L4_3 = L2_3.grade
            L3_3 = L3_3[L4_3]
            L3_3 = L3_3[A1_3]
            if L3_3 then
              goto lbl_36
            end
          end
          L3_3 = L1_2.Data
          L3_3 = L3_3.grades
          L4_3 = L2_3.grade
          L3_3 = L3_3[L4_3]
          L3_3 = L3_3.boss
          ::lbl_36::
          if L3_3 then
            L3_3 = true
            return L3_3
          end
        end
      end
    end
    L3_3 = false
    return L3_3
  end
  L2_2.HasPermission = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, ...)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L1_3 = 1
    L2_3 = L1_2.Data
    L2_3 = L2_3.players
    L2_3 = #L2_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = FW_GetPlayerFromCitizenid
      L6_3 = L1_2.Data
      L6_3 = L6_3.players
      L6_3 = L6_3[L4_3]
      L6_3 = L6_3.citizenid
      L5_3 = L5_3(L6_3)
      if L5_3 then
        L6_3 = TriggerClientEvent
        L7_3 = A0_3
        L8_3 = L5_3.PlayerData
        L8_3 = L8_3.source
        L9_3 = ...
        L6_3(L7_3, L8_3, L9_3)
      end
    end
  end
  L2_2.TriggerClientEvent = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L1_2.Functions
    L1_3 = L1_3.IsDiscovered
    L2_3 = A0_3.code
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      L2_3 = table
      L2_3 = L2_3.insert
      L3_3 = L1_2.Data
      L3_3 = L3_3.discovered
      L4_3 = A0_3
      L2_3(L3_3, L4_3)
      L2_3 = L1_2.Functions
      L2_3 = L2_3.Update
      L2_3()
      L2_3 = true
      return L2_3
    else
      L2_3 = L1_2.Data
      L2_3 = L2_3.discovered
      L2_3[L1_3] = A0_3
      L2_3 = L1_2.Functions
      L2_3 = L2_3.Update
      L2_3()
      L2_3 = true
      return L2_3
    end
    L2_3 = false
    return L2_3
  end
  L2_2.Discover = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = 1
    L2_3 = L1_2.Data
    L2_3 = L2_3.discovered
    L2_3 = #L2_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L1_2.Data
      L5_3 = L5_3.discovered
      L5_3 = L5_3[L4_3]
      L5_3 = L5_3.code
      if L5_3 == A0_3 then
        return L4_3
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.IsDiscovered = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = 1
    L2_3 = L1_2.Data
    L2_3 = L2_3.discovered
    L2_3 = #L2_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L1_2.Data
      L5_3 = L5_3.discovered
      L5_3 = L5_3[L4_3]
      L5_3 = L5_3.code
      if L5_3 == A0_3 then
        L5_3 = table
        L5_3 = L5_3.remove
        L6_3 = L1_2.Data
        L6_3 = L6_3.discovered
        L7_3 = L4_3
        L5_3(L6_3, L7_3)
        L5_3 = L1_2.Functions
        L5_3 = L5_3.Update
        L5_3()
        L5_3 = true
        return L5_3
      end
    end
    L1_3 = false
    return L1_3
  end
  L2_2.UnDiscover = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L1_2.Data
    L3_3 = L3_3.stats
    L3_3 = L3_3[A0_3]
    if not L3_3 then
      L3_3 = L1_2.Data
      L3_3 = L3_3.stats
      L4_3 = {}
      L3_3[A0_3] = L4_3
    end
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = L1_2.Data
    L4_3 = L4_3.stats
    L4_3 = L4_3[A0_3]
    L5_3 = A1_3
    L3_3(L4_3, L5_3)
    if A2_3 then
      L3_3 = L1_2.Data
      L3_3 = L3_3.stats
      L3_3 = L3_3[A0_3]
      L3_3 = #L3_3
      if A2_3 < L3_3 then
        L3_3 = table
        L3_3 = L3_3.remove
        L4_3 = L1_2.Data
        L4_3 = L4_3.stats
        L4_3 = L4_3[A0_3]
        L5_3 = 1
        L3_3(L4_3, L5_3)
      end
    end
    L3_3 = L1_2.Functions
    L3_3 = L3_3.Update
    L3_3()
  end
  L2_2.AddStat = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3, A1_3)
    local L2_3
    L2_3 = L1_2.Data
    L2_3 = L2_3.stats
    L2_3[A0_3] = A1_3
    L2_3 = L1_2.Functions
    L2_3 = L2_3.Update
    L2_3()
  end
  L2_2.SetStat = L3_2
  L2_2 = L1_2.Data
  L3_2 = L2_2.id
  L2_2 = L0_1
  L2_2[L3_2] = L1_2
  L2_2 = L1_2.Functions
  L2_2 = L2_2.SetupNPCs
  L2_2()
  L1_2.loading = false
  return L1_2
end
CreateGang = L2_1
function L2_1(A0_2)
  local L1_2, L2_2
  while true do
    L1_2 = L0_1
    L1_2 = L1_2[A0_2]
    if not L1_2 then
      break
    end
    L1_2 = L0_1
    L1_2 = L1_2[A0_2]
    L1_2 = L1_2.loading
    if not L1_2 then
      break
    end
    L1_2 = Citizen
    L1_2 = L1_2.Wait
    L2_2 = 0
    L1_2(L2_2)
  end
  L1_2 = L0_1
  L1_2 = L1_2[A0_2]
  return L1_2
end
GetGang = L2_1
L2_1 = exports
L3_1 = "GetGang"
L4_1 = GetGang
L2_1(L3_1, L4_1)
function L2_1()
  local L0_2, L1_2
  L0_2 = L0_1
  return L0_2
end
GetGangs = L2_1
L2_1 = exports
L3_1 = "GetGangs"
L4_1 = GetGangs
L2_1(L3_1, L4_1)
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = {}
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L6_2.Data
    L8_2 = L8_2.label
    L7_2.label = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.color
    L7_2.color = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.max_members
    L7_2.max_members = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.level
    L7_2.level = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.experience
    L7_2.experience = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.logo
    L7_2.logo = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.focus
    L7_2.focus = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.id
    L7_2.id = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.players
    L7_2.members = L8_2
    L8_2 = L6_2.Data
    L8_2 = L8_2.players
    L8_2 = #L8_2
    L7_2.membersCount = L8_2
    L0_2[L5_2] = L7_2
  end
  return L0_2
end
L3_1 = exports
L4_1 = "GetGangsData"
L5_1 = L2_1
L3_1(L4_1, L5_1)
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.Functions
    L7_2 = L7_2.UnDiscover
    L8_2 = A0_2
    L7_2(L8_2)
  end
end
CheckDiscovereds = L3_1
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = TriggerClientEvent
  L2_2 = "chat:addMessage"
  L3_2 = A0_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = "^x---------------"
  L5_2[1] = L6_2
  L4_2.args = L5_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = TriggerClientEvent
    L8_2 = "chat:addMessage"
    L9_2 = A0_2
    L10_2 = {}
    L11_2 = {}
    L12_2 = "^n"
    L13_2 = L6_2.Data
    L13_2 = L13_2.id
    L14_2 = "^x"
    L15_2 = L6_2.Data
    L15_2 = L15_2.label
    L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
    L11_2[1] = L12_2
    L10_2.args = L11_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L1_2 = TriggerClientEvent
  L2_2 = "chat:addMessage"
  L3_2 = A0_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = "^x---------------"
  L5_2[1] = L6_2
  L4_2.args = L5_2
  L1_2(L2_2, L3_2, L4_2)
end
ShowGangList = L3_1
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = pairs
  L1_2 = L0_1
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = L5_2.Functions
    L6_2 = L6_2.AddStat
    L7_2 = "territorycount"
    L8_2 = {}
    L9_2 = L5_2.Data
    L9_2 = L9_2.territories
    L9_2 = #L9_2
    L8_2.terr = L9_2
    L9_2 = os
    L9_2 = L9_2.date
    L10_2 = "%d/%m"
    L9_2 = L9_2(L10_2)
    L8_2.date = L9_2
    L9_2 = 14
    L6_2(L7_2, L8_2, L9_2)
  end
end
SaveGangDayStats = L3_1
L3_1 = lib
L3_1 = L3_1.callback
L3_1 = L3_1.register
L4_1 = "origen_ilegal:server:GetGangListTable"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2
  L2_2 = {}
  L3_2 = isPlayerStaff
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return L2_2
  end
  L3_2 = pairs
  L4_2 = L0_1
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2.Data
    L9_2 = L9_2.id
    L10_2 = L8_2.Data
    L2_2[L9_2] = L10_2
  end
  return L2_2
end
L3_1(L4_1, L5_1)
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = {}
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.Data
    L7_2 = L7_2.id
    L8_2 = {}
    L9_2 = L6_2.Data
    L9_2 = L9_2.id
    L8_2.id = L9_2
    L9_2 = L6_2.Data
    L9_2 = L9_2.label
    L8_2.label = L9_2
    L0_2[L7_2] = L8_2
  end
  return L0_2
end
L4_1 = exports
L5_1 = "getGangsQuest"
L6_1 = L3_1
L4_1(L5_1, L6_1)
L4_1 = lib
L4_1 = L4_1.callback
L4_1 = L4_1.register
L5_1 = "origen_ilegal:server:ChangeFocusPanel"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = isPlayerStaff
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.id
  L4_2 = A1_2.focus
  L5_2 = GetGang
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.Functions
    L6_2 = L6_2.ChangeFocus
    L7_2 = L4_2
    L6_2(L7_2)
    L6_2 = true
    return L6_2
  end
  L6_2 = false
  return L6_2
end
L4_1(L5_1, L6_1)
L4_1 = lib
L4_1 = L4_1.callback
L4_1 = L4_1.register
L5_1 = "origen_ilegal:server:DeleteGangPanel"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = isPlayerStaff
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.id
  L4_2 = GetGang
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.Functions
    L5_2 = L5_2.Delete
    L5_2()
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end
L4_1(L5_1, L6_1)
L4_1 = lib
L4_1 = L4_1.callback
L4_1 = L4_1.register
L5_1 = "origen_ilegal:server:ChangeMaxMembersPanel"
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = isPlayerStaff
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.id
  L4_2 = A1_2.maxMembers
  L5_2 = GetGang
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.Functions
    L6_2 = L6_2.SetMaxMembers
    L7_2 = L4_2
    L6_2(L7_2)
    L6_2 = true
    return L6_2
  end
  L6_2 = false
  return L6_2
end
L4_1(L5_1, L6_1)