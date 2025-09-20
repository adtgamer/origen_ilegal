local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = {}
L1_1 = false
L2_1 = Citizen
L2_1 = L2_1.CreateThread
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 1000
    L0_2(L1_2)
    L0_2 = GetEntityCoords
    L1_2 = PlayerPedId
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2()
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = 1
    L2_2 = L0_1
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = L0_1
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.coords
      L5_2 = L5_2.xyz
      L5_2 = L0_2 - L5_2
      L5_2 = #L5_2
      if L5_2 < 100 then
        L5_2 = L0_1
        L5_2 = L5_2[L4_2]
        L5_2 = L5_2.entity
        if not L5_2 then
          L5_2 = SpawnNPC
          L6_2 = L4_2
          L5_2(L6_2)
        end
      else
        L5_2 = L0_1
        L5_2 = L5_2[L4_2]
        L5_2 = L5_2.entity
        if L5_2 then
          L5_2 = DeleteEntity
          L6_2 = L0_1
          L6_2 = L6_2[L4_2]
          L6_2 = L6_2.entity
          L5_2(L6_2)
          L5_2 = L0_1
          L5_2 = L5_2[L4_2]
          L5_2.entity = nil
        end
      end
    end
  end
end
L2_1(L3_1)
L2_1 = Citizen
L2_1 = L2_1.CreateThread
function L3_1()
  local L0_2, L1_2, L2_2
  L0_2 = FW_GetPlayerData
  L0_2 = L0_2()
  L0_2 = L0_2.citizenid
  if L0_2 then
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 2000
    L0_2(L1_2)
    L0_2 = lib
    L0_2 = L0_2.callback
    L0_2 = L0_2.await
    L1_2 = "origen_ilegal:server:GetNPCs"
    L2_2 = false
    L0_2 = L0_2(L1_2, L2_2)
    L0_1 = L0_2
  end
end
L2_1(L3_1)
L2_1 = RegisterNetEvent
L3_1 = Config
L3_1 = L3_1.Framework
if "qb-core" == L3_1 then
  L3_1 = "QBCore:Client:OnPlayerLoaded"
  if L3_1 then
    goto lbl_22
  end
end
L3_1 = "esx:onPlayerSpawn"
::lbl_22::
function L4_1()
  local L0_2, L1_2, L2_2
  L0_2 = lib
  L0_2 = L0_2.callback
  L0_2 = L0_2.await
  L1_2 = "origen_ilegal:server:GetNPCs"
  L2_2 = false
  L0_2 = L0_2(L1_2, L2_2)
  L0_1 = L0_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "origen_ilegal:client:AddNPC"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = L0_1
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "origen_ilegal:client:RemoveNPC"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L0_1
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_1
    L5_2 = L5_2[L4_2]
    L5_2 = L5_2.code
    if L5_2 == A0_2 then
      L5_2 = L0_1
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.entity
      if L5_2 then
        L5_2 = DeleteEntity
        L6_2 = L0_1
        L6_2 = L6_2[L4_2]
        L6_2 = L6_2.entity
        L5_2(L6_2)
      end
      L5_2 = table
      L5_2 = L5_2.remove
      L6_2 = L0_1
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      break
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterNetEvent
L3_1 = "origen_ilegal:client:UpdateNPC"
function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = 1
  L4_2 = L0_1
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.code
    if L7_2 == A0_2 then
      L7_2 = L0_1
      L7_2 = L7_2[L6_2]
      L7_2[A1_2] = A2_2
      L7_2 = L0_1
      L7_2 = L7_2[L6_2]
      L7_2 = L7_2.entity
      if not L7_2 then
        break
      end
      if "clothing" == A1_2 then
        L7_2 = SetNPCSkin
        L8_2 = L0_1
        L8_2 = L8_2[L6_2]
        L8_2 = L8_2.entity
        L9_2 = A2_2
        L7_2(L8_2, L9_2)
        break
      end
      if "coords" == A1_2 then
        L7_2 = SetEntityCoords
        L8_2 = L0_1
        L8_2 = L8_2[L6_2]
        L8_2 = L8_2.entity
        L9_2 = A2_2.x
        L10_2 = A2_2.y
        L11_2 = A2_2.z
        L11_2 = L11_2 - 1
        L7_2(L8_2, L9_2, L10_2, L11_2)
        L7_2 = SetEntityHeading
        L8_2 = L0_1
        L8_2 = L8_2[L6_2]
        L8_2 = L8_2.entity
        L9_2 = A2_2.w
        L7_2(L8_2, L9_2)
        break
      end
      if "anim" ~= A1_2 then
        break
      end
      L7_2 = type
      L8_2 = A2_2
      L7_2 = L7_2(L8_2)
      if "string" == L7_2 then
        L7_2 = TaskStartScenarioInPlace
        L8_2 = L0_1
        L8_2 = L8_2[L6_2]
        L8_2 = L8_2.entity
        L9_2 = A2_2
        L10_2 = 0
        L11_2 = true
        L7_2(L8_2, L9_2, L10_2, L11_2)
        break
      end
      L7_2 = RequestAnimDict
      L8_2 = A2_2.dict
      L7_2(L8_2)
      while true do
        L7_2 = HasAnimDictLoaded
        L8_2 = A2_2.dict
        L7_2 = L7_2(L8_2)
        if L7_2 then
          break
        end
        L7_2 = Citizen
        L7_2 = L7_2.Wait
        L8_2 = 1
        L7_2(L8_2)
      end
      L7_2 = TaskPlayAnim
      L8_2 = L0_1
      L8_2 = L8_2[L6_2]
      L8_2 = L8_2.entity
      L9_2 = A2_2.dict
      L10_2 = A2_2.anim
      L11_2 = 8.0
      L12_2 = 0.0
      L13_2 = -1
      L14_2 = 1
      L15_2 = 0
      L16_2 = 0
      L17_2 = 0
      L18_2 = 0
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      break
    end
  end
