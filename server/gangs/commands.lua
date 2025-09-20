local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = {}
playerCreateCache = L0_1
L0_1 = FW_CommandsAdd
L1_1 = Lang
L2_1 = Config
L2_1 = L2_1.Locales
L1_1 = L1_1[L2_1]
L1_1 = L1_1.commands
L1_1 = L1_1.setgang
L2_1 = Lang
L3_1 = Config
L3_1 = L3_1.Locales
L2_1 = L2_1[L3_1]
L2_1 = L2_1.commands
L2_1 = L2_1.setgang_help
L3_1 = {}
L4_1 = {}
L4_1.name = "id"
L4_1.help = "ID del jugador"
L5_1 = {}
L5_1.name = "banda"
L5_1.help = "Nombre de la banda"
L6_1 = {}
L6_1.name = "rango"
L6_1.help = "Rango de la banda"
L3_1[1] = L4_1
L3_1[2] = L5_1
L3_1[3] = L6_1
L4_1 = true
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Config
  L2_2 = L2_2.Framework
  if "esx" == L2_2 then
    L2_2 = A1_2.id
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = A1_2[1]
  ::lbl_9::
  L3_2 = Config
  L3_2 = L3_2.Framework
  if "esx" == L3_2 then
    L3_2 = A1_2.banda
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = A1_2[2]
  ::lbl_17::
  L4_2 = Config
  L4_2 = L4_2.Framework
  if "esx" == L4_2 then
    L4_2 = A1_2.rango
    if L4_2 then
      goto lbl_25
    end
  end
  L4_2 = A1_2[3]
  ::lbl_25::
  L5_2 = GetGang
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.Data
    L6_2 = L6_2.grades
    L6_2 = L6_2[L4_2]
    if L6_2 then
      L6_2 = FW_GetPlayer
      L7_2 = tonumber
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2 or "me" == L2_2 and L7_2
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L7_2 = L5_2.Functions
        L7_2 = L7_2.AddPlayer
        L8_2 = L6_2.PlayerData
        L8_2 = L8_2.citizenid
        L9_2 = L6_2.PlayerData
        L9_2 = L9_2.charinfo
        L9_2 = L9_2.firstname
        L10_2 = " "
        L11_2 = L6_2.PlayerData
        L11_2 = L11_2.charinfo
        L11_2 = L11_2.lastname
        L9_2 = L9_2 .. L10_2 .. L11_2
        L10_2 = L4_2
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = TriggerClientEvent
        L8_2 = "origen_ilegal:ShowNotification"
        L9_2 = L6_2.PlayerData
        L9_2 = L9_2.source
        L10_2 = "Has sido asignado a la banda "
        L11_2 = L5_2.Data
        L11_2 = L11_2.label
        L10_2 = L10_2 .. L11_2
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = TriggerClientEvent
        L8_2 = "origen_ilegal:ShowNotification"
        L9_2 = A0_2
        L10_2 = Lang
        L11_2 = Config
        L11_2 = L11_2.Locales
        L10_2 = L10_2[L11_2]
        L10_2 = L10_2.notifications
        L10_2 = L10_2.gang_set
        L11_2 = L10_2
        L10_2 = L10_2.format
        L12_2 = L5_2.Data
        L12_2 = L12_2.label
        L13_2 = L5_2.Data
        L13_2 = L13_2.grades
        L13_2 = L13_2[L4_2]
        L13_2 = L13_2.label
        L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2, L13_2)
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      else
        L7_2 = TriggerClientEvent
        L8_2 = "origen_ilegal:ShowNotification"
        L9_2 = A0_2
        L10_2 = Lang
        L11_2 = Config
        L11_2 = L11_2.Locales
        L10_2 = L10_2[L11_2]
        L10_2 = L10_2.notifications
        L10_2 = L10_2.player_not_found
        L7_2(L8_2, L9_2, L10_2)
      end
    else
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = A0_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.grade_not_found
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L6_2 = TriggerClientEvent
    L7_2 = "origen_ilegal:ShowNotification"
    L8_2 = A0_2
    L9_2 = Lang
    L10_2 = Config
    L10_2 = L10_2.Locales
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2.notifications
    L9_2 = L9_2.gang_not_found
    L6_2(L7_2, L8_2, L9_2)
  end
