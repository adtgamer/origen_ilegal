local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L1_1 = Citizen
L1_1 = L1_1.CreateThread
function L2_1()
  local L0_2, L1_2, L2_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L1_2 = "SELECT * FROM origen_ilegal_spray"
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = 1
    L2_3 = #A0_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = CreateSpray
      L6_3 = A0_3[L4_3]
      L5_3(L6_3)
    end
  end
  L0_2(L1_2, L2_2)
end
L1_1(L2_1)
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.id
  if L1_2 then
    L2_2 = A0_2.id
    L1_2 = L0_1
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = A0_2.id
      L1_2 = L0_1
      L1_2 = L1_2[L2_2]
      return L1_2
    end
  end
  L1_2 = type
  L2_2 = A0_2.coords
  L1_2 = L1_2(L2_2)
  if "string" == L1_2 then
    L1_2 = json
    L1_2 = L1_2.decode
    L2_2 = A0_2.coords
    L1_2 = L1_2(L2_2)
    A0_2.coords = L1_2
    L1_2 = vector4
    L2_2 = A0_2.coords
    L2_2 = L2_2.x
    L3_2 = A0_2.coords
    L3_2 = L3_2.y
    L4_2 = A0_2.coords
    L4_2 = L4_2.z
    L5_2 = A0_2.coords
    L5_2 = L5_2.w
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    A0_2.coords = L1_2
  else
    L1_2 = type
    L2_2 = A0_2.coords
    L1_2 = L1_2(L2_2)
    if "table" == L1_2 then
      L1_2 = vector4
      L2_2 = A0_2.coords
      L2_2 = L2_2.x
      L3_2 = A0_2.coords
      L3_2 = L3_2.y
      L4_2 = A0_2.coords
      L4_2 = L4_2.z
      L5_2 = A0_2.coords
      L5_2 = L5_2.w
      L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
      A0_2.coords = L1_2
    else
      L1_2 = type
      L2_2 = A0_2.coords
      L1_2 = L1_2(L2_2)
      if "vector4" ~= L1_2 then
        L1_2 = debugPrint
        L2_2 = "Invalid coords for spray ^4"
        L3_2 = A0_2.id
        L4_2 = "^7."
        L2_2 = L2_2 .. L3_2 .. L4_2
        L1_2(L2_2)
        L1_2 = false
        return L1_2
      end
    end
  end
  L1_2 = {}
  L1_2.Data = A0_2
  L2_2 = {}
  L1_2.Functions = L2_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    L1_3 = L1_2.Data
    L1_3.coords = A0_3
    L1_3 = L1_2.Functions
    L1_3 = L1_3.Save
    L1_3()
  end
  L2_2.UpdateCoords = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    L1_3 = L1_2.Data
    L1_3.url = A0_3
    L1_3 = L1_2.Functions
    L1_3 = L1_3.Save
    L1_3()
  end
  L2_2.UpdateUrl = L3_2
  L2_2 = L1_2.Functions
  function L3_2(A0_3)
    local L1_3
    L1_3 = L1_2.Data
    L1_3.gang = A0_3
    L1_3 = L1_2.Functions
    L1_3 = L1_3.Save
    L1_3()
  end
  L2_2.UpdateGang = L3_2
  L2_2 = L1_2.Functions
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L1_2.Data
    L0_3 = L0_3.id
    if L0_3 then
      L0_3 = debugPrint
      L1_3 = "Updating spray "
      L2_3 = L1_2.Data
      L2_3 = L2_3.id
      L1_3 = L1_3 .. L2_3
      L0_3(L1_3)
    else
      L0_3 = debugPrint
      L1_3 = "^2Creating spray^7"
      L0_3(L1_3)
    end
    L0_3 = MySQL
    L0_3 = L0_3.update
    L0_3 = L0_3.await
    L1_3 = "UPDATE origen_ilegal_spray SET gang = ?, coords = ?, url = ? WHERE id = ?"
    L2_3 = {}
    L3_3 = L1_2.Data
    L3_3 = L3_3.gang
    L4_3 = json
    L4_3 = L4_3.encode
    L5_3 = L1_2.Data
    L5_3 = L5_3.coords
    L4_3 = L4_3(L5_3)
    L5_3 = L1_2.Data
    L5_3 = L5_3.url
    L6_3 = L1_2.Data
    L6_3 = L6_3.id
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L2_3[3] = L5_3
    L2_3[4] = L6_3
    L0_3 = L0_3(L1_3, L2_3)
    if 0 == L0_3 then
      L1_3 = L1_2.Data
      L2_3 = MySQL
      L2_3 = L2_3.insert
      L2_3 = L2_3.await
      L3_3 = "INSERT INTO origen_ilegal_spray (gang, coords, url) VALUES (?, ?, ?)"
      L4_3 = {}
      L5_3 = L1_2.Data
      L5_3 = L5_3.gang
      L6_3 = json
      L6_3 = L6_3.encode
      L7_3 = L1_2.Data
      L7_3 = L7_3.coords
      L6_3 = L6_3(L7_3)
      L7_3 = L1_2.Data
      L7_3 = L7_3.url
      L4_3[1] = L5_3
      L4_3[2] = L6_3
      L4_3[3] = L7_3
      L2_3 = L2_3(L3_3, L4_3)
      L1_3.id = L2_3
      L1_3 = debugPrint
      L2_3 = "Spray created with id "
      L3_3 = L1_2.Data
      L3_3 = L3_3.id
      L2_3 = L2_3 .. L3_3
      L1_3(L2_3)
    else
      L1_3 = debugPrint
      L2_3 = "Spray updated with id "
      L3_3 = L1_2.Data
      L3_3 = L3_3.id
      L2_3 = L2_3 .. L3_3
      L1_3(L2_3)
    end
    L1_3 = TriggerClientEvent
    L2_3 = "origen_ilegal:client:UpdateSpray"
    L3_3 = -1
    L4_3 = L1_2.Data
    L1_3(L2_3, L3_3, L4_3)
  end
  L2_2.Save = L3_2
  L2_2 = L1_2.Functions
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = MySQL
    L0_3 = L0_3.query
    L0_3 = L0_3.await
    L1_3 = "DELETE FROM origen_ilegal_spray WHERE id = ?"
    L2_3 = {}
    L3_3 = L1_2.Data
    L3_3 = L3_3.id
    L2_3[1] = L3_3
    L0_3(L1_3, L2_3)
    L0_3 = L1_2.Data
    L1_3 = L0_3.id
    L0_3 = L0_1
    L0_3[L1_3] = nil
  end
  L2_2.Remove = L3_2
  L2_2 = A0_2.id
  if not L2_2 then
    L2_2 = L1_2.Functions
    L2_2 = L2_2.Save
    L2_2()
  end
  L2_2 = L1_2.Data
  L3_2 = L2_2.id
  L2_2 = L0_1
  L2_2[L3_2] = L1_2
  L2_2 = L1_2.Data
  L3_2 = L2_2.id
  L2_2 = L0_1
  L2_2 = L2_2[L3_2]
  return L2_2
