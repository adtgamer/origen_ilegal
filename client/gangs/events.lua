local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = nil
function L1_1()
  local L0_2, L1_2
  L0_2 = L0_1
  if not L0_2 then
    L0_2 = false
  end
  return L0_2
end
L2_1 = exports
L3_1 = "GetGangID"
L4_1 = L1_1
L2_1(L3_1, L4_1)
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L1_1
  L0_2 = L0_2()
  if not L0_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = "origen_ilegal:server:GetGrade"
  L3_2 = false
  L4_2 = L0_2
  return L1_2(L2_2, L3_2, L4_2)
end
L3_1 = exports
L4_1 = "GetGangGrade"
L5_1 = L2_1
L3_1(L4_1, L5_1)
L3_1 = Citizen
L3_1 = L3_1.CreateThread
function L4_1()
  local L0_2, L1_2
  L0_2 = FW_GetPlayerData
  L0_2 = L0_2()
  L0_2 = L0_2.citizenid
  if L0_2 then
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 2000
    L0_2(L1_2)
    L0_2 = TriggerServerEvent
    L1_2 = "origen_ilegal:server:PlayerLoaded"
    L0_2(L1_2)
  end
end
L3_1(L4_1)
L3_1 = CreateThread
function L4_1()
  local L0_2, L1_2, L2_2
  L0_2 = Config
  L0_2 = L0_2.Framework
  if "qb-core" == L0_2 then
    L0_2 = RegisterNetEvent
    L1_2 = "QBCore:Client:OnPlayerLoaded"
    function L2_2()
      local L0_3, L1_3
      L0_3 = TriggerServerEvent
      L1_3 = "origen_ilegal:server:PlayerLoaded"
      L0_3(L1_3)
    end
    L0_2(L1_2, L2_2)
    L0_2 = RegisterNetEvent
    L1_2 = "QBCore:Client:OnPlayerUnload"
    function L2_2()
      local L0_3, L1_3
      L0_3 = TriggerServerEvent
      L1_3 = "origen_ilegal:server:PlayerUnload"
      L0_3(L1_3)
    end
    L0_2(L1_2, L2_2)
  else
    L0_2 = Config
    L0_2 = L0_2.Framework
    if "esx" == L0_2 then
      L0_2 = RegisterNetEvent
      L1_2 = "esx:onPlayerLogout"
      function L2_2()
        local L0_3, L1_3
        L0_3 = TriggerServerEvent
        L1_3 = "origen_ilegal:server:PlayerUnload"
        L0_3(L1_3)
      end
      L0_2(L1_2, L2_2)
      while true do
        L0_2 = Framework
        L0_2 = L0_2.IsPlayerLoaded
        L0_2 = L0_2()
        if L0_2 then
          break
        end
        L0_2 = Wait
        L1_2 = 1000
        L0_2(L1_2)
      end
      L0_2 = TriggerServerEvent
      L1_2 = "origen_ilegal:server:PlayerLoaded"
      L0_2(L1_2)
    end
  end