end
L6_1 = Config
L6_1 = L6_1.PermissionsCommand
L6_1 = L6_1.Setgang
L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1)
function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = tostring
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L4_2 = tonumber
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetGang
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = L5_2.Data
  L6_2 = L6_2.grades
  L6_2 = L6_2[L3_2]
  if not L6_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = FW_GetPlayer
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = L5_2.Functions
  L7_2 = L7_2.AddPlayer
  L8_2 = L6_2.PlayerData
  L8_2 = L8_2.citizenid
  L9_2 = L6_2.PlayerData
  L9_2 = L9_2.charinfo
  L9_2 = L9_2.firstname
  L10_2 = " "
  L11_2 = L6_2.PlayerData
  L11_2 = L11_2.charinfo
  L11_2 = L11_2.lastname
  L9_2 = L9_2 .. L10_2 .. L11_2
  L10_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 then
    L7_2 = true
    return L7_2
  else
    L7_2 = false
    return L7_2
  end
end
L1_1 = exports
L2_1 = "setGang"
L3_1 = L0_1
L1_1(L2_1, L3_1)
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = tonumber
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = FW_GetPlayer
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.PlayerData
  L3_2 = L3_2.citizenid
  L4_2 = PlayerGangData
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_2.Functions
  L5_2 = L5_2.RemovePlayer
  L6_2 = L3_2
  L5_2(L6_2)
  L5_2 = true
  return L5_2