end
L2_1(L3_1, L4_1)
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L0_1
  L1_2 = L1_2[A0_2]
  L2_2 = RequestModel
  L3_2 = L1_2.model
  L2_2(L3_2)
  L2_2 = IsModelInCdimage
  L3_2 = L1_2.model
  L2_2 = L2_2(L3_2)
  if L2_2 then
    while true do
      L2_2 = HasModelLoaded
      L3_2 = L1_2.model
      L2_2 = L2_2(L3_2)
      if L2_2 then
        break
      end
      L2_2 = Citizen
      L2_2 = L2_2.Wait
      L3_2 = 1
      L2_2(L3_2)
    end
  else
    L2_2 = print
    L3_2 = "Modelo no encontrado: "
    L4_2 = L1_2.model
    L3_2 = L3_2 .. L4_2
    L2_2(L3_2)
  end
  L2_2 = CreatePed
  L3_2 = 4
  L4_2 = L1_2.model
  L5_2 = L1_2.coords
  L5_2 = L5_2.x
  L6_2 = L1_2.coords
  L6_2 = L6_2.y
  L7_2 = L1_2.coords
  L7_2 = L7_2.z
  L7_2 = L7_2 - 1
  L8_2 = L1_2.coords
  L8_2 = L8_2.w
  L9_2 = false
  L10_2 = true
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = SetEntityHeading
  L4_2 = L2_2
  L5_2 = L1_2.coords
  L5_2 = L5_2.w
  L3_2(L4_2, L5_2)
  L3_2 = FreezeEntityPosition
  L4_2 = L2_2
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = SetBlockingOfNonTemporaryEvents
  L4_2 = L2_2
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = SetEntityInvincible
  L4_2 = L2_2
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = SetPedConfigFlag
  L4_2 = L2_2
  L5_2 = 79
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = SetPedConfigFlag
  L4_2 = L2_2
  L5_2 = 80
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L1_2.anim
  if L3_2 then
    L3_2 = type
    L4_2 = L1_2.anim
    L3_2 = L3_2(L4_2)
    if "string" == L3_2 then
      L3_2 = TaskStartScenarioInPlace
      L4_2 = L2_2
      L5_2 = L1_2.anim
      L6_2 = 0
      L7_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2)
    else
      L3_2 = RequestAnimDict
      L4_2 = L1_2.anim
      L4_2 = L4_2.dict
      L3_2(L4_2)
      while true do
        L3_2 = HasAnimDictLoaded
        L4_2 = L1_2.anim
        L4_2 = L4_2.dict
        L3_2 = L3_2(L4_2)
        if L3_2 then
          break
        end
        L3_2 = Citizen
        L3_2 = L3_2.Wait
        L4_2 = 1
        L3_2(L4_2)
      end
      L3_2 = TaskPlayAnim
      L4_2 = L2_2
      L5_2 = L1_2.anim
      L5_2 = L5_2.dict
      L6_2 = L1_2.anim
      L6_2 = L6_2.anim
      L7_2 = 8.0
      L8_2 = 0.0
      L9_2 = -1
      L10_2 = 1
      L11_2 = 0
      L12_2 = 0
      L13_2 = 0
      L14_2 = 0
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  end
  L3_2 = L0_1
  L3_2 = L3_2[A0_2]
  L3_2.entity = L2_2
