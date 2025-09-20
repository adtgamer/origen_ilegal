local L0_1, L1_1
L0_1 = Config
L0_1 = L0_1.Spray
L0_1 = L0_1.NPC
L0_1 = L0_1.enabled
if not L0_1 then
  return
end
L0_1 = Citizen
L0_1 = L0_1.CreateThread
function L1_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = RequestModel
  L1_2 = GetHashKey
  L2_2 = Config
  L2_2 = L2_2.Spray
  L2_2 = L2_2.NPC
  L2_2 = L2_2.model
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L1_2(L2_2)
  L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  while true do
    L0_2 = HasModelLoaded
    L1_2 = GetHashKey
    L2_2 = Config
    L2_2 = L2_2.Spray
    L2_2 = L2_2.NPC
    L2_2 = L2_2.model
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L1_2(L2_2)
    L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    if L0_2 then
      break
    end
    L0_2 = Wait
    L1_2 = 1
    L0_2(L1_2)
  end
  L0_2 = CreatePed
  L1_2 = 4
  L2_2 = GetHashKey
  L3_2 = Config
  L3_2 = L3_2.Spray
  L3_2 = L3_2.NPC
  L3_2 = L3_2.model
  L2_2 = L2_2(L3_2)
  L3_2 = Config
  L3_2 = L3_2.Spray
  L3_2 = L3_2.NPC
  L3_2 = L3_2.coords
  L3_2 = L3_2.x
  L4_2 = Config
  L4_2 = L4_2.Spray
  L4_2 = L4_2.NPC
  L4_2 = L4_2.coords
  L4_2 = L4_2.y
  L5_2 = Config
  L5_2 = L5_2.Spray
  L5_2 = L5_2.NPC
  L5_2 = L5_2.coords
  L5_2 = L5_2.z
  L5_2 = L5_2 - 1
  L6_2 = Config
  L6_2 = L6_2.Spray
  L6_2 = L6_2.NPC
  L6_2 = L6_2.coords
  L6_2 = L6_2.w
  L7_2 = false
  L8_2 = true
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = SetEntityHeading
  L2_2 = L0_2
  L3_2 = Config
  L3_2 = L3_2.Spray
  L3_2 = L3_2.NPC
  L3_2 = L3_2.coords
  L3_2 = L3_2.w
  L1_2(L2_2, L3_2)
  L1_2 = FreezeEntityPosition
  L2_2 = L0_2
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = SetEntityInvincible
  L2_2 = L0_2
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = SetBlockingOfNonTemporaryEvents
  L2_2 = L0_2
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = TaskStartScenarioInPlace
  L2_2 = L0_2
  L3_2 = "WORLD_HUMAN_GUARD_STAND"
  L4_2 = 0
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = false
  while true do
    L2_2 = 1000
    L3_2 = GetEntityCoords
    L4_2 = PlayerPedId
    L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2()
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L4_2 = Config
    L4_2 = L4_2.Spray
    L4_2 = L4_2.NPC
    L4_2 = L4_2.coords
    L4_2 = L4_2.xyz
    L3_2 = L3_2 - L4_2
    L3_2 = #L3_2
    L4_2 = 2.5
    if L3_2 < L4_2 then
      L2_2 = 5
      L3_2 = Config
      L3_2 = L3_2.CustomNotify
      if L3_2 then
        L3_2 = ShowHelpNotification
        L4_2 = Lang
        L5_2 = Config
        L5_2 = L5_2.Locales
        L4_2 = L4_2[L5_2]
        L4_2 = L4_2.drawtext
        L4_2 = L4_2.talk
        L3_2(L4_2)
        L1_2 = true
      else
        L3_2 = Config
        L3_2 = L3_2.Framework
        if "qb-core" == L3_2 then
          if not L1_2 then
            L3_2 = exports
            L3_2 = L3_2["qb-core"]
            L4_2 = L3_2
            L3_2 = L3_2.DrawText
            L5_2 = Lang
            L6_2 = Config
            L6_2 = L6_2.Locales
            L5_2 = L5_2[L6_2]
            L5_2 = L5_2.drawtext
            L5_2 = L5_2.talk
            L6_2 = "left"
            L3_2(L4_2, L5_2, L6_2)
            L1_2 = true
          end
        else
          L3_2 = Config
          L3_2 = L3_2.Framework
          if "esx" == L3_2 then
            L1_2 = true
            L3_2 = Framework
            L3_2 = L3_2.ShowHelpNotification
            L4_2 = Lang
            L5_2 = Config
            L5_2 = L5_2.Locales
            L4_2 = L4_2[L5_2]
            L4_2 = L4_2.drawtext
            L4_2 = L4_2.talk
            L5_2 = true
            L3_2(L4_2, L5_2)
          end
        end
      end
      L3_2 = IsControlJustPressed
      L4_2 = 0
      L5_2 = 38
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = OpenSprayBuyer
        L3_2()
      end
    elseif L1_2 then
      L3_2 = HideHelpNotification
      L3_2()
      L1_2 = false
    end
    L3_2 = Citizen
    L3_2 = L3_2.Wait
    L4_2 = L2_2
    L3_2(L4_2)
  end