end
L2_1 = exports
L3_1 = "removeUserFromGang"
L4_1 = L1_1
L2_1(L3_1, L4_1)
L2_1 = FW_CommandsAdd
L3_1 = Lang
L4_1 = Config
L4_1 = L4_1.Locales
L3_1 = L3_1[L4_1]
L3_1 = L3_1.commands
L3_1 = L3_1.removegang
L4_1 = Lang
L5_1 = Config
L5_1 = L5_1.Locales
L4_1 = L4_1[L5_1]
L4_1 = L4_1.commands
L4_1 = L4_1.removegang_help
L5_1 = {}
L6_1 = {}
L6_1.name = "id"
L6_1.help = "ID del jugador"
L5_1[1] = L6_1
L6_1 = true
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Config
  L2_2 = L2_2.Framework
  if "esx" == L2_2 then
    L2_2 = A1_2.id
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = A1_2[1]
  ::lbl_9::
  L3_2 = FW_GetPlayer
  L4_2 = tonumber
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 or "me" == L2_2 and L4_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.PlayerData
  L4_2 = L4_2.citizenid
  if L3_2 then
    L5_2 = PlayerGangData
    L5_2 = L5_2[L4_2]
    if L5_2 then
      L5_2 = GetGang
      L6_2 = PlayerGangData
      L6_2 = L6_2[L4_2]
      L6_2 = L6_2.gang_id
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.Functions
        L6_2 = L6_2.RemovePlayer
        L7_2 = L3_2.PlayerData
        L7_2 = L7_2.citizenid
        L6_2(L7_2)
        L6_2 = TriggerClientEvent
        L7_2 = "origen_ilegal:ShowNotification"
        L8_2 = L3_2.PlayerData
        L8_2 = L8_2.source
        L9_2 = Lang
        L10_2 = Config
        L10_2 = L10_2.Locales
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.notifications
        L9_2 = L9_2.gang_removed
        L10_2 = L9_2
        L9_2 = L9_2.format
        L11_2 = L5_2.Data
        L11_2 = L11_2.label
        L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
        L6_2 = TriggerClientEvent
        L7_2 = "origen_ilegal:ShowNotification"
        L8_2 = A0_2
        L9_2 = Lang
        L10_2 = Config
        L10_2 = L10_2.Locales
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.notifications
        L9_2 = L9_2.gang_removed_source
        L10_2 = L9_2
        L9_2 = L9_2.format
        L11_2 = L5_2.Data
        L11_2 = L11_2.label
        L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      else
        L6_2 = MySQL
        L6_2 = L6_2.query
        L6_2 = L6_2.await
        L7_2 = "DELETE FROM origen_ilegal_gangs_members WHERE citizenid = @citizenid"
        L8_2 = {}
        L9_2 = L3_2.PlayerData
        L9_2 = L9_2.citizenid
        L8_2["@citizenid"] = L9_2
        L6_2(L7_2, L8_2)
        L6_2 = TriggerClientEvent
        L7_2 = "origen_ilegal:ShowNotification"
        L8_2 = L3_2.PlayerData
        L8_2 = L8_2.source
        L9_2 = Lang
        L10_2 = Config
        L10_2 = L10_2.Locales
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.notifications
        L9_2 = L9_2.gang_removed_source
        L10_2 = L9_2
        L9_2 = L9_2.format
        L11_2 = ""
        L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
        L6_2 = TriggerClientEvent
        L7_2 = "origen_ilegal:ShowNotification"
        L8_2 = A0_2
        L9_2 = Lang
        L10_2 = Config
        L10_2 = L10_2.Locales
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.notifications
        L9_2 = L9_2.gang_removed_source
        L10_2 = L9_2
        L9_2 = L9_2.format
        L11_2 = ""
        L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      end
    else
      L5_2 = playerCreateCache
      L6_2 = L3_2.PlayerData
      L6_2 = L6_2.citizenid
      L5_2 = L5_2[L6_2]
      if L5_2 then
        L5_2 = playerCreateCache
        L6_2 = L3_2.PlayerData
        L6_2 = L6_2.citizenid
        L5_2[L6_2] = nil
        L5_2 = TriggerClientEvent
        L6_2 = "origen_ilegal:ShowNotification"
        L7_2 = L3_2.PlayerData
        L7_2 = L7_2.source
        L8_2 = Lang
        L9_2 = Config
        L9_2 = L9_2.Locales
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.notifications
        L8_2 = L8_2.gang_permission_removed
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = TriggerClientEvent
        L6_2 = "origen_ilegal:ShowNotification"
        L7_2 = A0_2
        L8_2 = Lang
        L9_2 = Config
        L9_2 = L9_2.Locales
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.notifications
        L8_2 = L8_2.gang_permission_removed_source
        L9_2 = L8_2
        L8_2 = L8_2.format
        L10_2 = GetPlayerName
        L11_2 = L3_2.PlayerData
        L11_2 = L11_2.source
        L10_2, L11_2 = L10_2(L11_2)
        L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2, L11_2)
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      else
        L5_2 = TriggerClientEvent
        L6_2 = "origen_ilegal:ShowNotification"
        L7_2 = A0_2
        L8_2 = Lang
        L9_2 = Config
        L9_2 = L9_2.Locales
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.notifications
        L8_2 = L8_2.not_gang_or_permission
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  else
    L5_2 = TriggerClientEvent
    L6_2 = "origen_ilegal:ShowNotification"
    L7_2 = A0_2
    L8_2 = Lang
    L9_2 = Config
    L9_2 = L9_2.Locales
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.notifications
    L8_2 = L8_2.player_not_found
    L5_2(L6_2, L7_2, L8_2)
  end