end
SpawnNPC = L2_1
L2_1 = AddEventHandler
L3_1 = "onResourceStop"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = 1
    L2_2 = L0_1
    L2_2 = #L2_2
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = L0_1
      L5_2 = L5_2[L4_2]
      L5_2 = L5_2.entity
      if L5_2 then
        L5_2 = DeleteEntity
        L6_2 = L0_1
        L6_2 = L6_2[L4_2]
        L6_2 = L6_2.entity
        L5_2(L6_2)
      end
    end
  end
end
L2_1(L3_1, L4_1)
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1
  if L1_2 then
    L1_2 = L1_1
    L1_2 = #L1_2
    L1_2 = L1_2 > 0
  end
  L1_1 = A0_2
  if L1_2 then
    return
  end
  L2_2 = Citizen
  L2_2 = L2_2.CreateThread
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = false
    L1_3 = false
    while true do
      L2_3 = L1_1
      if not L2_3 then
        break
      end
      L2_3 = L1_1
      L2_3 = #L2_3
      if not (L2_3 > 0) then
        break
      end
      L2_3 = 750
      L3_3 = GetEntityCoords
      L4_3 = PlayerPedId
      L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L4_3()
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
      if not L0_3 then
        L4_3 = 1
        L5_3 = L1_1
        L5_3 = #L5_3
        L6_3 = 1
        for L7_3 = L4_3, L5_3, L6_3 do
          L8_3 = L1_1
          L8_3 = L8_3[L7_3]
          L8_3 = L8_3.coords
          L8_3 = L8_3 - L3_3
          L8_3 = #L8_3
          if L8_3 < 2 then
            L8_3 = 1
            L9_3 = L0_1
            L9_3 = #L9_3
            L10_3 = 1
            for L11_3 = L8_3, L9_3, L10_3 do
              L12_3 = L0_1
              L12_3 = L12_3[L11_3]
              L12_3 = L12_3.code
              L13_3 = L1_1
              L13_3 = L13_3[L7_3]
              L13_3 = L13_3.code
              if L12_3 == L13_3 then
                L12_3 = L0_1
                L12_3 = L12_3[L11_3]
                L0_3 = L12_3.entity
                break
              end
            end
            L1_3 = L7_3
            break
          end
        end
      else
        L4_3 = L1_1
        L4_3 = L4_3[L1_3]
        if L4_3 then
          L4_3 = DoesEntityExist
          L5_3 = L0_3
          L4_3 = L4_3(L5_3)
          if L4_3 then
            L4_3 = GetEntityCoords
            L5_3 = L0_3
            L4_3 = L4_3(L5_3)
            L4_3 = L3_3 - L4_3
            L4_3 = #L4_3
            if L4_3 < 2 then
              L2_3 = 5
              L4_3 = origen_notify
              if L4_3 then
                L4_3 = notificacion
                if not L4_3 then
                  L4_3 = exports
                  L4_3 = L4_3.origen_notify
                  L5_3 = L4_3
                  L4_3 = L4_3.CreateHelp
                  L6_3 = Lang
                  L7_3 = Config
                  L7_3 = L7_3.Locales
                  L6_3 = L6_3[L7_3]
                  L6_3 = L6_3.drawtext
                  L6_3 = L6_3.origen_notify
                  L6_3 = L6_3.E
                  L7_3 = Lang
                  L8_3 = Config
                  L8_3 = L8_3.Locales
                  L7_3 = L7_3[L8_3]
                  L7_3 = L7_3.drawtext
                  L7_3 = L7_3.origen_notify
                  L7_3 = L7_3.talk
                  L8_3 = L7_3
                  L7_3 = L7_3.format
                  L9_3 = L1_1
                  L9_3 = L9_3[L1_3]
                  L9_3 = L9_3.name
                  L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L7_3(L8_3, L9_3)
                  L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
                  notificacion = L4_3
                end
              else
                L4_3 = Config
                L4_3 = L4_3.CustomNotify
                if L4_3 then
                  L4_3 = ShowHelpNotification
                  L5_3 = Lang
                  L6_3 = Config
                  L6_3 = L6_3.Locales
                  L5_3 = L5_3[L6_3]
                  L5_3 = L5_3.drawtext
                  L5_3 = L5_3.talk_to_npc
                  L6_3 = L5_3
                  L5_3 = L5_3.format
                  L7_3 = L1_1
                  L7_3 = L7_3[L1_3]
                  L7_3 = L7_3.name
                  L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L5_3(L6_3, L7_3)
                  L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
                else
                  L4_3 = Config
                  L4_3 = L4_3.Framework
                  if "qb-core" == L4_3 then
                    L4_3 = L1_1
                    L4_3 = L4_3[L1_3]
                    L4_3 = L4_3.noty
                    if not L4_3 then
                      L4_3 = building
                      if not L4_3 then
                        L4_3 = exports
                        L4_3 = L4_3["qb-core"]
                        L5_3 = L4_3
                        L4_3 = L4_3.DrawText
                        L6_3 = Lang
                        L7_3 = Config
                        L7_3 = L7_3.Locales
                        L6_3 = L6_3[L7_3]
                        L6_3 = L6_3.drawtext
                        L6_3 = L6_3.talk_to_npc
                        L7_3 = L6_3
                        L6_3 = L6_3.format
                        L8_3 = L1_1
                        L8_3 = L8_3[L1_3]
                        L8_3 = L8_3.name
                        L6_3 = L6_3(L7_3, L8_3)
                        L7_3 = "left"
                        L4_3(L5_3, L6_3, L7_3)
                      end
                      L4_3 = L1_1
                      L4_3 = L4_3[L1_3]
                      L4_3.noty = true
                    end
                  else
                    L4_3 = Config
                    L4_3 = L4_3.Framework
                    if "esx" == L4_3 then
                      L4_3 = Framework
                      L4_3 = L4_3.ShowHelpNotification
                      L5_3 = Lang
                      L6_3 = Config
                      L6_3 = L6_3.Locales
                      L5_3 = L5_3[L6_3]
                      L5_3 = L5_3.drawtext
                      L5_3 = L5_3.talk_to_npc
                      L6_3 = L5_3
                      L5_3 = L5_3.format
                      L7_3 = L1_1
                      L7_3 = L7_3[L1_3]
                      L7_3 = L7_3.name
                      L5_3 = L5_3(L6_3, L7_3)
                      L6_3 = true
                      L4_3(L5_3, L6_3)
                    end
                  end
                end
              end
              L4_3 = IsControlJustPressed
              L5_3 = 0
              L6_3 = 38
              L4_3 = L4_3(L5_3, L6_3)
              if L4_3 then
                L4_3 = notificacion
                if L4_3 then
                  L4_3 = exports
                  L4_3 = L4_3.origen_notify
                  L5_3 = L4_3
                  L4_3 = L4_3.RemoveHelp
                  L6_3 = notificacion
                  L4_3(L5_3, L6_3)
                  notificacion = nil
                end
                L4_3 = TriggerEvent
                L5_3 = "origen_ilegal:OpenGangMenu"
                L4_3(L5_3)
              end
          end
        end
        else
          L4_3 = L1_1
          L4_3 = L4_3[L1_3]
          if L4_3 then
            L4_3 = L1_1
            L4_3 = L4_3[L1_3]
            L4_3.noty = false
            L4_3 = notificacion
            if L4_3 then
              L4_3 = exports
              L4_3 = L4_3.origen_notify
              L5_3 = L4_3
              L4_3 = L4_3.RemoveHelp
              L6_3 = notificacion
              L4_3(L5_3, L6_3)
              notificacion = nil
            end
          end
          L4_3 = building
          if not L4_3 then
            L4_3 = HideHelpNotification
            L4_3()
          end
          L0_3 = false
          L1_3 = false
        end
      end
      L4_3 = Citizen
      L4_3 = L4_3.Wait
      L5_3 = L2_3
      L4_3(L5_3)
    end
  end
  L2_2(L3_2)
end
SetTargetsNPC = L2_1