end
L0_1(L1_1)
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L0_2 = exports
  L0_2 = L0_2.origen_ilegal
  L1_2 = L0_2
  L0_2 = L0_2.GetGangID
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    L1_2 = Internal
    L1_2 = L1_2.ShowNotification
    L2_2 = Lang
    L3_2 = Config
    L3_2 = L3_2.Locales
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.notifications
    L2_2 = L2_2.no_talk
    L1_2(L2_2)
    return
  end
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = "origen_ilegal:server:GetSprayPrice"
  L3_2 = false
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = Config
    L2_2 = L2_2.Framework
    if "qb-core" == L2_2 then
      L2_2 = {}
      L3_2 = {}
      L4_2 = Lang
      L5_2 = Config
      L5_2 = L5_2.Locales
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.general
      L4_2 = L4_2.menu_buy_graffiti
      L5_2 = L4_2
      L4_2 = L4_2.format
      L6_2 = L1_2
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.header = L4_2
      L3_2.isMenuHeader = true
      L4_2 = {}
      L5_2 = Lang
      L6_2 = Config
      L6_2 = L6_2.Locales
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.general
      L5_2 = L5_2.yes
      L4_2.header = L5_2
      L5_2 = Lang
      L6_2 = Config
      L6_2 = L6_2.Locales
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.general
      L5_2 = L5_2.confirm
      L4_2.txt = L5_2
      L4_2.icon = "fas fa-check"
      L5_2 = {}
      L5_2.isAction = true
      function L6_2()
        local L0_3, L1_3
        L0_3 = TriggerServerEvent
        L1_3 = "origen_ilegal:server:BuySpray"
        L0_3(L1_3)
      end
      L5_2.event = L6_2
      L4_2.params = L5_2
      L5_2 = {}
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.general
      L6_2 = L6_2.no
      L5_2.header = L6_2
      L6_2 = Lang
      L7_2 = Config
      L7_2 = L7_2.Locales
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.general
      L6_2 = L6_2.cancel
      L5_2.txt = L6_2
      L5_2.icon = "fas fa-times"
      L6_2 = {}
      L6_2.isAction = true
      function L7_2()
        local L0_3, L1_3
        L0_3 = exports
        L0_3 = L0_3["qb-menu"]
        L1_3 = L0_3
        L0_3 = L0_3.closeMenu
        L0_3(L1_3)
      end
      L6_2.event = L7_2
      L5_2.params = L6_2
      L2_2[1] = L3_2
      L2_2[2] = L4_2
      L2_2[3] = L5_2
      L3_2 = exports
      L3_2 = L3_2["qb-menu"]
      L4_2 = L3_2
      L3_2 = L3_2.openMenu
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    else
      L2_2 = Config
      L2_2 = L2_2.Framework
      if "esx" == L2_2 then
        L2_2 = debugPrint
        L3_2 = "Open ESX menu"
        L2_2(L3_2)
        L2_2 = Framework
        L2_2 = L2_2.UI
        L2_2 = L2_2.Menu
        L2_2 = L2_2.Open
        L3_2 = "default"
        L4_2 = GetCurrentResourceName
        L4_2 = L4_2()
        L5_2 = "buyspray"
        L6_2 = {}
        L7_2 = Lang
        L8_2 = Config
        L8_2 = L8_2.Locales
        L7_2 = L7_2[L8_2]
        L7_2 = L7_2.general
        L7_2 = L7_2.menu_buy_graffiti
        L8_2 = L7_2
        L7_2 = L7_2.format
        L9_2 = L1_2
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.title = L7_2
        L6_2.align = "bottom-right"
        L7_2 = {}
        L8_2 = {}
        L9_2 = Lang
        L10_2 = Config
        L10_2 = L10_2.Locales
        L9_2 = L9_2[L10_2]
        L9_2 = L9_2.general
        L9_2 = L9_2.yes
        L8_2.label = L9_2
        L8_2.value = "yes"
        L9_2 = {}
        L10_2 = Lang
        L11_2 = Config
        L11_2 = L11_2.Locales
        L10_2 = L10_2[L11_2]
        L10_2 = L10_2.general
        L10_2 = L10_2.no
        L9_2.label = L10_2
        L9_2.value = "no"
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L6_2.elements = L7_2
        function L7_2(A0_3, A1_3)
          local L2_3, L3_3
          L2_3 = A0_3.current
          L2_3 = L2_3.value
          if "yes" == L2_3 then
            L2_3 = TriggerServerEvent
            L3_3 = "origen_ilegal:server:BuySpray"
            L2_3(L3_3)
          end
          L2_3 = A1_3.close
          L2_3()
        end
        function L8_2(A0_3, A1_3)
          local L2_3
          L2_3 = A1_3.close
          L2_3()
        end
        L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      end
    end
  else
    L2_2 = Internal
    L2_2 = L2_2.ShowNotification
    L3_2 = Lang
    L4_2 = Config
    L4_2 = L4_2.Locales
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.notifications
    L3_2 = L3_2.no_graffiti
    L2_2(L3_2)
  end
end
OpenSprayBuyer = L0_1