end
L8_1 = Config
L8_1 = L8_1.PermissionsCommand
L8_1 = L8_1.Removegang
L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
L2_1 = FW_CommandsAdd
L3_1 = Lang
L4_1 = Config
L4_1 = L4_1.Locales
L3_1 = L3_1[L4_1]
L3_1 = L3_1.commands
L3_1 = L3_1.givegang
L4_1 = Lang
L5_1 = Config
L5_1 = L5_1.Locales
L4_1 = L4_1[L5_1]
L4_1 = L4_1.commands
L4_1 = L4_1.givegang_help
L5_1 = {}
L6_1 = {}
L6_1.name = "id"
L6_1.label = "ID del jugador"
L5_1[1] = L6_1
L6_1 = true
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = Config
  L2_2 = L2_2.Framework
  if "esx" == L2_2 then
    L2_2 = A1_2.id
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = A1_2[1]
  ::lbl_9::
  L3_2 = FW_GetPlayer
  L4_2 = tonumber
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 or "me" == L2_2 and L4_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = playerCreateCache
    L5_2 = L3_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2[L5_2] = true
    L4_2 = TriggerClientEvent
    L5_2 = "origen_ilegal:ShowNotification"
    L6_2 = L3_2.PlayerData
    L6_2 = L6_2.source
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.notifications
    L7_2 = L7_2.gang_permission_granted
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = TriggerClientEvent
    L5_2 = "origen_ilegal:ShowNotification"
    L6_2 = A0_2
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.notifications
    L7_2 = L7_2.gang_permission_granted_source
    L8_2 = L7_2
    L7_2 = L7_2.format
    L9_2 = GetPlayerName
    L10_2 = L3_2.PlayerData
    L10_2 = L10_2.source
    L9_2, L10_2 = L9_2(L10_2)
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  else
    L4_2 = TriggerClientEvent
    L5_2 = "origen_ilegal:ShowNotification"
    L6_2 = A0_2
    L7_2 = Lang
    L8_2 = Config
    L8_2 = L8_2.Locales
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.notifications
    L7_2 = L7_2.player_not_found
    L4_2(L5_2, L6_2, L7_2)
  end
