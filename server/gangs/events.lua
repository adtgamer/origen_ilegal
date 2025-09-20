local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:PlayerLoaded"
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L0_2 = source
  L1_2 = FW_GetPlayer
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_2.PlayerData
  L2_2 = L2_2.citizenid
  L3_2 = GetResourceState
  L4_2 = "qs-base"
  L3_2 = L3_2(L4_2)
  L4_2 = PlayerGangData
  L4_2 = L4_2[L2_2]
  if not L4_2 then
    return
  end
  if "starting" == L3_2 or "started" == L3_2 then
    L4_2 = Wait
    L5_2 = 5000
    L4_2(L5_2)
  end
  L4_2 = PlayerGangData
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L4_2 = PlayerGangData
    L4_2 = L4_2[L2_2]
    L4_2 = L4_2.gang_id
    if L4_2 then
      goto lbl_35
    end
  end
  L4_2 = nil
  ::lbl_35::
  L5_2 = GetGang
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L5_2.Functions
    L6_2 = L6_2.GetPlayer
    L7_2 = L1_2.PlayerData
    L7_2 = L7_2.citizenid
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_63
    end
  end
  L6_2 = "Not Gang"
  if L5_2 then
    L6_2 = "Exited"
  end
  L7_2 = debugPrint
  L8_2 = "Gang not found for player: "
  L9_2 = L1_2.PlayerData
  L9_2 = L9_2.citizenid
  L10_2 = " ("
  L11_2 = L4_2
  L12_2 = ", "
  L13_2 = L6_2
  L14_2 = ")"
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
  L7_2(L8_2)
  goto lbl_78
  ::lbl_63::
  L6_2 = debugPrint
  L7_2 = "Gang found for player: "
  L8_2 = L1_2.PlayerData
  L8_2 = L8_2.citizenid
  L9_2 = " ("
  L10_2 = L4_2
  L11_2 = ")"
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L6_2(L7_2)
  L6_2 = TriggerClientEvent
  L7_2 = "origen_ilegal:client:OnGangUpdate"
  L8_2 = L1_2.PlayerData
  L8_2 = L8_2.source
  L9_2 = L5_2.Data
  L6_2(L7_2, L8_2, L9_2)
  ::lbl_78::
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "txAdmin:events:scheduledRestart"
function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2.secondsRemaining
  if 5 == L1_2 then
    L1_2 = SaveGangs
    L1_2()
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:CreateTerritory"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = FW_GetPlayer
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.PlayerData
  L2_2 = L2_2.citizenid
  if L1_2 then
    L3_2 = PlayerGangData
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L3_2 = GetGang
      L4_2 = PlayerGangData
      L4_2 = L4_2[L2_2]
      L4_2 = L4_2.gang_id
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L3_2.Functions
        L4_2 = L4_2.CreateTerritory
        L5_2 = A0_2
        L4_2(L5_2)
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:CreateGang"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A1_2.name = nil
  L2_2 = A1_2.label
  if L2_2 then
    L2_2 = A1_2.color
    if L2_2 then
      L2_2 = A1_2.grades
      if L2_2 then
        L2_2 = GetGang
        L3_2 = GenerateGangId
        L4_2 = A1_2.label
        L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
        L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
        if not L2_2 then
          goto lbl_20
        end
      end
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_20::
  L2_2 = false
  L3_2 = pairs
  L4_2 = A1_2.grades
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2.boss
    if L9_2 then
      L2_2 = L7_2
    end
  end
  L3_2 = CreateGang
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.Functions
  L4_2 = L4_2.Save
  L4_2()
  L4_2 = FW_GetPlayer
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = playerCreateCache
    L6_2 = L4_2.PlayerData
    L6_2 = L6_2.citizenid
    L5_2[L6_2] = nil
    if L2_2 then
      L5_2 = L3_2.Functions
      L5_2 = L5_2.AddPlayer
      L6_2 = L4_2.PlayerData
      L6_2 = L6_2.citizenid
      L7_2 = L4_2.PlayerData
      L7_2 = L7_2.charinfo
      L7_2 = L7_2.firstname
      L8_2 = " "
      L9_2 = L4_2.PlayerData
      L9_2 = L9_2.charinfo
      L9_2 = L9_2.lastname
      L7_2 = L7_2 .. L8_2 .. L9_2
      L8_2 = tostring
      L9_2 = L2_2
      L8_2, L9_2 = L8_2(L9_2)
      L5_2(L6_2, L7_2, L8_2, L9_2)
      L5_2 = TriggerClientEvent
      L6_2 = "origen_ilegal:client:SetupFirstTerritory"
      L7_2 = A0_2
      L5_2(L6_2, L7_2)
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetGang"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.PlayerData
  L3_2 = L3_2.citizenid
  L4_2 = PlayerGangData
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = GetGang
  L5_2 = A1_2.gang
  if not L5_2 then
    L5_2 = PlayerGangData
    L5_2 = L5_2[L3_2]
    L5_2 = L5_2.gang_id
  end
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2.admin
    if not L5_2 then
      L5_2 = L4_2.Functions
      L5_2 = L5_2.GetPlayer
      L6_2 = L2_2.PlayerData
      L6_2 = L6_2.citizenid
      L5_2 = L5_2(L6_2)
      L2_2 = L5_2
      L5_2 = L4_2.Functions
      L5_2 = L5_2.GetAllPlayers
      L5_2 = L5_2()
      L6_2 = 1
      L7_2 = #L5_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = L5_2[L9_2]
        L10_2 = L10_2.citizenid
        L11_2 = FW_GetPlayerFromCitizenid
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L12_2 = L5_2[L9_2]
          L13_2 = L11_2.PlayerData
          L13_2 = L13_2.phone
          L12_2.phone = L13_2
        end
      end
      L6_2 = {}
      L7_2 = L4_2.Data
      L6_2.gang = L7_2
      L7_2 = L2_2.grade
      L6_2.grade = L7_2
      return L6_2
    else
      L5_2 = L4_2.Data
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:SendInvite"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.PlayerData
    L3_2 = L3_2.citizenid
    L4_2 = GetGang
    L5_2 = PlayerGangData
    L5_2 = L5_2[L3_2]
    L5_2 = L5_2.gang_id
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L4_2.Functions
      L5_2 = L5_2.InvitePlayer
      L6_2 = A1_2.citizenid
      L7_2 = A1_2.grade
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = {}
        L5_2.success = true
        L6_2 = Lang
        L7_2 = Config
        L7_2 = L7_2.Locales
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.notifications
        L6_2 = L6_2.invite_sent
        L5_2.message = L6_2
        return L5_2
      end
    end
  end
  L3_2 = {}
  L3_2.success = false
  L4_2 = Lang
  L5_2 = Config
  L5_2 = L5_2.Locales
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.notifications
  L4_2 = L4_2.error
  L3_2.message = L4_2
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:AcceptInvite"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = A1_2.id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.AddPlayer
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.citizenid
      L6_2 = L2_2.PlayerData
      L6_2 = L6_2.charinfo
      L6_2 = L6_2.firstname
      L7_2 = " "
      L8_2 = L2_2.PlayerData
      L8_2 = L8_2.charinfo
      L8_2 = L8_2.lastname
      L6_2 = L6_2 .. L7_2 .. L8_2
      L7_2 = tostring
      L8_2 = A1_2.grade
      L7_2, L8_2 = L7_2(L8_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:KickPlayer"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2.citizenid
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    if L3_2 ~= L4_2 then
      L3_2 = GetGang
      L4_2 = PlayerGangData
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.citizenid
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.gang_id
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = tonumber
        L5_2 = PlayerGangData
        L6_2 = L2_2.PlayerData
        L6_2 = L6_2.citizenid
        L5_2 = L5_2[L6_2]
        L5_2 = L5_2.grade
        L4_2 = L4_2(L5_2)
        L5_2 = tonumber
        L6_2 = PlayerGangData
        L7_2 = A1_2.citizenid
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.grade
        L5_2 = L5_2(L6_2)
        if L4_2 >= L5_2 then
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.cant_kick_player
          return L6_2
        end
        L6_2 = L3_2.Functions
        L6_2 = L6_2.RemovePlayer
        L7_2 = A1_2.citizenid
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = true
          return L6_2
        end
      end
  end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.cannotexpelyourself
    return L3_2
  end
  L3_2 = Lang
  L4_2 = Config
  L4_2 = L4_2.Locales
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.notifications
  L3_2 = L3_2.error
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:ModifyPlayer"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2.citizenid
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    if L3_2 ~= L4_2 then
      L3_2 = GetGang
      L4_2 = PlayerGangData
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.citizenid
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.gang_id
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = tonumber
        L5_2 = PlayerGangData
        L6_2 = L2_2.PlayerData
        L6_2 = L6_2.citizenid
        L5_2 = L5_2[L6_2]
        L5_2 = L5_2.grade
        L4_2 = L4_2(L5_2)
        L5_2 = tonumber
        L6_2 = PlayerGangData
        L7_2 = A1_2.citizenid
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.grade
        L5_2 = L5_2(L6_2)
        if L4_2 >= L5_2 then
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.cant_modify_player
          return L6_2
        end
        L6_2 = L3_2.Functions
        L6_2 = L6_2.ModifyPlayer
        L7_2 = A1_2.citizenid
        L8_2 = A1_2.grade
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L6_2 = true
          return L6_2
        end
      end
  end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.nochgownrank
    return L3_2
  end
  L3_2 = Lang
  L4_2 = Config
  L4_2 = L4_2.Locales
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.notifications
  L3_2 = L3_2.error
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:ChangeLabel"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.ChangeLabel
      L5_2 = A1_2.label
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:ChangeColor"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.ChangeColor
      L5_2 = A1_2.color
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:ChangeLogo"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.ChangeLogo
      L5_2 = A1_2.logo
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:ChangeFocus"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.ChangeFocus
      L5_2 = A1_2.focus
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:UpdateGrade"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.UpdateGrade
      L5_2 = A1_2.grade
      L6_2 = A1_2.attr
      L7_2 = A1_2.value
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if L4_2 then
        L4_2 = true
        return L4_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:AddGrade"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.AddGrade
      L5_2 = A1_2.data
      return L4_2(L5_2)
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:RemoveGrade"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.GetPlayer
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.citizenid
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2.grade
      L6_2 = A1_2.grade
      if L5_2 ~= L6_2 then
        L5_2 = L3_2.Functions
        L5_2 = L5_2.RemoveGrade
        L6_2 = A1_2.grade
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = true
          return L5_2
        end
      else
        L5_2 = Lang
        L6_2 = Config
        L6_2 = L6_2.Locales
        L5_2 = L5_2[L6_2]
        L5_2 = L5_2.notifications
        L5_2 = L5_2.nodelownrank
        return L5_2
      end
    end
  end
  L3_2 = Lang
  L4_2 = Config
  L4_2 = L4_2.Locales
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.notifications
  L3_2 = L3_2.error
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:TryMoveNPC"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Functions
      L4_2 = L4_2.GetTerritory
      L5_2 = A1_2.territorycode
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = 1
        L6_2 = L4_2.npcs
        L6_2 = #L6_2
        L7_2 = 1
        for L8_2 = L5_2, L6_2, L7_2 do
          L9_2 = L4_2.npcs
          L9_2 = L9_2[L8_2]
          L9_2 = L9_2.code
          L10_2 = A1_2.npccode
          if L9_2 == L10_2 then
            L9_2 = L4_2.npcs
            L9_2 = L9_2[L8_2]
            L9_2 = L9_2.coords
            L10_2 = L4_2
            return L9_2, L10_2
          end
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:MoveNPC"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = FW_GetPlayer
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L6_2 = L3_2.PlayerData
  L6_2 = L6_2.citizenid
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.Functions
    L5_2 = L5_2.GetTerritory
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2.Functions
      L6_2 = L6_2.MoveNPC
      L7_2 = A0_2
      L8_2 = A1_2
      L9_2 = A2_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:UpdateNpcAnim"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.PlayerData
  L3_2 = L3_2.citizenid
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = json
    L5_2 = L5_2.decode
    L6_2 = LoadResourceFile
    L7_2 = "origen_ilegal"
    L8_2 = "anims.json"
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    if L5_2 then
      L6_2 = 1
      L7_2 = #L5_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = L5_2[L9_2]
        L10_2 = L10_2.subtitle
        L11_2 = L10_2
        L10_2 = L10_2.gsub
        L12_2 = "/"
        L13_2 = ""
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = A1_2.anim
        L12_2 = L11_2
        L11_2 = L11_2.gsub
        L13_2 = "/"
        L14_2 = ""
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L10_2 == L11_2 then
          L10_2 = L5_2[L9_2]
          L10_2 = L10_2.scenarios
          if L10_2 then
            L10_2 = L5_2[L9_2]
            L10_2 = L10_2.scenarios
            L10_2 = L10_2.scene
            if L10_2 then
              goto lbl_53
            end
          end
          L10_2 = L5_2[L9_2]
          L10_2 = L10_2.dances
          if not L10_2 then
            L10_2 = false
          end
          ::lbl_53::
          L11_2 = L4_2.Functions
          L11_2 = L11_2.UpdateNpcAnim
          L12_2 = A1_2.territory
          L13_2 = A1_2.code
          L14_2 = L10_2
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = true
          return L11_2
        end
      end
    end
    L6_2 = Lang
    L7_2 = Config
    L7_2 = L7_2.Locales
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.notifications
    L6_2 = L6_2.anomnotfound
    return L6_2
  end
  L5_2 = Lang
  L6_2 = Config
  L6_2 = L6_2.Locales
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.notifications
  L5_2 = L5_2.gangnotfound
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:UpdateNpcSpeech"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.PlayerData
  L3_2 = L3_2.citizenid
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.Functions
    L5_2 = L5_2.UpdateNpcSpeech
    L6_2 = A1_2.territory
    L7_2 = A1_2.code
    L8_2 = A1_2.speech
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = true
      return L5_2
    end
    L5_2 = Lang
    L6_2 = Config
    L6_2 = L6_2.Locales
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.notifications
    L5_2 = L5_2.error
    return L5_2
  end
  L5_2 = Lang
  L6_2 = Config
  L6_2 = L6_2.Locales
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.notifications
  L5_2 = L5_2.gangnotfound
  return L5_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:AddTerritoryMarker"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = FW_GetPlayer
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L6_2 = L3_2.PlayerData
  L6_2 = L6_2.citizenid
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.Functions
    L5_2 = L5_2.AddTerritoryMarker
    L6_2 = A0_2
    L7_2 = {}
    L8_2 = A2_2.x
    L7_2.x = L8_2
    L8_2 = A2_2.y
    L7_2.y = L8_2
    L8_2 = A2_2.z
    L7_2.z = L8_2
    L8_2 = A2_2.w
    L7_2.w = L8_2
    L7_2.type = A1_2
    L5_2(L6_2, L7_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:UpdateTerritoryMarker"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = FW_GetPlayer
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L6_2 = L3_2.PlayerData
  L6_2 = L6_2.citizenid
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.Functions
    L5_2 = L5_2.UpdateTerritoryMarker
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2(L6_2, L7_2, L8_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetTerritory"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.Functions
    L4_2 = L4_2.GetTerritory
    L5_2 = A1_2
    return L4_2(L5_2)
  end
  L4_2 = false
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetGangDocuments"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = FW_GetPlayer
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = GetGang
  L3_2 = PlayerGangData
  L4_2 = L1_2.PlayerData
  L4_2 = L4_2.citizenid
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.gang_id
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = MySQL
    L3_2 = L3_2.query
    L3_2 = L3_2.await
    L4_2 = "SELECT id, title, author, date FROM origen_ilegal_documents WHERE gangid = ?"
    L5_2 = {}
    L6_2 = L2_2.Data
    L6_2 = L6_2.id
    L5_2[1] = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    return L3_2
  end
  L3_2 = false
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetGangDocument"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = MySQL
    L4_2 = L4_2.query
    L4_2 = L4_2.await
    L5_2 = "SELECT * FROM origen_ilegal_documents WHERE id = ?"
    L6_2 = {}
    L7_2 = A1_2.id
    L6_2[1] = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2[1]
    if L5_2 then
      L5_2 = L4_2[1]
      L6_2 = MySQL
      L6_2 = L6_2.query
      L6_2 = L6_2.await
      L7_2 = "SELECT * FROM origen_ilegal_notes WHERE documentid = ?"
      L8_2 = {}
      L9_2 = A1_2.id
      L8_2[1] = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.notes = L6_2
      L5_2 = L4_2[1]
      return L5_2
    end
  end
  L4_2 = false
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:CreateGangDocument"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.charinfo
    L4_2 = L4_2.firstname
    L5_2 = " "
    L6_2 = L2_2.PlayerData
    L6_2 = L6_2.charinfo
    L6_2 = L6_2.lastname
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = MySQL
    L5_2 = L5_2.query
    L5_2 = L5_2.await
    L6_2 = "INSERT INTO origen_ilegal_documents (gangid, title, author) VALUES (?, ?, ?)"
    L7_2 = {}
    L8_2 = L3_2.Data
    L8_2 = L8_2.id
    L9_2 = "Document without title"
    L10_2 = L4_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.insertId
    L6_2 = {}
    L6_2.id = L5_2
    L6_2.author = L4_2
    L7_2 = os
    L7_2 = L7_2.time
    L7_2 = L7_2()
    L7_2 = L7_2 * 1000
    L6_2.date = L7_2
    return L6_2
  end
  L4_2 = false
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:DeleteGangDocument"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "DELETE FROM origen_ilegal_documents WHERE id = ?"
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.affectedRows
  L2_2 = L2_2 > 0
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:UpdateGangDocument"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "UPDATE origen_ilegal_documents SET `"
  L4_2 = A1_2.key
  L5_2 = "` = ? WHERE id = ?"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = {}
  L5_2 = A1_2.value
  L6_2 = A1_2.documentid
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.affectedRows
  L2_2 = L2_2 > 0
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:CreateGangNote"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.charinfo
    L4_2 = L4_2.firstname
    L5_2 = " "
    L6_2 = L2_2.PlayerData
    L6_2 = L6_2.charinfo
    L6_2 = L6_2.lastname
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = MySQL
    L5_2 = L5_2.query
    L5_2 = L5_2.await
    L6_2 = "INSERT INTO origen_ilegal_notes (documentid, title, description, author) VALUES (?, ?, ?, ?)"
    L7_2 = {}
    L8_2 = A1_2.documentid
    L9_2 = A1_2.title
    L10_2 = A1_2.description
    L11_2 = L4_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.insertId
    L6_2 = {}
    L6_2.id = L5_2
    L6_2.author = L4_2
    L7_2 = os
    L7_2 = L7_2.time
    L7_2 = L7_2()
    L7_2 = L7_2 * 1000
    L6_2.date = L7_2
    return L6_2
  end
  L4_2 = false
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:DeleteGangNote"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "DELETE FROM origen_ilegal_notes WHERE id = ?"
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.affectedRows
  L2_2 = L2_2 > 0
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:UpdateGangNote"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "UPDATE origen_ilegal_notes SET `"
  L4_2 = A1_2.key
  L5_2 = "` = ? WHERE id = ?"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = {}
  L5_2 = A1_2.value
  L6_2 = A1_2.noteid
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.affectedRows
  L2_2 = L2_2 > 0
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:HasGangPermission"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = false
    L5_2 = type
    L6_2 = A1_2
    L5_2 = L5_2(L6_2)
    if "table" == L5_2 then
      L5_2 = 1
      L6_2 = #A1_2
      L7_2 = 1
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = L3_2.Functions
        L9_2 = L9_2.HasPermission
        L10_2 = L2_2.PlayerData
        L10_2 = L10_2.citizenid
        L11_2 = v
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L4_2 = true
          break
        end
      end
    else
      L5_2 = L3_2.Functions
      L5_2 = L5_2.HasPermission
      L6_2 = L2_2.PlayerData
      L6_2 = L6_2.citizenid
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L4_2 = true
      end
    end
    return L4_2
  end
  L4_2 = false
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:UpdateNpcClothing"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = FW_GetPlayer
  L3_2 = source
  L2_2 = L2_2(L3_2)
  L3_2 = GetGang
  L4_2 = PlayerGangData
  L5_2 = L2_2.PlayerData
  L5_2 = L5_2.citizenid
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.gang_id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.Functions
    L4_2 = L4_2.UpdateNpcClothing
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:NotifyGang"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = GetGang
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.Functions
    L3_2 = L3_2.TriggerClientEvent
    L4_2 = "origen_ilegal:ShowNotification"
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:DiscoverTerritory"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = GetGang
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = FW_GetPlayer
  L4_2 = source
  L3_2 = L3_2(L4_2)
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L6_2 = L3_2.PlayerData
  L6_2 = L6_2.citizenid
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L2_2 and L4_2 then
    L5_2 = L2_2.Functions
    L5_2 = L5_2.GetTerritoryByCoords
    L6_2 = vector3
    L7_2 = A1_2.x
    L8_2 = A1_2.y
    L9_2 = A1_2.z
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    if L5_2 then
      L6_2 = L4_2.Functions
      L6_2 = L6_2.Discover
      L7_2 = {}
      L8_2 = L5_2.coords
      L7_2.coords = L8_2
      L8_2 = L5_2.name
      L7_2.name = L8_2
      L8_2 = L2_2.Data
      L8_2 = L8_2.color
      L7_2.color = L8_2
      L8_2 = L5_2.code
      L7_2.code = L8_2
      L6_2(L7_2)
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:IsDiscoveredAndMin"
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = GetGang
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = FW_GetPlayer
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetGang
  L6_2 = PlayerGangData
  L7_2 = L4_2.PlayerData
  L7_2 = L7_2.citizenid
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.gang_id
  L5_2 = L5_2(L6_2)
  if L3_2 and L5_2 then
    L6_2 = L3_2.Data
    L6_2 = L6_2.id
    L7_2 = L5_2.Data
    L7_2 = L7_2.id
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
    L6_2 = L3_2.Functions
    L6_2 = L6_2.GetConnectedPlayers
    L6_2 = L6_2()
    L6_2 = #L6_2
    L7_2 = Config
    L7_2 = L7_2.Gangs
    L7_2 = L7_2.MinPlySpray
    if L6_2 < L7_2 then
      L6_2 = AddItem
      L7_2 = L4_2
      L8_2 = "graffiti"
      L9_2 = 1
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = "No hay suficientes miembros en la banda rival"
      return L6_2
    end
    L6_2 = L3_2.Functions
    L6_2 = L6_2.GetTerritoryByCoords
    L7_2 = vector3
    L8_2 = A2_2.x
    L9_2 = A2_2.y
    L10_2 = A2_2.z
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2, L10_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    if L6_2 then
      L7_2 = true
      return L7_2
    end
  end
  L6_2 = "No has descubierto este graffiti"
  return L6_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:CreateNPC"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = FW_GetPlayer
  L3_2 = source
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = PlayerGangData
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = GetGang
      L4_2 = PlayerGangData
      L5_2 = L2_2.PlayerData
      L5_2 = L5_2.citizenid
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.gang_id
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L3_2.Functions
        L4_2 = L4_2.AddNPC
        L5_2 = A0_2
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:CallMainNPC"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = FW_GetPlayer
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = GetGang
    L4_2 = PlayerGangData
    L5_2 = L2_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.gang_id
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.Data
      L4_2 = L4_2.territories
      if L4_2 then
        L4_2 = 1
        L5_2 = L3_2.Data
        L5_2 = L5_2.territories
        L5_2 = #L5_2
        L6_2 = 1
        for L7_2 = L4_2, L5_2, L6_2 do
          L8_2 = L3_2.Data
          L8_2 = L8_2.territories
          L8_2 = L8_2[L7_2]
          L8_2 = L8_2.npcs
          if L8_2 then
            L8_2 = 1
            L9_2 = L3_2.Data
            L9_2 = L9_2.territories
            L9_2 = L9_2[L7_2]
            L9_2 = L9_2.npcs
            L9_2 = #L9_2
            L10_2 = 1
            for L11_2 = L8_2, L9_2, L10_2 do
              L12_2 = NetworkGetEntityFromNetworkId
              L13_2 = L3_2.Data
              L13_2 = L13_2.territories
              L13_2 = L13_2[L7_2]
              L13_2 = L13_2.npcs
              L13_2 = L13_2[L11_2]
              L13_2 = L13_2.net
              L12_2 = L12_2(L13_2)
              L13_2 = DoesEntityExist
              L14_2 = L12_2
              L13_2 = L13_2(L14_2)
              if not L13_2 then
                L13_2 = L3_2.Functions
                L13_2 = L13_2.SetupNPCs
                L14_2 = {}
                L15_2 = L3_2.Data
                L15_2 = L15_2.territories
                L15_2 = L15_2[L7_2]
                L15_2 = L15_2.npcs
                L15_2 = L15_2[L11_2]
                L14_2[1] = L15_2
                L13_2(L14_2)
                L13_2 = true
                return L13_2
              else
                L13_2 = GetEntityHealth
                L14_2 = L12_2
                L13_2 = L13_2(L14_2)
                if L13_2 < 5 then
                  L13_2 = DeleteEntity
                  L14_2 = L12_2
                  L13_2(L14_2)
                  L13_2 = L3_2.Functions
                  L13_2 = L13_2.SetupNPCs
                  L14_2 = {}
                  L15_2 = L3_2.Data
                  L15_2 = L15_2.territories
                  L15_2 = L15_2[L7_2]
                  L15_2 = L15_2.npcs
                  L15_2 = L15_2[L11_2]
                  L14_2[1] = L15_2
                  L13_2(L14_2)
                  L13_2 = true
                  return L13_2
                else
                  L13_2 = Lang
                  L14_2 = Config
                  L14_2 = L14_2.Locales
                  L13_2 = L13_2[L14_2]
                  L13_2 = L13_2.notifications
                  L13_2 = L13_2.npcalreadyexist
                  return L13_2
                end
              end
            end
          end
        end
      end
    else
      L4_2 = Lang
      L5_2 = Config
      L5_2 = L5_2.Locales
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.notifications
      L4_2 = L4_2.error
      return L4_2
    end
  else
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.error
    return L3_2
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:MarkerPay"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    if A0_3 then
      L1_3 = true
      return L1_3
    else
      L1_3 = TriggerClientEvent
      L2_3 = "origen_ilegal:ShowNotification"
      L3_3 = L2_2
      L4_3 = Lang
      L5_3 = Config
      L5_3 = L5_3.Locales
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.notifications
      L4_3 = L4_3.no_money
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = false
      return L1_3
    end
  end
  L4_2 = Config
  L4_2 = L4_2.PayWithBlackMoney
  L4_2 = L4_2.labs
  if L4_2 then
    L4_2 = Custom
    L4_2 = L4_2.RemoveBlackMoney
    L5_2 = L2_2
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L3_2
      L5_2 = true
      return L4_2(L5_2)
    else
      L4_2 = L3_2
      L5_2 = false
      return L4_2(L5_2)
    end
  else
    L4_2 = Custom
    L4_2 = L4_2.RemoveMoney
    L5_2 = L2_2
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L3_2
      L5_2 = true
      return L4_2(L5_2)
    else
      L4_2 = L3_2
      L5_2 = false
      return L4_2(L5_2)
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:SuccessRob"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = FW_GetPlayer
  L2_2 = source
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = PlayerGangData
    L3_2 = L1_2.PlayerData
    L3_2 = L3_2.citizenid
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.gang_id
    if L2_2 then
      L2_2 = GetGang
      L3_2 = PlayerGangData
      L4_2 = L1_2.PlayerData
      L4_2 = L4_2.citizenid
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.gang_id
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.stats
        L3_2 = L3_2[A0_2]
        if L3_2 then
          L3_2 = L2_2.Functions
          L3_2 = L3_2.SetStat
          L4_2 = A0_2
          L5_2 = {}
          L6_2 = L2_2.Data
          L6_2 = L6_2.stats
          L6_2 = L6_2[A0_2]
          L6_2 = L6_2.failed
          L5_2.failed = L6_2
          L6_2 = L2_2.Data
          L6_2 = L6_2.stats
          L6_2 = L6_2[A0_2]
          L6_2 = L6_2.success
          L6_2 = L6_2 + 1
          L5_2.success = L6_2
          L3_2(L4_2, L5_2)
        else
          L3_2 = L2_2.Functions
          L3_2 = L3_2.SetStat
          L4_2 = A0_2
          L5_2 = {}
          L5_2.failed = 0
          L5_2.success = 1
          L3_2(L4_2, L5_2)
        end
        L3_2 = L2_2.Functions
        L3_2 = L3_2.AddExperience
        L4_2 = Config
        L4_2 = L4_2.Gangs
        L4_2 = L4_2.Activity
        L4_2 = L4_2[A0_2]
        L4_2 = L4_2.xp
        L5_2 = A0_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:FailedRob"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = FW_GetPlayer
  L2_2 = source
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = PlayerGangData
    L3_2 = L1_2.PlayerData
    L3_2 = L3_2.citizenid
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.gang_id
    if L2_2 then
      L2_2 = GetGang
      L3_2 = PlayerGangData
      L4_2 = L1_2.PlayerData
      L4_2 = L4_2.citizenid
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.gang_id
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = L2_2.Data
        L3_2 = L3_2.stats
        L3_2 = L3_2[A0_2]
        if L3_2 then
          L3_2 = L2_2.Functions
          L3_2 = L3_2.SetStat
          L4_2 = A0_2
          L5_2 = {}
          L6_2 = L2_2.Data
          L6_2 = L6_2.stats
          L6_2 = L6_2[A0_2]
          L6_2 = L6_2.failed
          L6_2 = L6_2 + 1
          L5_2.failed = L6_2
          L6_2 = L2_2.Data
          L6_2 = L6_2.stats
          L6_2 = L6_2[A0_2]
          L6_2 = L6_2.success
          L5_2.success = L6_2
          L3_2(L4_2, L5_2)
        else
          L3_2 = L2_2.Functions
          L3_2 = L3_2.SetStat
          L4_2 = A0_2
          L5_2 = {}
          L5_2.failed = 1
          L5_2.success = 0
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetGangCams"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = FW_GetPlayer
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = GetGang
  L5_2 = PlayerGangData
  L6_2 = L3_2.PlayerData
  L6_2 = L6_2.citizenid
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.gang_id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = 1
    L6_2 = L4_2.Data
    L6_2 = L6_2.territories
    L6_2 = #L6_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = 1
      L10_2 = L4_2.Data
      L10_2 = L10_2.territories
      L10_2 = L10_2[L8_2]
      L10_2 = L10_2.markers
      L10_2 = #L10_2
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L13_2 = Config
        L13_2 = L13_2.Labs
        L14_2 = L4_2.Data
        L14_2 = L14_2.territories
        L14_2 = L14_2[L8_2]
        L14_2 = L14_2.markers
        L14_2 = L14_2[L12_2]
        L14_2 = L14_2.type
        L13_2 = L13_2[L14_2]
        if L13_2 then
          L13_2 = Config
          L13_2 = L13_2.Labs
          L14_2 = L4_2.Data
          L14_2 = L14_2.territories
          L14_2 = L14_2[L8_2]
          L14_2 = L14_2.markers
          L14_2 = L14_2[L12_2]
          L14_2 = L14_2.type
          L13_2 = L13_2[L14_2]
          L13_2 = L13_2.Cameras
          if L13_2 then
            L13_2 = Config
            L13_2 = L13_2.Labs
            L14_2 = L4_2.Data
            L14_2 = L14_2.territories
            L14_2 = L14_2[L8_2]
            L14_2 = L14_2.markers
            L14_2 = L14_2[L12_2]
            L14_2 = L14_2.type
            L13_2 = L13_2[L14_2]
            L13_2 = L13_2.Cameras
            L13_2 = #L13_2
            if L13_2 > 0 then
              L13_2 = GetLab
              L14_2 = L4_2.Data
              L14_2 = L14_2.territories
              L14_2 = L14_2[L8_2]
              L14_2 = L14_2.markers
              L14_2 = L14_2[L12_2]
              L14_2 = L14_2.code
              L13_2 = L13_2(L14_2)
              if L13_2 then
                L14_2 = L13_2.Data
                if L14_2 then
                  L14_2 = L13_2.Data
                  L14_2 = L14_2.ipl
                  if L14_2 then
                    L14_2 = L13_2.Data
                    L14_2 = L14_2.ipl
                    L14_2 = L14_2.cams
                    if L14_2 then
                      L14_2 = table
                      L14_2 = L14_2.insert
                      L15_2 = L2_2
                      L16_2 = {}
                      L17_2 = Config
                      L17_2 = L17_2.Gangs
                      L17_2 = L17_2.Markers
                      L18_2 = L4_2.Data
                      L18_2 = L18_2.territories
                      L18_2 = L18_2[L8_2]
                      L18_2 = L18_2.markers
                      L18_2 = L18_2[L12_2]
                      L18_2 = L18_2.type
                      L17_2 = L17_2[L18_2]
                      L17_2 = L17_2.label
                      L18_2 = " en "
                      L19_2 = L4_2.Data
                      L19_2 = L19_2.territories
                      L19_2 = L19_2[L8_2]
                      L19_2 = L19_2.name
                      L17_2 = L17_2 .. L18_2 .. L19_2
                      L16_2.title = L17_2
                      L16_2.cams = "LabCams"
                      L17_2 = L4_2.Data
                      L17_2 = L17_2.territories
                      L17_2 = L17_2[L8_2]
                      L17_2 = L17_2.markers
                      L17_2 = L17_2[L12_2]
                      L17_2 = L17_2.code
                      L16_2.code = L17_2
                      L17_2 = L4_2.Data
                      L17_2 = L17_2.territories
                      L17_2 = L17_2[L8_2]
                      L17_2 = L17_2.markers
                      L17_2 = L17_2[L12_2]
                      L17_2 = L17_2.type
                      L16_2.type = L17_2
                      L14_2(L15_2, L16_2)
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = Config
L0_1 = L0_1.ox_inventory_qb
if L0_1 then
  L0_1 = exports
  L1_1 = "mapterritories"
  function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
    L5_2 = A2_2.id
    L6_2 = FW_GetPlayer
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L7_2 = PlayerGangData
    L8_2 = L6_2.PlayerData
    L8_2 = L8_2.citizenid
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = TriggerClientEvent
      L8_2 = "origen_ilegal:ShowNotification"
      L9_2 = L5_2
      L10_2 = Lang
      L11_2 = Config
      L11_2 = L11_2.Locales
      L10_2 = L10_2[L11_2]
      L10_2 = L10_2.notifications
      L10_2 = L10_2.not_gang
      L7_2(L8_2, L9_2, L10_2)
      return
    end
    L7_2 = GetGang
    L8_2 = PlayerGangData
    L9_2 = L6_2.PlayerData
    L9_2 = L9_2.citizenid
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.gang_id
    L7_2 = L7_2(L8_2)
    L8_2 = TriggerClientEvent
    L9_2 = "origen_ilegal:client:ShowTerritories"
    L10_2 = L5_2
    L11_2 = L7_2.Data
    L11_2 = L11_2.territories
    L12_2 = L7_2.Data
    L12_2 = L12_2.discovered
    L13_2 = L7_2.Data
    L13_2 = L13_2.color
    L14_2 = Config
    L14_2 = L14_2.Gangs
    L14_2 = L14_2.TerritoryRadius
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L0_1(L1_1, L2_1)
else
  L0_1 = FW_CreateUseableItem
  L1_1 = "mapterritories"
  function L2_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L1_2 = FW_GetPlayer
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = PlayerGangData
      L3_2 = L1_2.PlayerData
      L3_2 = L3_2.citizenid
      L2_2 = L2_2[L3_2]
      L2_2 = L2_2.gang_id
      if L2_2 then
        L2_2 = GetGang
        L3_2 = PlayerGangData
        L4_2 = L1_2.PlayerData
        L4_2 = L4_2.citizenid
        L3_2 = L3_2[L4_2]
        L3_2 = L3_2.gang_id
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L3_2 = TriggerClientEvent
          L4_2 = "origen_ilegal:client:ShowTerritories"
          L5_2 = A0_2
          L6_2 = L2_2.Data
          L6_2 = L6_2.territories
          L7_2 = L2_2.Data
          L7_2 = L7_2.discovered
          L8_2 = L2_2.Data
          L8_2 = L8_2.color
          L9_2 = Config
          L9_2 = L9_2.Gangs
          L9_2 = L9_2.TerritoryRadius
          L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
        end
      end
    end
  end
  L0_1(L1_1, L2_1)
end
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetSprayPrice"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = FW_GetPlayer
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = PlayerGangData
    L3_2 = L1_2.PlayerData
    L3_2 = L3_2.citizenid
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.gang_id
    if L2_2 then
      L2_2 = GetGang
      L3_2 = PlayerGangData
      L4_2 = L1_2.PlayerData
      L4_2 = L4_2.citizenid
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.gang_id
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L3_2 = Config
        L3_2 = L3_2.Spray
        L3_2 = L3_2.NPC
        L3_2 = L3_2.increment
        L3_2 = L3_2.enabled
        if L3_2 then
          L3_2 = L2_2.Data
          L3_2 = L3_2.metadata
          L3_2 = L3_2.spraysbuyed
          if L3_2 then
            L3_2 = math
            L3_2 = L3_2.floor
            L4_2 = Config
            L4_2 = L4_2.Spray
            L4_2 = L4_2.NPC
            L4_2 = L4_2.price
            L5_2 = Config
            L5_2 = L5_2.Spray
            L5_2 = L5_2.NPC
            L5_2 = L5_2.increment
            L5_2 = L5_2.multiplier
            L6_2 = L2_2.Data
            L6_2 = L6_2.metadata
            L6_2 = L6_2.spraysbuyed
            L5_2 = L5_2 ^ L6_2
            L4_2 = L4_2 * L5_2
            return L3_2(L4_2)
        end
        else
          L3_2 = math
          L3_2 = L3_2.floor
          L4_2 = Config
          L4_2 = L4_2.Spray
          L4_2 = L4_2.NPC
          L4_2 = L4_2.price
          return L3_2(L4_2)
        end
      else
        L3_2 = false
        return L3_2
      end
  end
  else
    L2_2 = false
    return L2_2
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerEvent
L1_1 = "origen_ilegal:server:BuySpray"
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = source
  L1_2 = FW_GetPlayer
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = PlayerGangData
    L3_2 = L1_2.PlayerData
    L3_2 = L3_2.citizenid
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.gang_id
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_16::
  L2_2 = GetGang
  L3_2 = PlayerGangData
  L4_2 = L1_2.PlayerData
  L4_2 = L4_2.citizenid
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.gang_id
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Spray
  L3_2 = L3_2.NPC
  L3_2 = L3_2.price
  L4_2 = L2_2.Data
  L4_2 = L4_2.metadata
  L4_2 = L4_2.spraysbuyed
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = Config
  L5_2 = L5_2.Spray
  L5_2 = L5_2.NPC
  L5_2 = L5_2.increment
  L5_2 = L5_2.enabled
  L6_2 = Config
  L6_2 = L6_2.Spray
  L6_2 = L6_2.NPC
  L6_2 = L6_2.increment
  L6_2 = L6_2.multiplier
  if L5_2 then
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L6_2 ^ L4_2
    L8_2 = L3_2 * L8_2
    L7_2 = L7_2(L8_2)
    L3_2 = L7_2
  end
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    if A0_3 then
      L1_3 = Internal
      L1_3 = L1_3.AddItem
      L2_3 = L0_2
      L3_3 = "graffiti"
      L4_3 = 1
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = L2_2.Functions
      L1_3 = L1_3.SetMetaData
      L2_3 = "spraysbuyed"
      L3_3 = L4_2
      L3_3 = L3_3 + 1
      L1_3(L2_3, L3_3)
      L1_3 = TriggerClientEvent
      L2_3 = "origen_ilegal:ShowNotification"
      L3_3 = L0_2
      L4_3 = Lang
      L5_3 = Config
      L5_3 = L5_3.Locales
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.notifications
      L4_3 = L4_3.buy_spray
      L1_3(L2_3, L3_3, L4_3)
    else
      L1_3 = TriggerClientEvent
      L2_3 = "origen_ilegal:ShowNotification"
      L3_3 = L0_2
      L4_3 = Lang
      L5_3 = Config
      L5_3 = L5_3.Locales
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.notifications
      L4_3 = L4_3.not_enough_money
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  L8_2 = Config
  L8_2 = L8_2.PayWithBlackMoney
  L8_2 = L8_2.spray
  if L8_2 then
    L8_2 = Custom
    L8_2 = L8_2.RemoveBlackMoney
    L9_2 = L0_2
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L7_2
      L9_2 = true
      L8_2(L9_2)
    else
      L8_2 = L7_2
      L9_2 = false
      L8_2(L9_2)
    end
  else
    L8_2 = Custom
    L8_2 = L8_2.RemoveMoney
    L9_2 = L0_2
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L7_2
      L9_2 = true
      L8_2(L9_2)
    else
      L8_2 = TriggerClientEvent
      L9_2 = "origen_ilegal:ShowNotification"
      L10_2 = L0_2
      L11_2 = Lang
      L12_2 = Config
      L12_2 = L12_2.Locales
      L11_2 = L11_2[L12_2]
      L11_2 = L11_2.notifications
      L11_2 = L11_2.no_money
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = lib
L0_1 = L0_1.callback
L0_1 = L0_1.register
L1_1 = "origen_ilegal:server:GetGrade"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = FW_GetPlayer
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = PlayerGangData
    L5_2 = L3_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = PlayerGangData
      L5_2 = L3_2.PlayerData
      L5_2 = L5_2.citizenid
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.gang_id
      if L4_2 then
        L4_2 = GetGang
        L5_2 = PlayerGangData
        L6_2 = L3_2.PlayerData
        L6_2 = L6_2.citizenid
        L5_2 = L5_2[L6_2]
        L5_2 = L5_2.gang_id
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L5_2 = L4_2.Functions
          L5_2 = L5_2.GetPlayer
          L6_2 = L3_2.PlayerData
          L6_2 = L6_2.citizenid
          L5_2 = L5_2(L6_2)
          L5_2 = L5_2.grade
          L6_2 = L4_2.Data
          L6_2 = L6_2.grades
          L6_2 = L6_2[L5_2]
          if L6_2 then
            L7_2 = {}
            L7_2.level = L5_2
            L8_2 = L6_2.label
            L7_2.label = L8_2
            L8_2 = L6_2.boss
            L7_2.isBoss = L8_2
            return L7_2
          end
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end
L0_1(L1_1, L2_1)
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = FW_GetPlayer
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = PlayerGangData
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = PlayerGangData
      L4_2 = L2_2.PlayerData
      L4_2 = L4_2.citizenid
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.gang_id
      if L3_2 then
        L3_2 = PlayerGangData
        L4_2 = L2_2.PlayerData
        L4_2 = L4_2.citizenid
        L3_2 = L3_2[L4_2]
        L3_2 = L3_2.gang_id
        return L3_2
      end
    end
  end
  L3_2 = false
  return L3_2
end
L1_1 = exports
L2_1 = "GetGangID"
L3_1 = L0_1
L1_1(L2_1, L3_1)
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = FW_GetPlayer
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = PlayerGangData
    L4_2 = L2_2.PlayerData
    L4_2 = L4_2.citizenid
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = PlayerGangData
      L4_2 = L2_2.PlayerData
      L4_2 = L4_2.citizenid
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.gang_id
      if L3_2 then
        L3_2 = GetGang
        L4_2 = PlayerGangData
        L5_2 = L2_2.PlayerData
        L5_2 = L5_2.citizenid
        L4_2 = L4_2[L5_2]
        L4_2 = L4_2.gang_id
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L4_2 = false
          return L4_2
        end
        L4_2 = L3_2.Functions
        L4_2 = L4_2.GetPlayer
        L5_2 = L2_2.PlayerData
        L5_2 = L5_2.citizenid
        L4_2 = L4_2(L5_2)
        L4_2 = L4_2.grade
        L5_2 = L3_2.Data
        L5_2 = L5_2.grades
        L5_2 = L5_2[L4_2]
        if L5_2 then
          L6_2 = {}
          L6_2.level = L4_2
          L7_2 = L5_2.label
          L6_2.label = L7_2
          L7_2 = L5_2.boss
          L6_2.isBoss = L7_2
          return L6_2
        else
          L6_2 = false
          return L6_2
        end
    end
  end
  else
    L3_2 = false
    return L3_2
  end
end
L2_1 = exports
L3_1 = "GetGangGrade"
L4_1 = L1_1
L2_1(L3_1, L4_1)
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "number" == L1_2 then
    L1_2 = L0_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      A0_2 = L1_2
    else
      L2_2 = false
      return L2_2
    end
  end
  L1_2 = GetGang
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = {}
    L3_2 = L1_2.Data
    L3_2 = L3_2.label
    L2_2.label = L3_2
    L3_2 = L1_2.Data
    L3_2 = L3_2.focus
    L2_2.focus = L3_2
    L3_2 = L1_2.Data
    L3_2 = L3_2.players
    L3_2 = #L3_2
    L2_2.membersCount = L3_2
    L3_2 = L1_2.Data
    L3_2 = L3_2.players
    L2_2.members = L3_2
    L3_2 = L1_2.Data
    L3_2 = L3_2.level
    L2_2.gangLevel = L3_2
    L3_2 = L1_2.Data
    L3_2 = L3_2.experience
    L2_2.gangExperience = L3_2
    return L2_2
  else
    L2_2 = false
    return L2_2
  end
end
L3_1 = exports
L4_1 = "GetGangData"
L5_1 = L2_1
L3_1(L4_1, L5_1)
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = tonumber
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = FW_GetPlayer
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = PlayerGangData
    L6_2 = L4_2.PlayerData
    L6_2 = L6_2.citizenid
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L5_2 = GetGang
      L6_2 = PlayerGangData
      L7_2 = L4_2.PlayerData
      L7_2 = L7_2.citizenid
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.gang_id
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.Functions
        L6_2 = L6_2.AddExperience
        L7_2 = A1_2
        L8_2 = A2_2
        L6_2(L7_2, L8_2)
        L6_2 = true
        return L6_2
      end
  end
  else
    L5_2 = false
    return L5_2
  end
end
addGangExperience = L3_1
L3_1 = exports
L4_1 = "addGangExperience"
L5_1 = addGangExperience
L3_1(L4_1, L5_1)
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = FW_GetPlayer
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = PlayerGangData
    L5_2 = L3_2.PlayerData
    L5_2 = L5_2.citizenid
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = GetGang
      L5_2 = PlayerGangData
      L6_2 = L3_2.PlayerData
      L6_2 = L6_2.citizenid
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.gang_id
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = L4_2.Functions
        L5_2 = L5_2.AddLevel
        L6_2 = A1_2
        L5_2(L6_2)
        L5_2 = true
        return L5_2
      else
        L5_2 = false
        return L5_2
      end
  end
  else
    L4_2 = false
    return L4_2
  end
end
L4_1 = exports
L5_1 = "addGangLevel"
L6_1 = L3_1
L4_1(L5_1, L6_1)
L4_1 = Config
L4_1 = L4_1.Debug
if L4_1 then
  L4_1 = RegisterCommand
  L5_1 = "bunker"
  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = tonumber
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = addGangExperience
    L3_2 = L1_2
    L4_2 = 200
    L5_2 = "weapons"
    L2_2(L3_2, L4_2, L5_2)
  end
  L7_1 = false
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = RegisterCommand
  L5_1 = "coca"
  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = tonumber
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = addGangExperience
    L3_2 = L1_2
    L4_2 = 200
    L5_2 = "coca"
    L2_2(L3_2, L4_2, L5_2)
  end
  L7_1 = false
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = RegisterCommand
  L5_1 = "meta"
  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = tonumber
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = addGangExperience
    L3_2 = L1_2
    L4_2 = 200
    L5_2 = "meta"
    L2_2(L3_2, L4_2, L5_2)
  end
  L7_1 = false
  L4_1(L5_1, L6_1, L7_1)
  L4_1 = RegisterCommand
  L5_1 = "maria"
  function L6_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = tonumber
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = addGangExperience
    L3_2 = L1_2
    L4_2 = 200
    L5_2 = "maria"
    L2_2(L3_2, L4_2, L5_2)
  end
  L7_1 = false
  L4_1(L5_1, L6_1, L7_1)
end
L4_1 = lib
L4_1 = L4_1.callback
L4_1 = L4_1.register
L5_1 = "origen_ilegal:server:GetClosestPlayers"
function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = 1
  L5_2 = #A1_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A1_2[L7_2]
    if A0_2 ~= L8_2 then
      L8_2 = FW_GetPlayer
      L9_2 = A1_2[L7_2]
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = A2_2.job
        if L9_2 then
          L9_2 = A2_2.job
          L10_2 = L8_2.PlayerData
          L10_2 = L10_2.job
          L10_2 = L10_2.name
          if L9_2 == L10_2 then
            goto lbl_41
          end
        end
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = {}
        L12_2 = L8_2.PlayerData
        L12_2 = L12_2.citizenid
        L11_2.citizenid = L12_2
        L12_2 = L8_2.PlayerData
        L12_2 = L12_2.charinfo
        L12_2 = L12_2.firstname
        L11_2.firstname = L12_2
        L12_2 = L8_2.PlayerData
        L12_2 = L12_2.charinfo
        L12_2 = L12_2.lastname
        L11_2.lastname = L12_2
        L9_2(L10_2, L11_2)
      end
    end
    ::lbl_41::
  end
  return L3_2
end
L4_1(L5_1, L6_1)