end
L3_1(L4_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:InvitePlayer"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = FW_GetPlayerData()
  local t = A0_2.type

  if t == "stash" then
    L2_2 = lib.callback.await("origen_ilegal:server:HasGangPermission", false, "inventory")
    if L2_2 then
      L3_2 = exports.origen_ilegal
      L3_2 = L3_2:GetGangID()
      L4_2 = Lang[Config.Locales].general.warehouse
      L5_2 = Config.StashesSetting.warehouse.slots or 50
      L6_2 = Config.StashesSetting.warehouse.weight or 100000
      L7_2 = Internal.OpenStash
      L7_2(L3_2 .. "_stash_" .. A0_2.code, L4_2, L5_2, L6_2)
    else
      Internal.ShowNotification(Lang[Config.Locales].notifications.no_perms)
    end

  elseif t == "garage" or t == "gang_garage" then
    L2_2 = lib.callback.await("origen_ilegal:server:HasGangPermission", false, "garaje")
    if L2_2 then
      local veh = GetVehiclePedIsIn(PlayerPedId())
      if Config.CustomGarageSystem then
        local pos4 = vector4(A0_2.x, A0_2.y, A0_2.z, A0_2.w)
        Custom.OpenGarage(exports.origen_ilegal:GetGangID(), t, pos4, veh)
      else
        exports.origen_ilegal:fnOpenGarage(exports.origen_ilegal:GetGangID(), t, veh)
      end
    else
      Internal.ShowNotification(Lang[Config.Locales].notifications.no_perms)
    end

  elseif t == "clothing" then
    OpenOutfitMenu()

  elseif t == "stash_safe" then
    L2_2 = lib.callback.await("origen_ilegal:server:HasGangPermission", false, "safebox")
    if L2_2 then
      local stashId = exports.origen_ilegal:GetGangID() .. "_stash_safe_" .. A0_2.code
      local label = Lang[Config.Locales].general.safe_box
      local slots = (Config.StashesSetting.safe.slots or 12)
      local weight = (Config.StashesSetting.safe.weight or 100000)
      Internal.OpenStash(stashId, label, slots, weight)
    else
      Internal.ShowNotification(Lang[Config.Locales].notifications.no_perms)
    end

  elseif t == "weed" then
    EnterWeedLab(A0_2)

  elseif t == "meth" then
    EnterMethLab(A0_2)

  elseif t == "coke" then
    EnterCokeLab(A0_2)

  elseif t == "bunker" then
    EnterBunker(A0_2)
  end
end

L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:OnGangUpdate"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  if A0_2 then
    L1_2 = A0_2.id
    L0_1 = L1_2
    L1_2 = debugPrint
    L2_2 = "Set player gang to "
    L3_2 = A0_2.id
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
    L1_2 = exports
    L1_2 = L1_2.origen_ilegal
    L2_2 = L1_2
    L1_2 = L1_2.SendNUIMessage
    L3_2 = {}
    L3_2.action = "UpdateMyGang"
    L3_2.Data = A0_2
    L1_2(L2_2, L3_2)
    L1_2 = MarkersThread
    L2_2 = A0_2.territories
    L1_2(L2_2)
  else
    L1_2 = nil
    L0_1 = L1_2
    L1_2 = debugPrint
    L2_2 = "Set player gang to nil"
    L1_2(L2_2)
    L1_2 = exports
    L1_2 = L1_2.origen_ilegal
    L2_2 = L1_2
    L1_2 = L1_2.SendNUIMessage
    L3_2 = {}
    L3_2.action = "CloseGangApp"
    L1_2(L2_2, L3_2)
    L1_2 = MarkersThread
    L1_2()
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNUICallback
L4_1 = "Get_Config.Gangs"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = json
  L3_2 = L3_2.encode
  L4_2 = Config
  L4_2 = L4_2.Gangs
  L3_2, L4_2 = L3_2(L4_2)
  L2_2(L3_2, L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:client:MarkerAction"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = FW_GetPlayerData()
  local t = A0_2.type

  if t == "stash" then
    L2_2 = lib.callback.await("origen_ilegal:server:HasGangPermission", false, "inventory")
    if L2_2 then
      L3_2 = exports
      L3_2 = L3_2.origen_ilegal
      L4_2 = L3_2
      L3_2 = L3_2.GetGangID
      L3_2 = L3_2(L4_2)
      local stashId = L3_2 .. "_stash_" .. (A0_2.code or "0")
      local label = Lang[Config.Locales].general.warehouse
      local slots = (Config.StashesSetting and Config.StashesSetting.warehouse and Config.StashesSetting.warehouse.slots) or 50
      local weight = (Config.StashesSetting and Config.StashesSetting.warehouse and Config.StashesSetting.warehouse.weight) or 100000
      Internal.OpenStash(stashId, label, slots, weight)
    else
      Internal.ShowNotification(Lang[Config.Locales].notifications.no_perms)
    end

  elseif t == "garage" or t == "gang_garage" then
    L2_2 = lib.callback.await("origen_ilegal:server:HasGangPermission", false, "garaje")
    if L2_2 then
      local veh = GetVehiclePedIsIn(PlayerPedId())
      if Config.CustomGarageSystem then
        local pos4 = vector4(A0_2.x, A0_2.y, A0_2.z, A0_2.w)
        Custom.OpenGarage(exports.origen_ilegal:GetGangID(), t, pos4, veh)
      else
        exports.origen_ilegal:fnOpenGarage(exports.origen_ilegal:GetGangID(), t, veh)
      end
    else
      Internal.ShowNotification(Lang[Config.Locales].notifications.no_perms)
    end

  elseif t == "clothing" then
    OpenOutfitMenu()

  elseif t == "stash_safe" then
    L2_2 = lib.callback.await("origen_ilegal:server:HasGangPermission", false, "safebox")
    if L2_2 then
      L3_2 = exports
      L3_2 = L3_2.origen_ilegal
      L4_2 = L3_2
      L3_2 = L3_2.GetGangID
      L3_2 = L3_2(L4_2)
      local stashId = L3_2 .. "_stash_safe_" .. (A0_2.code or "0")
      local label = Lang[Config.Locales].general.safe_box
      local slots = (Config.StashesSetting and Config.StashesSetting.safe and Config.StashesSetting.safe.slots) or 12
      local weight = (Config.StashesSetting and Config.StashesSetting.safe and Config.StashesSetting.safe.weight) or 100000
      Internal.OpenStash(stashId, label, slots, weight)
    else
      Internal.ShowNotification(Lang[Config.Locales].notifications.no_perms)
    end

  elseif t == "weed" then
    EnterWeedLab(A0_2)

  elseif t == "meth" then
    EnterMethLab(A0_2)

  elseif t == "coke" then
    EnterCokeLab(A0_2)

  elseif t == "bunker" then
    EnterBunker(A0_2)
  end
end

L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "origen_ilegal:SetupGangCreation"
function L5_1()
  local L0_2, L1_2, L2_2
  L0_2 = exports
  L0_2 = L0_2.origen_ilegal
  L1_2 = L0_2
  L0_2 = L0_2.SendNUIMessage
  L2_2 = {}
  L2_2.action = "SetupGangCreation"
  L0_2(L1_2, L2_2)
  L0_2 = Citizen
  L0_2 = L0_2.Wait
  L1_2 = 100
  L0_2(L1_2)
  L0_2 = exports
  L0_2 = L0_2.origen_ilegal
  L1_2 = L0_2
  L0_2 = L0_2.TogglePause
  L2_2 = true
  L0_2(L1_2, L2_2)
end
L3_1(L4_1, L5_1)