end
L8_1 = Config
L8_1 = L8_1.PermissionsCommand
L8_1 = L8_1.Givegang
L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
L2_1 = Config
L2_1 = L2_1.MaxMembersGang
L2_1 = L2_1.enable
if L2_1 then
  L2_1 = FW_CommandsAdd
  L3_1 = Config
  L3_1 = L3_1.MaxMembersGang
  L3_1 = L3_1.commands
  L3_1 = L3_1.setgangmember
  L4_1 = Lang
  L5_1 = Config
  L5_1 = L5_1.Locales
  L4_1 = L4_1[L5_1]
  L4_1 = L4_1.commands
  L4_1 = L4_1.setgangmenber_help
  L5_1 = {}
  L6_1 = {}
  L6_1.name = "id"
  L7_1 = Lang
  L8_1 = Config
  L8_1 = L8_1.Locales
  L7_1 = L7_1[L8_1]
  L7_1 = L7_1.commands
  L7_1 = L7_1.gangmenber_help_id
  L6_1.help = L7_1
  L7_1 = {}
  L7_1.name = "members"
  L8_1 = Lang
  L9_1 = Config
  L9_1 = L9_1.Locales
  L8_1 = L8_1[L9_1]
  L8_1 = L8_1.commands
  L8_1 = L8_1.gangmenber_help_amount
  L7_1.help = L8_1
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = true
  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L2_2 = A0_2
    L3_2 = Config
    L3_2 = L3_2.Framework
    if "esx" == L3_2 then
      L3_2 = A1_2.id
      if L3_2 then
        goto lbl_10
      end
    end
    L3_2 = A1_2[1]
    ::lbl_10::
    L4_2 = tonumber
    L5_2 = Config
    L5_2 = L5_2.Framework
    if "esx" == L5_2 then
      L5_2 = A1_2.members
      if L5_2 then
        goto lbl_19
      end
    end
    L5_2 = A1_2[2]
    ::lbl_19::
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = TriggerClientEvent
      L6_2 = "origen_ilegal:ShowNotification"
      L7_2 = L2_2
      L8_2 = Lang
      L9_2 = Config
      L9_2 = L9_2.Locales
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2.notifications
      L8_2 = L8_2.invalid_number
      L5_2(L6_2, L7_2, L8_2)
      return
    end
    L5_2 = nil
    L6_2 = tonumber
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = FW_GetPlayer
      L7_2 = tonumber
      L8_2 = L3_2
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      if L6_2 then
        L7_2 = L6_2.PlayerData
        L7_2 = L7_2.citizenid
        L8_2 = PlayerGangData
        L8_2 = L8_2[L7_2]
        if L8_2 then
          L8_2 = GetGang
          L9_2 = PlayerGangData
          L9_2 = L9_2[L7_2]
          L9_2 = L9_2.gang_id
          L8_2 = L8_2(L9_2)
          L5_2 = L8_2
        end
      end
    else
      L6_2 = GetGang
      L7_2 = L3_2
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    end
    if not L5_2 then
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = L2_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.gang_not_found
      L6_2(L7_2, L8_2, L9_2)
      return
    end
    if L4_2 <= 0 then
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = L2_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.invalid_number
      L6_2(L7_2, L8_2, L9_2)
      return
    end
    L6_2 = L5_2.Functions
    L6_2 = L6_2.SetMaxMembers
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = L2_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.gang_max_members_set
      L10_2 = L9_2
      L9_2 = L9_2.format
      L11_2 = L5_2.Data
      L11_2 = L11_2.label
      L12_2 = L4_2
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L8_1 = Config
  L8_1 = L8_1.PermissionsCommand
  L8_1 = L8_1.Setgangmember
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
  L2_1 = FW_CommandsAdd
  L3_1 = Config
  L3_1 = L3_1.MaxMembersGang
  L3_1 = L3_1.commands
  L3_1 = L3_1.addgangmember
  L4_1 = Lang
  L5_1 = Config
  L5_1 = L5_1.Locales
  L4_1 = L4_1[L5_1]
  L4_1 = L4_1.commands
  L4_1 = L4_1.addgangmenber_help
  L5_1 = {}
  L6_1 = {}
  L6_1.name = "id"
  L7_1 = Lang
  L8_1 = Config
  L8_1 = L8_1.Locales
  L7_1 = L7_1[L8_1]
  L7_1 = L7_1.commands
  L7_1 = L7_1.gangmenber_help_id
  L6_1.help = L7_1
  L7_1 = {}
  L7_1.name = "members"
  L8_1 = Lang
  L9_1 = Config
  L9_1 = L9_1.Locales
  L8_1 = L8_1[L9_1]
  L8_1 = L8_1.commands
  L8_1 = L8_1.gangmenber_help_amount
  L7_1.help = L8_1
  L5_1[1] = L6_1
  L5_1[2] = L7_1
  L6_1 = true
  function L7_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
    L2_2 = A0_2
    L3_2 = Config
    L3_2 = L3_2.Framework
    if "esx" == L3_2 then
      L3_2 = A1_2.id
      if L3_2 then
        goto lbl_10
      end
    end
    L3_2 = A1_2[1]
    ::lbl_10::
    L4_2 = tonumber
    L5_2 = Config
    L5_2 = L5_2.Framework
    if "esx" == L5_2 then
      L5_2 = A1_2.members
      if L5_2 then
        goto lbl_19
      end
    end
    L5_2 = A1_2[2]
    ::lbl_19::
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = TriggerClientEvent
      L6_2 = "origen_ilegal:ShowNotification"
      L7_2 = L2_2
      L8_2 = Lang
      L9_2 = Config
      L9_2 = L9_2.Locales
      L8_2 = L8_2[L9_2]
      L8_2 = L8_2.notifications
      L8_2 = L8_2.invalid_number
      L5_2(L6_2, L7_2, L8_2)
      return
    end
    L5_2 = nil
    L6_2 = tonumber
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = FW_GetPlayer
      L7_2 = tonumber
      L8_2 = L3_2
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      if L6_2 then
        L7_2 = L6_2.PlayerData
        L7_2 = L7_2.citizenid
        L8_2 = PlayerGangData
        L8_2 = L8_2[L7_2]
        if L8_2 then
          L8_2 = GetGang
          L9_2 = PlayerGangData
          L9_2 = L9_2[L7_2]
          L9_2 = L9_2.gang_id
          L8_2 = L8_2(L9_2)
          L5_2 = L8_2
        end
      end
    else
      L6_2 = GetGang
      L7_2 = L3_2
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    end
    if not L5_2 then
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = L2_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.gang_not_found
      L6_2(L7_2, L8_2, L9_2)
      return
    end
    if L4_2 <= 0 then
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = L2_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.invalid_number
      L6_2(L7_2, L8_2, L9_2)
      return
    end
    L6_2 = L5_2.Functions
    L6_2 = L6_2.AddMaxMembers
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = TriggerClientEvent
      L7_2 = "origen_ilegal:ShowNotification"
      L8_2 = L2_2
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.notifications
      L9_2 = L9_2.gang_max_members_added
      L10_2 = L9_2
      L9_2 = L9_2.format
      L11_2 = L4_2
      L12_2 = L5_2.Data
      L12_2 = L12_2.label
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L8_1 = Config
  L8_1 = L8_1.PermissionsCommand
  L8_1 = L8_1.Addgangmember
  L2_1(L3_1, L4_1, L5_1, L6_1, L7_1, L8_1)
