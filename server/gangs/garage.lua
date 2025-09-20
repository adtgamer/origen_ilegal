local L0_1, L1_1, L2_1
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:checkOwnedVehicle"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L3_2 = FW_GetPlayer
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.PlayerData
  L4_2 = L4_2.citizenid
  L5_2 = "player_vehicles"
  L6_2 = "citizenid"
  L7_2 = "plate"
  L8_2 = Config
  L8_2 = L8_2.Framework
  if "esx" == L8_2 then
    L8_2 = "owned_vehicles"
    L9_2 = "owner"
    L7_2 = "plate"
    L6_2 = L9_2
    L5_2 = L8_2
  end
  L8_2 = "SELECT * FROM "
  L9_2 = L5_2
  L10_2 = " WHERE "
  L11_2 = L7_2
  L12_2 = " = @plate OR "
  L13_2 = L7_2
  L14_2 = " = @plate_with_spaces"
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
  L9_2 = {}
  L9_2["@plate"] = A1_2
  L10_2 = string
  L10_2 = L10_2.gsub
  L11_2 = A1_2
  L12_2 = "%s+"
  L13_2 = ""
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2["@plate_with_spaces"] = L10_2
  L10_2 = MySQL
  L10_2 = L10_2.single
  L10_2 = L10_2.await
  L11_2 = L8_2
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L10_2 = false
  end
  if not L10_2 then
    L11_2 = debugPrint
    L12_2 = "No se encontr\195\179 el veh\195\173culo"
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
    L11_2 = false
    return L11_2
  end
  L11_2 = debugPrint
  L12_2 = "owned[identifier_column]"
  L13_2 = L10_2[L6_2]
  L14_2 = "PlayerIdentifier"
  L15_2 = L4_2
  L11_2(L12_2, L13_2, L14_2, L15_2)
  L11_2 = L10_2[L6_2]
  L11_2 = L11_2 == L4_2
  return L11_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:checkOwnedVehiclePLayer"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = FW_GetPlayer
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.PlayerData
  L4_2 = L4_2.citizenid
  L5_2 = "player_vehicles"
  L6_2 = "citizenid"
  L7_2 = "plate"
  L8_2 = Config
  L8_2 = L8_2.Framework
  if "esx" == L8_2 then
    L8_2 = "owned_vehicles"
    L9_2 = "owner"
    L7_2 = "plate"
    L6_2 = L9_2
    L5_2 = L8_2
  end
  L8_2 = "SELECT * FROM "
  L9_2 = L5_2
  L10_2 = " WHERE ("
  L11_2 = L7_2
  L12_2 = " = @plate OR "
  L13_2 = L7_2
  L14_2 = " = @plate_with_spaces) AND NOT "
  L15_2 = L6_2
  L16_2 = " = @identifier"
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
  L9_2 = {}
  L9_2["@plate"] = A1_2
  L11_2 = A1_2
  L10_2 = A1_2.gsub
  L12_2 = "%s+"
  L13_2 = ""
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2["@plate_with_spaces"] = L10_2
  L9_2["@identifier"] = L4_2
  L10_2 = MySQL
  L10_2 = L10_2.single
  L10_2 = L10_2.await
  L11_2 = L8_2
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2 = true
    if L10_2 then
      goto lbl_50
    end
  end
  L10_2 = false
  ::lbl_50::
  return L10_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:takeOut"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "DELETE FROM `origen_ilegal_garage` WHERE `plate` = @plate"
  L4_2 = {}
  L4_2["@plate"] = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.affectedRows
  L3_2 = L3_2 > 0
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:getVehicleList"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2
  L4_2 = FW_GetPlayer
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.PlayerData
  L5_2 = L5_2.citizenid
  L6_2 = L5_2 or L6_2
  if "garage" ~= A2_2 or not L5_2 then
    L6_2 = "gang"
  end
  L7_2 = MySQL
  L7_2 = L7_2.Sync
  L7_2 = L7_2.fetchAll
  L8_2 = "SELECT * FROM `origen_ilegal_garage` WHERE `gang_id` = @gang_id AND `owner` = @owner"
  L9_2 = {}
  L9_2["@gang_id"] = A1_2
  L9_2["@owner"] = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = debugPrint
    L9_2 = "No se encontraron veh\195\173culos"
    L8_2(L9_2)
    L8_2 = false
    return L8_2
  end
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
    L15_2 = json
    L15_2 = L15_2.decode
    L16_2 = L14_2.status
    L15_2 = L15_2(L16_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L8_2
    L18_2 = {}
    L19_2 = L14_2.plate
    L18_2.plate = L19_2
    L18_2.status = L15_2
    L16_2(L17_2, L18_2)
  end
  L9_2 = #L8_2
  if 0 == L9_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = debugPrint
  L10_2 = "Se encontraron "
  L11_2 = #L8_2
  L12_2 = " veh\195\173culos"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2(L10_2)
  return L8_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEvent
L1_1 = "origen_ilegal:server:storeVehicle"
function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = source
  L5_2 = FW_GetPlayer
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.PlayerData
  L6_2 = L6_2.citizenid
  L7_2 = L6_2 or L7_2
  if "garage" ~= A0_2 or not L6_2 then
    L7_2 = "gang"
  end
  L8_2 = debugPrint
  L9_2 = "Guardando veh\195\173culo "
  L10_2 = A2_2
  L11_2 = " en "
  L12_2 = A0_2
  L13_2 = " de "
  L14_2 = A1_2
  L15_2 = " | Owner: ("
  L16_2 = L7_2
  L17_2 = ")"
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
  L8_2(L9_2)
  L8_2 = MySQL
  L8_2 = L8_2.insert
  L9_2 = "INSERT INTO `origen_ilegal_garage` (gang_id, plate, owner, status) VALUES (@gang_id, @plate, @owner, @status) ON DUPLICATE KEY UPDATE status = @status"
  L10_2 = {}
  L10_2["@gang_id"] = A1_2
  L10_2["@plate"] = A2_2
  L10_2["@owner"] = L7_2
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = A3_2
  L11_2 = L11_2(L12_2)
  L10_2["@status"] = L11_2
  L8_2(L9_2, L10_2)
end
L0_1(L1_1, L2_1)