end
CreateSpray = L1_1
function L1_1(A0_2)
  local L1_2
  L1_2 = L0_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    L1_2 = false
  end
  return L1_2
end
GetSpray = L1_1
L1_1 = RegisterServerEvent
L2_1 = "origen_ilegal:server:PersistSpray"
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = FW_GetPlayer
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L5_2 = pairs
  L6_2 = L0_1
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = tonumber
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    if L11_2 and 0 ~= L11_2 then
      L12_2 = L10_2.Data
      L12_2 = L12_2.coords
      L12_2 = L12_2.xyz
      L13_2 = A0_2.xyz
      L12_2 = L12_2 - L13_2
      L12_2 = #L12_2
      if L12_2 < 10 then
        L12_2 = debugPrint
        L13_2 = "Spray already exists, changing ownership"
        L12_2(L13_2)
        L12_2 = ChangeTerritoryOwnership
        L13_2 = L10_2.Data
        L13_2 = L13_2.coords
        L13_2 = L13_2.xyz
        L14_2 = L10_2.Data
        L14_2 = L14_2.gang
        L15_2 = PlayerGangData
        L16_2 = L3_2.PlayerData
        L16_2 = L16_2.citizenid
        L15_2 = L15_2[L16_2]
        L15_2 = L15_2.gang_id
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = TriggerEvent
        L13_2 = "origen_ilegal:server:RemoveSpray"
        L14_2 = L11_2
        L15_2 = true
        L12_2(L13_2, L14_2, L15_2)
        L4_2 = true
        break
      end
    end
  end
  L5_2 = CreateSpray
  L6_2 = {}
  L6_2.coords = A0_2
  L6_2.url = A1_2
  L7_2 = PlayerGangData
  L8_2 = L3_2.PlayerData
  L8_2 = L8_2.citizenid
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.gang_id
  L6_2.gang = L7_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    if not L4_2 then
      L5_2 = AddTerritory
      L6_2 = A0_2.xyz
      L7_2 = PlayerGangData
      L8_2 = L3_2.PlayerData
      L8_2 = L8_2.citizenid
      L7_2 = L7_2[L8_2]
      L7_2 = L7_2.gang_id
      L8_2 = A2_2
      L5_2(L6_2, L7_2, L8_2)
    end
  else
    L5_2 = print
    L6_2 = "^1[origen_ilegal]: Error creating spray for ^4"
    L7_2 = PlayerGangData
    L8_2 = L3_2.PlayerData
    L8_2 = L8_2.citizenid
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.gang_id
    L8_2 = "^7."
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2(L6_2)
  end
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerEvent
L2_1 = "origen_ilegal:server:RemoveSpray"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = GetSpray
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    if not A1_2 then
      L3_2 = RemoveTerritory
      L4_2 = L2_2.Data
      L4_2 = L4_2.coords
      L4_2 = L4_2.xyz
      L5_2 = L2_2.Data
      L5_2 = L5_2.gang
      L3_2(L4_2, L5_2)
    end
    L3_2 = L2_2.Functions
    L3_2 = L3_2.Remove
    L3_2()
    L3_2 = TriggerClientEvent
    L4_2 = "origen_ilegal:client:RemoveSpray"
    L5_2 = -1
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = source
    if 0 ~= L3_2 then
      L3_2 = TriggerClientEvent
      L4_2 = "origen_ilegal:ShowNotification"
      L5_2 = source
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.notifications
      L6_2 = L6_2.error_ocurred
      L3_2(L4_2, L5_2, L6_2)
    else
      L3_2 = print
      L4_2 = "^1[origen_ilegal]: Error removing spray ^4"
      L5_2 = A0_2
      L6_2 = "^7."
      L4_2 = L4_2 .. L5_2 .. L6_2
      L3_2(L4_2)
    end
  end
end
L1_1(L2_1, L3_1)
L1_1 = lib
L1_1 = L1_1.callback
L1_1 = L1_1.register
L2_1 = "origen_ilegal:server:GetSprays"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L0_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2.Data
    L8_2(L9_2, L10_2)
  end
  return L1_2
end
L1_1(L2_1, L3_1)