end
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = FW_GetPlayer
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_2.PlayerData
  L2_2 = L2_2.citizenid
  L3_2 = PlayerGangData
  L3_2 = L3_2[L2_2]
  if L3_2 then
    return
  end
  L3_2 = playerCreateCache
  L4_2 = L1_2.PlayerData
  L4_2 = L4_2.citizenid
  L3_2[L4_2] = true
  L3_2 = TriggerClientEvent
  L4_2 = "origen_ilegal:ShowNotification"
  L5_2 = A0_2
  L6_2 = Lang
  L7_2 = Config
  L7_2 = L7_2.Locales
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.notifications
  L6_2 = L6_2.gang_permission_granted
  L3_2(L4_2, L5_2, L6_2)
end
L3_1 = exports
L4_1 = "fnGivePermisionGangCreate"
L5_1 = L2_1
L3_1(L4_1, L5_1)
L3_1 = FW_CommandsAdd
L4_1 = Lang
L5_1 = Config
L5_1 = L5_1.Locales
L4_1 = L4_1[L5_1]
L4_1 = L4_1.commands
L4_1 = L4_1.gang
L5_1 = Lang
L6_1 = Config
L6_1 = L6_1.Locales
L5_1 = L5_1[L6_1]
L5_1 = L5_1.commands
L5_1 = L5_1.gang_help
L6_1 = {}
L7_1 = false
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2[1]
  if L2_2 then
    L2_2 = tonumber
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A1_2[1]
      if "me" ~= L2_2 then
        goto lbl_155
      end
    end
    L2_2 = Config
    L2_2 = L2_2.Framework
    if "qb-core" == L2_2 then
      L2_2 = Framework
      L2_2 = L2_2.Functions
      L2_2 = L2_2.HasPermission
      L3_2 = A0_2
      L4_2 = "mod"
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        goto lbl_34
        ::lbl_34::
      end
    end
    L2_2 = Config
    L2_2 = L2_2.Framework
    if "esx" == L2_2 then
      L2_2 = Framework
      L2_2 = L2_2.IsPlayerAdmin
      L3_2 = A0_2
      L2_2 = L2_2(L3_2)
      ::lbl_34::
      if L2_2 then
        L2_2 = FW_GetPlayer
        L3_2 = tonumber
        L4_2 = A1_2[1]
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = A1_2[1]
          L3_2 = "me" == L3_2 and L3_2
        end
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L3_2 = L2_2.PlayerData
          L3_2 = L3_2.citizenid
          L4_2 = PlayerGangData
          L4_2 = L4_2[L3_2]
          if L4_2 then
            L4_2 = GetGang
            L5_2 = PlayerGangData
            L5_2 = L5_2[L3_2]
            L5_2 = L5_2.gang_id
            L4_2 = L4_2(L5_2)
            if L4_2 then
              L5_2 = TriggerClientEvent
              L6_2 = "origen_ilegal:ShowNotification"
              L7_2 = A0_2
              L8_2 = Lang
              L9_2 = Config
              L9_2 = L9_2.Locales
              L8_2 = L8_2[L9_2]
              L8_2 = L8_2.notifications
              L8_2 = L8_2.command_gang_admin
              L9_2 = L8_2
              L8_2 = L8_2.format
              L10_2 = GetPlayerName
              L11_2 = L2_2.PlayerData
              L11_2 = L11_2.source
              L10_2 = L10_2(L11_2)
              L11_2 = L4_2.Data
              L11_2 = L11_2.label
              L12_2 = L4_2.Data
              L12_2 = L12_2.id
              L13_2 = L4_2.Data
              L13_2 = L13_2.grades
              L14_2 = L4_2.Functions
              L14_2 = L14_2.GetPlayer
              L15_2 = L2_2.PlayerData
              L15_2 = L15_2.citizenid
              L14_2 = L14_2(L15_2)
              L14_2 = L14_2.grade
              L13_2 = L13_2[L14_2]
              L13_2 = L13_2.label
              L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
              L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
            else
              L5_2 = TriggerClientEvent
              L6_2 = "origen_ilegal:ShowNotification"
              L7_2 = A0_2
              L8_2 = Lang
              L9_2 = Config
              L9_2 = L9_2.Locales
              L8_2 = L8_2[L9_2]
              L8_2 = L8_2.notifications
              L8_2 = L8_2.in_gang_but_not_exist_player
              L5_2(L6_2, L7_2, L8_2)
            end
          else
            L4_2 = playerCreateCache
            L5_2 = L2_2.PlayerData
            L5_2 = L5_2.citizenid
            L4_2 = L4_2[L5_2]
            if L4_2 then
              L4_2 = TriggerClientEvent
              L5_2 = "origen_ilegal:ShowNotification"
              L6_2 = A0_2
              L7_2 = Lang
              L8_2 = Config
              L8_2 = L8_2.Locales
              L7_2 = L7_2[L8_2]
              L7_2 = L7_2.notifications
              L7_2 = L7_2.gang_permission_granted_user
              L4_2(L5_2, L6_2, L7_2)
            else
              L4_2 = TriggerClientEvent
              L5_2 = "origen_ilegal:ShowNotification"
              L6_2 = A0_2
              L7_2 = Lang
              L8_2 = Config
              L8_2 = L8_2.Locales
              L7_2 = L7_2[L8_2]
              L7_2 = L7_2.notifications
              L7_2 = L7_2.not_gang_or_permission
              L4_2(L5_2, L6_2, L7_2)
            end
          end
        else
          L3_2 = TriggerClientEvent
          L4_2 = "origen_ilegal:ShowNotification"
          L5_2 = A0_2
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.player_not_found
          L3_2(L4_2, L5_2, L6_2)
        end
    end
    else
      L2_2 = TriggerClientEvent
      L3_2 = "origen_ilegal:ShowNotification"
      L4_2 = A0_2
      L5_2 = Lang
      L6_2 = Config
      L6_2 = L6_2.Locales
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.notifications
      L5_2 = L5_2.no_permission
      L2_2(L3_2, L4_2, L5_2)
    end
  ::lbl_155::
  else
    L2_2 = FW_GetPlayer
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.PlayerData
    L3_2 = L3_2.citizenid
    L4_2 = PlayerGangData
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L4_2 = GetGang
      L5_2 = PlayerGangData
      L5_2 = L5_2[L3_2]
      L5_2 = L5_2.gang_id
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = TriggerClientEvent
        L6_2 = "origen_ilegal:ShowNotification"
        L7_2 = A0_2
        L8_2 = Lang
        L9_2 = Config
        L9_2 = L9_2.Locales
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.notifications
        L8_2 = L8_2.command_gang
        L9_2 = L8_2
        L8_2 = L8_2.format
        L10_2 = L4_2.Data
        L10_2 = L10_2.label
        L11_2 = L4_2.Data
        L11_2 = L11_2.grades
        L12_2 = L4_2.Functions
        L12_2 = L12_2.GetPlayer
        L13_2 = L2_2.PlayerData
        L13_2 = L13_2.citizenid
        L12_2 = L12_2(L13_2)
        L12_2 = L12_2.grade
        L11_2 = L11_2[L12_2]
        L11_2 = L11_2.label
        L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2, L11_2)
        L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      else
        L5_2 = TriggerClientEvent
        L6_2 = "origen_ilegal:ShowNotification"
        L7_2 = A0_2
        L8_2 = Lang
        L9_2 = Config
        L9_2 = L9_2.Locales
        L8_2 = L8_2[L9_2]
        L8_2 = L8_2.notifications
        L8_2 = L8_2.in_gang_but_not_exist
        L5_2(L6_2, L7_2, L8_2)
      end
    else
      L4_2 = playerCreateCache
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.citizenid
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L4_2 = TriggerClientEvent
        L5_2 = "origen_ilegal:ShowNotification"
        L6_2 = A0_2
        L7_2 = Lang
        L8_2 = Config
        L8_2 = L8_2.Locales
        L7_2 = L7_2[L8_2]
        L7_2 = L7_2.notifications
        L7_2 = L7_2.gang_permission_granted_player
        L4_2(L5_2, L6_2, L7_2)
      else
        L4_2 = TriggerClientEvent
        L5_2 = "origen_ilegal:ShowNotification"
        L6_2 = A0_2
        L7_2 = Lang
        L8_2 = Config
        L8_2 = L8_2.Locales
        L7_2 = L7_2[L8_2]
        L7_2 = L7_2.notifications
        L7_2 = L7_2.not_gang
        L4_2(L5_2, L6_2, L7_2)
      end
    end
  end
end
L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
L3_1 = FW_CommandsAdd
L4_1 = Lang
L5_1 = Config
L5_1 = L5_1.Locales
L4_1 = L4_1[L5_1]
L4_1 = L4_1.commands
L4_1 = L4_1.create
L5_1 = Lang
L6_1 = Config
L6_1 = L6_1.Locales
L5_1 = L5_1[L6_1]
L5_1 = L5_1.commands
L5_1 = L5_1.create_help
L6_1 = {}
L7_1 = false
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = playerCreateCache
  L4_2 = L2_2.PlayerData
  L4_2 = L4_2.citizenid
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = TriggerClientEvent
    L4_2 = "origen_ilegal:SetupGangCreation"
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = TriggerClientEvent
    L4_2 = "origen_ilegal:ShowNotification"
    L5_2 = A0_2
    L6_2 = Lang
    L7_2 = Config
    L7_2 = L7_2.Locales
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.notifications
    L6_2 = L6_2.no_permission
    L3_2(L4_2, L5_2, L6_2)
  end
end
L3_1(L4_1, L5_1, L6_1, L7_1, L8_1)
L3_1 = RegisterCommand
L4_1 = Config
L4_1 = L4_1.AdminPanel
L4_1 = L4_1.command
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2
  L2_2 = isPlayerStaff
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = TriggerClientEvent
    L3_2 = "origen_ilegal:client:open_ilegal_panel"
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = TriggerClientEvent
    L3_2 = "origen_ilegal:ShowNotification"
    L4_2 = L1_2
    L5_2 = Lang
    L6_2 = Config
    L6_2 = L6_2.Locales
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.notifications
    L5_2 = L5_2.no_permission
    L2_2(L3_2, L4_2, L5_2)
  end
end
L6_1 = false
L3_1(L4_1, L5_1, L6_1)


