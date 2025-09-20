local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L0_1.engine = 1000
L0_1.body = 1000
L0_1.fuel = 100
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = GetVehicleNumberPlateText
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = TriggerServerEvent
  L3_2 = "cd_garage:RemovePersistentVehicles"
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = SetEntityAsMissionEntity
  L3_2 = A0_2
  L4_2 = true
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = DeleteVehicle
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = Internal
  L2_2 = L2_2.ShowNotification
  L3_2 = Lang
  L4_2 = Config
  L4_2 = L4_2.Locales
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.notifications
  L3_2 = L3_2.vehiclesaved
  L2_2(L3_2)
end
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = DoesEntityExist
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.extras
    if L2_2 then
      L2_2 = pairs
      L3_2 = A1_2.extras
      L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
      for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
        if L7_2 then
          L8_2 = SetVehicleExtra
          L9_2 = A0_2
          L10_2 = tonumber
          L11_2 = L6_2
          L10_2 = L10_2(L11_2)
          L11_2 = 0
          L8_2(L9_2, L10_2, L11_2)
        else
          L8_2 = SetVehicleExtra
          L9_2 = A0_2
          L10_2 = tonumber
          L11_2 = L6_2
          L10_2 = L10_2(L11_2)
          L11_2 = 1
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    end
    L2_2 = GetVehicleColours
    L3_2 = A0_2
    L2_2, L3_2 = L2_2(L3_2)
    L4_2 = GetVehicleExtraColours
    L5_2 = A0_2
    L4_2, L5_2 = L4_2(L5_2)
    L6_2 = SetVehicleModKit
    L7_2 = A0_2
    L8_2 = 0
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.plate
    if L6_2 then
      L6_2 = SetVehicleNumberPlateText
      L7_2 = A0_2
      L8_2 = A1_2.plate
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.plateIndex
    if L6_2 then
      L6_2 = SetVehicleNumberPlateTextIndex
      L7_2 = A0_2
      L8_2 = A1_2.plateIndex
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.bodyHealth
    if L6_2 then
      L6_2 = SetVehicleBodyHealth
      L7_2 = A0_2
      L8_2 = A1_2.bodyHealth
      L8_2 = L8_2 + 0.0
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.engineHealth
    if L6_2 then
      L6_2 = SetVehicleEngineHealth
      L7_2 = A0_2
      L8_2 = A1_2.engineHealth
      L8_2 = L8_2 + 0.0
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.tankHealth
    if L6_2 then
      L6_2 = SetVehiclePetrolTankHealth
      L7_2 = A0_2
      L8_2 = A1_2.tankHealth
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.fuelLevel
    if L6_2 then
      L6_2 = SetVehicleFuelLevel
      L7_2 = A0_2
      L8_2 = A1_2.fuelLevel
      L8_2 = L8_2 + 0.0
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.dirtLevel
    if L6_2 then
      L6_2 = SetVehicleDirtLevel
      L7_2 = A0_2
      L8_2 = A1_2.dirtLevel
      L8_2 = L8_2 + 0.0
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.oilLevel
    if L6_2 then
      L6_2 = SetVehicleOilLevel
      L7_2 = A0_2
      L8_2 = A1_2.oilLevel
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.color1
    if L6_2 then
      L6_2 = type
      L7_2 = A1_2.color1
      L6_2 = L6_2(L7_2)
      if "number" == L6_2 then
        L6_2 = ClearVehicleCustomPrimaryColour
        L7_2 = A0_2
        L6_2(L7_2)
        L6_2 = SetVehicleColours
        L7_2 = A0_2
        L8_2 = A1_2.color1
        L9_2 = L3_2
        L6_2(L7_2, L8_2, L9_2)
      else
        L6_2 = SetVehicleCustomPrimaryColour
        L7_2 = A0_2
        L8_2 = A1_2.color1
        L8_2 = L8_2[1]
        L9_2 = A1_2.color1
        L9_2 = L9_2[2]
        L10_2 = A1_2.color1
        L10_2 = L10_2[3]
        L6_2(L7_2, L8_2, L9_2, L10_2)
      end
    end
    L6_2 = A1_2.color2
    if L6_2 then
      L6_2 = type
      L7_2 = A1_2.color2
      L6_2 = L6_2(L7_2)
      if "number" == L6_2 then
        L6_2 = ClearVehicleCustomSecondaryColour
        L7_2 = A0_2
        L6_2(L7_2)
        L6_2 = SetVehicleColours
        L7_2 = A0_2
        L8_2 = A1_2.color1
        if not L8_2 then
          L8_2 = L2_2
        end
        L9_2 = A1_2.color2
        L6_2(L7_2, L8_2, L9_2)
      else
        L6_2 = SetVehicleCustomSecondaryColour
        L7_2 = A0_2
        L8_2 = A1_2.color2
        L8_2 = L8_2[1]
        L9_2 = A1_2.color2
        L9_2 = L9_2[2]
        L10_2 = A1_2.color2
        L10_2 = L10_2[3]
        L6_2(L7_2, L8_2, L9_2, L10_2)
      end
    end
    L6_2 = A1_2.pearlescentColor
    if L6_2 then
      L6_2 = SetVehicleExtraColours
      L7_2 = A0_2
      L8_2 = A1_2.pearlescentColor
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = A1_2.interiorColor
    if L6_2 then
      L6_2 = SetVehicleInteriorColor
      L7_2 = A0_2
      L8_2 = A1_2.interiorColor
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.dashboardColor
    if L6_2 then
      L6_2 = SetVehicleDashboardColour
      L7_2 = A0_2
      L8_2 = A1_2.dashboardColor
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.wheelColor
    if L6_2 then
      L6_2 = SetVehicleExtraColours
      L7_2 = A0_2
      L8_2 = A1_2.pearlescentColor
      if not L8_2 then
        L8_2 = L4_2
      end
      L9_2 = A1_2.wheelColor
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = A1_2.wheels
    if L6_2 then
      L6_2 = SetVehicleWheelType
      L7_2 = A0_2
      L8_2 = A1_2.wheels
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.tireHealth
    if L6_2 then
      L6_2 = pairs
      L7_2 = A1_2.tireHealth
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
        L12_2 = SetVehicleWheelHealth
        L13_2 = A0_2
        L14_2 = L10_2
        L15_2 = L11_2
        L12_2(L13_2, L14_2, L15_2)
      end
    end
    L6_2 = A1_2.tireBurstState
    if L6_2 then
      L6_2 = pairs
      L7_2 = A1_2.tireBurstState
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
        if L11_2 then
          L12_2 = SetVehicleTyreBurst
          L13_2 = A0_2
          L14_2 = tonumber
          L15_2 = L10_2
          L14_2 = L14_2(L15_2)
          L15_2 = false
          L16_2 = 1000.0
          L12_2(L13_2, L14_2, L15_2, L16_2)
        end
      end
    end
    L6_2 = A1_2.tireBurstCompletely
    if L6_2 then
      L6_2 = pairs
      L7_2 = A1_2.tireBurstCompletely
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
        if L11_2 then
          L12_2 = SetVehicleTyreBurst
          L13_2 = A0_2
          L14_2 = tonumber
          L15_2 = L10_2
          L14_2 = L14_2(L15_2)
          L15_2 = true
          L16_2 = 1000.0
          L12_2(L13_2, L14_2, L15_2, L16_2)
        end
      end
    end
    L6_2 = A1_2.windowTint
    if L6_2 then
      L6_2 = SetVehicleWindowTint
      L7_2 = A0_2
      L8_2 = A1_2.windowTint
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.windowStatus
    if L6_2 then
      L6_2 = pairs
      L7_2 = A1_2.windowStatus
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
        if not L11_2 then
          L12_2 = SmashVehicleWindow
          L13_2 = A0_2
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
    L6_2 = A1_2.doorStatus
    if L6_2 then
      L6_2 = pairs
      L7_2 = A1_2.doorStatus
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
        if L11_2 then
          L12_2 = SetVehicleDoorBroken
          L13_2 = A0_2
          L14_2 = tonumber
          L15_2 = L10_2
          L14_2 = L14_2(L15_2)
          L15_2 = true
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    end
    L6_2 = A1_2.neonEnabled
    if L6_2 then
      L6_2 = SetVehicleNeonLightEnabled
      L7_2 = A0_2
      L8_2 = 0
      L9_2 = A1_2.neonEnabled
      L9_2 = L9_2[1]
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = SetVehicleNeonLightEnabled
      L7_2 = A0_2
      L8_2 = 1
      L9_2 = A1_2.neonEnabled
      L9_2 = L9_2[2]
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = SetVehicleNeonLightEnabled
      L7_2 = A0_2
      L8_2 = 2
      L9_2 = A1_2.neonEnabled
      L9_2 = L9_2[3]
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = SetVehicleNeonLightEnabled
      L7_2 = A0_2
      L8_2 = 3
      L9_2 = A1_2.neonEnabled
      L9_2 = L9_2[4]
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = A1_2.neonColor
    if L6_2 then
      L6_2 = SetVehicleNeonLightsColour
      L7_2 = A0_2
      L8_2 = A1_2.neonColor
      L8_2 = L8_2[1]
      L9_2 = A1_2.neonColor
      L9_2 = L9_2[2]
      L10_2 = A1_2.neonColor
      L10_2 = L10_2[3]
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.headlightColor
    if L6_2 then
      L6_2 = SetVehicleHeadlightsColour
      L7_2 = A0_2
      L8_2 = A1_2.headlightColor
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.interiorColor
    if L6_2 then
      L6_2 = SetVehicleInteriorColour
      L7_2 = A0_2
      L8_2 = A1_2.interiorColor
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.wheelSize
    if L6_2 then
      L6_2 = SetVehicleWheelSize
      L7_2 = A0_2
      L8_2 = A1_2.wheelSize
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.wheelWidth
    if L6_2 then
      L6_2 = SetVehicleWheelWidth
      L7_2 = A0_2
      L8_2 = A1_2.wheelWidth
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.tyreSmokeColor
    if L6_2 then
      L6_2 = SetVehicleTyreSmokeColor
      L7_2 = A0_2
      L8_2 = A1_2.tyreSmokeColor
      L8_2 = L8_2[1]
      L9_2 = A1_2.tyreSmokeColor
      L9_2 = L9_2[2]
      L10_2 = A1_2.tyreSmokeColor
      L10_2 = L10_2[3]
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSpoilers
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 0
      L9_2 = A1_2.modSpoilers
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modFrontBumper
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 1
      L9_2 = A1_2.modFrontBumper
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modRearBumper
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 2
      L9_2 = A1_2.modRearBumper
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSideSkirt
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 3
      L9_2 = A1_2.modSideSkirt
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modExhaust
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 4
      L9_2 = A1_2.modExhaust
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modFrame
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 5
      L9_2 = A1_2.modFrame
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modGrille
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 6
      L9_2 = A1_2.modGrille
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modHood
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 7
      L9_2 = A1_2.modHood
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modFender
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 8
      L9_2 = A1_2.modFender
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modRightFender
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 9
      L9_2 = A1_2.modRightFender
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modRoof
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 10
      L9_2 = A1_2.modRoof
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modEngine
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 11
      L9_2 = A1_2.modEngine
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modBrakes
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 12
      L9_2 = A1_2.modBrakes
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modTransmission
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 13
      L9_2 = A1_2.modTransmission
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modHorns
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 14
      L9_2 = A1_2.modHorns
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSuspension
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 15
      L9_2 = A1_2.modSuspension
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modArmor
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 16
      L9_2 = A1_2.modArmor
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modKit17
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 17
      L9_2 = A1_2.modKit17
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modTurbo
    if L6_2 then
      L6_2 = ToggleVehicleMod
      L7_2 = A0_2
      L8_2 = 18
      L9_2 = A1_2.modTurbo
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = A1_2.modKit19
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 19
      L9_2 = A1_2.modKit19
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSmokeEnabled
    if L6_2 then
      L6_2 = ToggleVehicleMod
      L7_2 = A0_2
      L8_2 = 20
      L9_2 = A1_2.modSmokeEnabled
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = A1_2.modKit21
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 21
      L9_2 = A1_2.modKit21
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modXenon
    if L6_2 then
      L6_2 = ToggleVehicleMod
      L7_2 = A0_2
      L8_2 = 22
      L9_2 = A1_2.modXenon
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = A1_2.xenonColor
    if L6_2 then
      L6_2 = SetVehicleXenonLightsColor
      L7_2 = A0_2
      L8_2 = A1_2.xenonColor
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.modFrontWheels
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 23
      L9_2 = A1_2.modFrontWheels
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modBackWheels
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 24
      L9_2 = A1_2.modBackWheels
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modCustomTiresF
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 23
      L9_2 = A1_2.modFrontWheels
      L10_2 = A1_2.modCustomTiresF
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modCustomTiresR
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 24
      L9_2 = A1_2.modBackWheels
      L10_2 = A1_2.modCustomTiresR
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modPlateHolder
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 25
      L9_2 = A1_2.modPlateHolder
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modVanityPlate
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 26
      L9_2 = A1_2.modVanityPlate
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modTrimA
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 27
      L9_2 = A1_2.modTrimA
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modOrnaments
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 28
      L9_2 = A1_2.modOrnaments
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modDashboard
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 29
      L9_2 = A1_2.modDashboard
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modDial
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 30
      L9_2 = A1_2.modDial
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modDoorSpeaker
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 31
      L9_2 = A1_2.modDoorSpeaker
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSeats
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 32
      L9_2 = A1_2.modSeats
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSteeringWheel
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 33
      L9_2 = A1_2.modSteeringWheel
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modShifterLeavers
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 34
      L9_2 = A1_2.modShifterLeavers
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modAPlate
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 35
      L9_2 = A1_2.modAPlate
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modSpeakers
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 36
      L9_2 = A1_2.modSpeakers
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modTrunk
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 37
      L9_2 = A1_2.modTrunk
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modHydrolic
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 38
      L9_2 = A1_2.modHydrolic
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modEngineBlock
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 39
      L9_2 = A1_2.modEngineBlock
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modAirFilter
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 40
      L9_2 = A1_2.modAirFilter
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modStruts
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 41
      L9_2 = A1_2.modStruts
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modArchCover
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 42
      L9_2 = A1_2.modArchCover
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modAerials
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 43
      L9_2 = A1_2.modAerials
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modTrimB
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 44
      L9_2 = A1_2.modTrimB
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modTank
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 45
      L9_2 = A1_2.modTank
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modWindows
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 46
      L9_2 = A1_2.modWindows
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modKit47
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 47
      L9_2 = A1_2.modKit47
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.modLivery
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 48
      L9_2 = A1_2.modLivery
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = SetVehicleLivery
      L7_2 = A0_2
      L8_2 = A1_2.modLivery
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.modKit49
    if L6_2 then
      L6_2 = SetVehicleMod
      L7_2 = A0_2
      L8_2 = 49
      L9_2 = A1_2.modKit49
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
    L6_2 = A1_2.liveryRoof
    if L6_2 then
      L6_2 = SetVehicleRoofLivery
      L7_2 = A0_2
      L8_2 = A1_2.liveryRoof
      L6_2(L7_2, L8_2)
    end
  end
end
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = math
    L2_2 = L2_2.floor
    L3_2 = A0_2 + 0.5
    return L2_2(L3_2)
  end
  L2_2 = 10
  L2_2 = L2_2 ^ A1_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2 * L2_2
  L4_2 = L4_2 + 0.5
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 / L2_2
  return L3_2
end
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = DoesEntityExist
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = GetVehicleExtraColours
    L2_2 = A0_2
    L1_2, L2_2 = L1_2(L2_2)
    L3_2 = GetVehicleColours
    L4_2 = A0_2
    L3_2, L4_2 = L3_2(L4_2)
    L5_2 = GetIsVehiclePrimaryColourCustom
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = GetVehicleCustomPrimaryColour
      L6_2 = A0_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      L8_2 = {}
      L9_2 = L5_2
      L10_2 = L6_2
      L11_2 = L7_2
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L8_2[3] = L11_2
      L3_2 = L8_2
    end
    L5_2 = GetIsVehicleSecondaryColourCustom
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = GetVehicleCustomSecondaryColour
      L6_2 = A0_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      L8_2 = {}
      L9_2 = L5_2
      L10_2 = L6_2
      L11_2 = L7_2
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L8_2[3] = L11_2
      L4_2 = L8_2
    end
    L5_2 = {}
    L6_2 = 0
    L7_2 = 12
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = DoesExtraExist
      L11_2 = A0_2
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L10_2 = IsVehicleExtraTurnedOn
        L11_2 = A0_2
        L12_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2)
        L10_2 = 1 == L10_2
        L11_2 = tostring
        L12_2 = L9_2
        L11_2 = L11_2(L12_2)
        L5_2[L11_2] = L10_2
      end
    end
    L6_2 = GetVehicleMod
    L7_2 = A0_2
    L8_2 = 48
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = GetVehicleMod
    L8_2 = A0_2
    L9_2 = 48
    L7_2 = L7_2(L8_2, L9_2)
    if -1 == L7_2 then
      L7_2 = GetVehicleLivery
      L8_2 = A0_2
      L7_2 = L7_2(L8_2)
      if 0 ~= L7_2 then
        L7_2 = GetVehicleLivery
        L8_2 = A0_2
        L7_2 = L7_2(L8_2)
        L6_2 = L7_2
      end
    end
    L7_2 = {}
    L8_2 = 0
    L9_2 = 3
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = GetVehicleWheelHealth
      L13_2 = A0_2
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L7_2[L11_2] = L12_2
    end
    L8_2 = {}
    L9_2 = 0
    L10_2 = 5
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = IsVehicleTyreBurst
      L14_2 = A0_2
      L15_2 = L12_2
      L16_2 = false
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L8_2[L12_2] = L13_2
    end
    L9_2 = {}
    L10_2 = 0
    L11_2 = 5
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = IsVehicleTyreBurst
      L15_2 = A0_2
      L16_2 = L13_2
      L17_2 = true
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L9_2[L13_2] = L14_2
    end
    L10_2 = {}
    L11_2 = 0
    L12_2 = 7
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = IsVehicleWindowIntact
      L16_2 = A0_2
      L17_2 = L14_2
      L15_2 = L15_2(L16_2, L17_2)
      L15_2 = 1 == L15_2
      L10_2[L14_2] = L15_2
    end
    L11_2 = {}
    L12_2 = 0
    L13_2 = 5
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = IsVehicleDoorDamaged
      L17_2 = A0_2
      L18_2 = L15_2
      L16_2 = L16_2(L17_2, L18_2)
      L16_2 = 1 == L16_2
      L11_2[L15_2] = L16_2
    end
    L12_2 = {}
    L13_2 = GetEntityModel
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.model = L13_2
    L13_2 = GetVehicleNumberPlateText
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.plate = L13_2
    L13_2 = GetVehicleNumberPlateTextIndex
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.plateIndex = L13_2
    L13_2 = L3_1
    L14_2 = GetVehicleBodyHealth
    L15_2 = A0_2
    L14_2 = L14_2(L15_2)
    L15_2 = 0.1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.bodyHealth = L13_2
    L13_2 = L3_1
    L14_2 = GetVehicleEngineHealth
    L15_2 = A0_2
    L14_2 = L14_2(L15_2)
    L15_2 = 0.1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.engineHealth = L13_2
    L13_2 = L3_1
    L14_2 = GetVehiclePetrolTankHealth
    L15_2 = A0_2
    L14_2 = L14_2(L15_2)
    L15_2 = 0.1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.tankHealth = L13_2
    L13_2 = L3_1
    L14_2 = GetVehicleFuelLevel
    L15_2 = A0_2
    L14_2 = L14_2(L15_2)
    L15_2 = 0.1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.fuelLevel = L13_2
    L13_2 = L3_1
    L14_2 = GetVehicleDirtLevel
    L15_2 = A0_2
    L14_2 = L14_2(L15_2)
    L15_2 = 0.1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.dirtLevel = L13_2
    L13_2 = L3_1
    L14_2 = GetVehicleOilLevel
    L15_2 = A0_2
    L14_2 = L14_2(L15_2)
    L15_2 = 0.1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.oilLevel = L13_2
    L12_2.color1 = L3_2
    L12_2.color2 = L4_2
    L12_2.pearlescentColor = L1_2
    L13_2 = GetVehicleDashboardColour
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.dashboardColor = L13_2
    L12_2.wheelColor = L2_2
    L13_2 = GetVehicleWheelType
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.wheels = L13_2
    L13_2 = GetVehicleWheelSize
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.wheelSize = L13_2
    L13_2 = GetVehicleWheelWidth
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.wheelWidth = L13_2
    L12_2.tireHealth = L7_2
    L12_2.tireBurstState = L8_2
    L12_2.tireBurstCompletely = L9_2
    L13_2 = GetVehicleWindowTint
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.windowTint = L13_2
    L12_2.windowStatus = L10_2
    L12_2.doorStatus = L11_2
    L13_2 = GetVehicleXenonLightsColour
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.xenonColor = L13_2
    L13_2 = {}
    L14_2 = IsVehicleNeonLightEnabled
    L15_2 = A0_2
    L16_2 = 0
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = IsVehicleNeonLightEnabled
    L16_2 = A0_2
    L17_2 = 1
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = IsVehicleNeonLightEnabled
    L17_2 = A0_2
    L18_2 = 2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = IsVehicleNeonLightEnabled
    L18_2 = A0_2
    L19_2 = 3
    L17_2, L18_2, L19_2 = L17_2(L18_2, L19_2)
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L13_2[3] = L16_2
    L13_2[4] = L17_2
    L13_2[5] = L18_2
    L13_2[6] = L19_2
    L12_2.neonEnabled = L13_2
    L13_2 = table
    L13_2 = L13_2.pack
    L14_2 = GetVehicleNeonLightsColour
    L15_2 = A0_2
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L12_2.neonColor = L13_2
    L13_2 = GetVehicleHeadlightsColour
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.headlightColor = L13_2
    L13_2 = GetVehicleInteriorColour
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.interiorColor = L13_2
    L12_2.extras = L5_2
    L13_2 = table
    L13_2 = L13_2.pack
    L14_2 = GetVehicleTyreSmokeColor
    L15_2 = A0_2
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L12_2.tyreSmokeColor = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 0
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSpoilers = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modFrontBumper = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 2
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modRearBumper = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 3
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSideSkirt = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 4
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modExhaust = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 5
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modFrame = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 6
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modGrille = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 7
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modHood = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 8
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modFender = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 9
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modRightFender = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 10
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modRoof = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 11
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modEngine = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 12
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modBrakes = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 13
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modTransmission = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 14
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modHorns = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 15
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSuspension = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 16
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modArmor = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 17
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modKit17 = L13_2
    L13_2 = IsToggleModOn
    L14_2 = A0_2
    L15_2 = 18
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modTurbo = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 19
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modKit19 = L13_2
    L13_2 = IsToggleModOn
    L14_2 = A0_2
    L15_2 = 20
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSmokeEnabled = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 21
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modKit21 = L13_2
    L13_2 = IsToggleModOn
    L14_2 = A0_2
    L15_2 = 22
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modXenon = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 23
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modFrontWheels = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 24
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modBackWheels = L13_2
    L13_2 = GetVehicleModVariation
    L14_2 = A0_2
    L15_2 = 23
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modCustomTiresF = L13_2
    L13_2 = GetVehicleModVariation
    L14_2 = A0_2
    L15_2 = 24
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modCustomTiresR = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 25
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modPlateHolder = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 26
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modVanityPlate = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 27
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modTrimA = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 28
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modOrnaments = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 29
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modDashboard = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 30
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modDial = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 31
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modDoorSpeaker = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 32
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSeats = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 33
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSteeringWheel = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 34
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modShifterLeavers = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 35
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modAPlate = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 36
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modSpeakers = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 37
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modTrunk = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 38
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modHydrolic = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 39
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modEngineBlock = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 40
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modAirFilter = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 41
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modStruts = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 42
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modArchCover = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 43
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modAerials = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 44
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modTrimB = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 45
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modTank = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 46
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modWindows = L13_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 47
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modKit47 = L13_2
    L12_2.modLivery = L6_2
    L13_2 = GetVehicleMod
    L14_2 = A0_2
    L15_2 = 49
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.modKit49 = L13_2
    L13_2 = GetVehicleRoofLivery
    L14_2 = A0_2
    L13_2 = L13_2(L14_2)
    L12_2.liveryRoof = L13_2
    return L12_2
  else
    return
  end
end
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = GetVehicleNumberPlateText
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = lib
  L3_2 = L3_2.callback
  L3_2 = L3_2.await
  L4_2 = "origen_ilegal:server:checkOwnedVehicle"
  L5_2 = false
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = lib
  L3_2 = L3_2.callback
  L3_2 = L3_2.await
  L4_2 = "origen_ilegal:server:getVehicleList"
  L5_2 = false
  L6_2 = A0_2
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = A2_2
    L5_2 = L3_2
    L4_2(L5_2)
  else
    L4_2 = A2_2
    L5_2 = false
    L4_2(L5_2)
  end
end
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  if "engine" == A1_2 or "body" == A1_2 then
    L3_2 = A0_2 / 1000
    L2_2 = L3_2 * 100
  elseif "fuel" == A1_2 then
    L3_2 = A0_2 / 100
    L2_2 = L3_2 * 100
  end
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2
  return L3_2(L4_2)
end
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = lib
  L2_2 = L2_2.callback
  L2_2 = L2_2.await
  L3_2 = "origen_ilegal:server:getVehicleList"
  L4_2 = false
  L5_2 = A0_2
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = debugPrint
    L4_2 = "No se encontraron veh\195\173culos"
    L3_2(L4_2)
    L3_2 = Internal
    L3_2 = L3_2.ShowNotification
    L4_2 = Lang
    L5_2 = Config
    L5_2 = L5_2.Locales
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.notifications
    L4_2 = L4_2.novehicleingarage
    L3_2(L4_2)
    return
  end
  L3_2 = Config
  L3_2 = L3_2.Framework
  if "qb-core" == L3_2 then
    L3_2 = {}
    L4_2 = #L3_2
    L4_2 = L4_2 + 1
    L5_2 = {}
    L5_2.isMenuHeader = true
    L6_2 = Lang
    L7_2 = Config
    L7_2 = L7_2.Locales
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.general
    L6_2 = L6_2.garage
    L5_2.header = L6_2
    L3_2[L4_2] = L5_2
    L4_2 = pairs
    L5_2 = L2_2
    L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
    for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
      L10_2 = GetDisplayNameFromVehicleModel
      L11_2 = L9_2.status
      L11_2 = L11_2.model
      L10_2 = L10_2(L11_2)
      L11_2 = L9_2.plate
      L12_2 = #L3_2
      L12_2 = L12_2 + 1
      L13_2 = {}
      L14_2 = L10_2
      L15_2 = " | "
      L16_2 = L11_2
      L14_2 = L14_2 .. L15_2 .. L16_2
      L13_2.header = L14_2
      L14_2 = Lang
      L15_2 = Config
      L15_2 = L15_2.Locales
      L14_2 = L14_2[L15_2]
      L14_2 = L14_2.general
      L14_2 = L14_2.engine
      L15_2 = ": "
      L16_2 = L7_1
      L17_2 = L9_2.status
      L17_2 = L17_2.engine
      L18_2 = "engine"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = "% | "
      L18_2 = Lang
      L19_2 = Config
      L19_2 = L19_2.Locales
      L18_2 = L18_2[L19_2]
      L18_2 = L18_2.general
      L18_2 = L18_2.body
      L19_2 = ": "
      L20_2 = L7_1
      L21_2 = L9_2.status
      L21_2 = L21_2.body
      L22_2 = "body"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = "% | "
      L22_2 = Lang
      L23_2 = Config
      L23_2 = L23_2.Locales
      L22_2 = L22_2[L23_2]
      L22_2 = L22_2.general
      L22_2 = L22_2.fuel
      L23_2 = ": "
      L24_2 = L7_1
      L25_2 = L9_2.status
      L25_2 = L25_2.fuel
      L26_2 = "fuel"
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = "%"
      L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2
      L13_2.txt = L14_2
      L13_2.icon = "fa-solid fa-car"
      L14_2 = {}
      L14_2.event = "origen_ilegal:client:spawnVehicle"
      L15_2 = {}
      L16_2 = L9_2.status
      L16_2 = L16_2.model
      L15_2.model = L16_2
      L16_2 = L9_2.status
      L15_2.status = L16_2
      L14_2.args = L15_2
      L13_2.params = L14_2
      L3_2[L12_2] = L13_2
    end
    L4_2 = exports
    L4_2 = L4_2["qb-menu"]
    L5_2 = L4_2
    L4_2 = L4_2.openMenu
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  else
    L3_2 = Config
    L3_2 = L3_2.Framework
    if "esx" == L3_2 then
      L3_2 = {}
      L4_2 = pairs
      L5_2 = L2_2
      L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
      for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
        L10_2 = GetDisplayNameFromVehicleModel
        L11_2 = L9_2.status
        L11_2 = L11_2.model
        L10_2 = L10_2(L11_2)
        L11_2 = L9_2.plate
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L3_2
        L14_2 = {}
        L15_2 = L10_2
        L16_2 = " | "
        L17_2 = L11_2
        L15_2 = L15_2 .. L16_2 .. L17_2
        L14_2.label = L15_2
        L14_2.value = "spawnVehicle"
        L15_2 = {}
        L16_2 = L9_2.status
        L16_2 = L16_2.model
        L15_2.model = L16_2
        L16_2 = L9_2.status
        L15_2.status = L16_2
        L14_2.args = L15_2
        L12_2(L13_2, L14_2)
      end
      L4_2 = Framework
      L4_2 = L4_2.UI
      L4_2 = L4_2.Menu
      L4_2 = L4_2.Open
      L5_2 = "default"
      L6_2 = GetCurrentResourceName
      L6_2 = L6_2()
      L7_2 = "origen_ilegal_garage"
      L8_2 = {}
      L9_2 = Lang
      L10_2 = Config
      L10_2 = L10_2.Locales
      L9_2 = L9_2[L10_2]
      L9_2 = L9_2.general
      L9_2 = L9_2.garage
      L8_2.title = L9_2
      L9_2 = Config
      L9_2 = L9_2.GarageSystem
      L9_2 = L9_2.esxMenuAlign
      L8_2.align = L9_2
      L8_2.elements = L3_2
      function L9_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3.current
        L2_3 = L2_3.value
        if "spawnVehicle" == L2_3 then
          L2_3 = TriggerEvent
          L3_3 = "origen_ilegal:client:spawnVehicle"
          L4_3 = A0_3.current
          L4_3 = L4_3.args
          L2_3(L3_3, L4_3)
        end
        L2_3 = A1_3.close
        L2_3()
      end
      function L10_2(A0_3, A1_3)
        local L2_3
        L2_3 = A1_3.close
        L2_3()
      end
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = lib
  L1_2 = L1_2.callback
  L1_2 = L1_2.await
  L2_2 = "origen_ilegal:server:checkOwnedVehiclePLayer"
  L3_2 = false
  L4_2 = A0_2
  return L1_2(L2_2, L3_2, L4_2)
end
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = GetEntityModel
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = Config
  L3_2 = L3_2.GarageSystem
  L3_2 = L3_2.blackListVehicles
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = GetHashKey
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 == L1_2 then
      L8_2 = true
      return L8_2
    end
  end
  L2_2 = false
  return L2_2
end
function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = 0
  end
  if not L3_2 or 0 == L3_2 then
    L4_2 = L8_1
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  else
    if "gang_garage" == A1_2 then
      L4_2 = Config
      L4_2 = L4_2.GarageSystem
      L4_2 = L4_2.onlyOwnerGangGarage
      if not L4_2 then
        L4_2 = GetVehicleNumberPlateText
        L5_2 = L3_2
        L4_2 = L4_2(L5_2)
        L5_2 = L10_1
        L6_2 = L3_2
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = Internal
          L5_2 = L5_2.ShowNotification
          L6_2 = Lang
          L7_2 = Config
          L7_2 = L7_2.Locales
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.notifications
          L6_2 = L6_2.blacklistvehicle
          L5_2(L6_2)
          return
        end
        L5_2 = Config
        L5_2 = L5_2.GarageSystem
        L5_2 = L5_2.blockOtherPlayerVehicles
        if L5_2 then
          L5_2 = L9_1
          L6_2 = L4_2
          L5_2 = L5_2(L6_2)
          if L5_2 then
            L6_2 = Internal
            L6_2 = L6_2.ShowNotification
            L7_2 = Lang
            L8_2 = Config
            L8_2 = L8_2.Locales
            L7_2 = L7_2[L8_2]
            L7_2 = L7_2.notifications
            L7_2 = L7_2.otherplayervehicle
            L6_2(L7_2)
            return
          end
        end
        L5_2 = L4_1
        L6_2 = L3_2
        L5_2 = L5_2(L6_2)
        L6_2 = {}
        L7_2 = GetEntityModel
        L8_2 = L3_2
        L7_2 = L7_2(L8_2)
        L6_2.model = L7_2
        L7_2 = GetVehicleBodyHealth
        L8_2 = L3_2
        L7_2 = L7_2(L8_2)
        L6_2.body = L7_2
        L7_2 = GetVehicleFuelLevel
        L8_2 = L3_2
        L7_2 = L7_2(L8_2)
        L6_2.fuel = L7_2
        L7_2 = GetVehicleDirtLevel
        L8_2 = L3_2
        L7_2 = L7_2(L8_2)
        L6_2.dirt = L7_2
        L7_2 = GetVehicleEngineHealth
        L8_2 = L3_2
        L7_2 = L7_2(L8_2)
        L6_2.engine = L7_2
        L6_2.mods = L5_2
        L7_2 = TriggerServerEvent
        L8_2 = "origen_ilegal:server:storeVehicle"
        L9_2 = A1_2
        L10_2 = A0_2
        L11_2 = L4_2
        L12_2 = L6_2
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
        L7_2 = TriggerEvent
        L8_2 = "origen_ilegal:server:garageInOunt"
        L9_2 = false
        L10_2 = L4_2
        L11_2 = L3_2
        L7_2(L8_2, L9_2, L10_2, L11_2)
        L7_2 = TriggerServerEvent
        L8_2 = "origen_ilegal:server:garageInOunt"
        L9_2 = false
        L10_2 = L4_2
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = L1_1
        L8_2 = L3_2
        L7_2(L8_2)
        return
      end
    end
    L4_2 = L5_1
    L5_2 = L3_2
    function L6_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
      if A0_3 then
        L1_3 = GetVehicleNumberPlateText
        L2_3 = L3_2
        L1_3 = L1_3(L2_3)
        L2_3 = L4_1
        L3_3 = L3_2
        L2_3 = L2_3(L3_3)
        L3_3 = {}
        L4_3 = GetEntityModel
        L5_3 = L3_2
        L4_3 = L4_3(L5_3)
        L3_3.model = L4_3
        L4_3 = GetVehicleBodyHealth
        L5_3 = L3_2
        L4_3 = L4_3(L5_3)
        L3_3.body = L4_3
        L4_3 = GetVehicleFuelLevel
        L5_3 = L3_2
        L4_3 = L4_3(L5_3)
        L3_3.fuel = L4_3
        L4_3 = GetVehicleDirtLevel
        L5_3 = L3_2
        L4_3 = L4_3(L5_3)
        L3_3.dirt = L4_3
        L4_3 = GetVehicleEngineHealth
        L5_3 = L3_2
        L4_3 = L4_3(L5_3)
        L3_3.engine = L4_3
        L3_3.mods = L2_3
        L4_3 = TriggerServerEvent
        L5_3 = "origen_ilegal:server:storeVehicle"
        L6_3 = A1_2
        L7_3 = A0_2
        L8_3 = L1_3
        L9_3 = L3_3
        L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
        L4_3 = TriggerEvent
        L5_3 = "origen_ilegal:server:garageInOunt"
        L6_3 = false
        L7_3 = L1_3
        L8_3 = L3_2
        L4_3(L5_3, L6_3, L7_3, L8_3)
        L4_3 = TriggerServerEvent
        L5_3 = "origen_ilegal:server:garageInOunt"
        L6_3 = false
        L7_3 = L1_3
        L4_3(L5_3, L6_3, L7_3)
        L4_3 = L1_1
        L5_3 = L3_2
        L4_3(L5_3)
      else
        L1_3 = ShowNotification
        L2_3 = Lang
        L3_3 = Config
        L3_3 = L3_3.Locales
        L2_3 = L2_3[L3_3]
        L2_3 = L2_3.notifications
        L2_3 = L2_3.novehicleowner
        L1_3(L2_3)
      end
    end
    L4_2(L5_2, L6_2)
  end
end
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 100
  end
  L3_2 = exports
  L3_2 = L3_2.LegacyFuel
  L4_2 = L3_2
  L3_2 = L3_2.SetFuel
  L5_2 = A0_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end
L13_1 = RegisterNetEvent
L14_1 = "origen_ilegal:client:spawnVehicle"
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.model
  L2_2 = A0_2.status
  L2_2 = L2_2.mods
  L3_2 = L2_2.plate
  if not L1_2 then
    L4_2 = debugPrint
    L5_2 = "No se encontr\195\179 el modelo"
    L4_2(L5_2)
    return
  end
  L4_2 = lib
  L4_2 = L4_2.callback
  L4_2 = L4_2.await
  L5_2 = "origen_ilegal:server:takeOut"
  L6_2 = false
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L5_2 = debugPrint
    L6_2 = "No se pudo sacar el veh\195\173culo de la base de datos"
    L5_2(L6_2)
    return
  end
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = SetEntityHeading
    L2_3 = A0_3
    L3_3 = GetEntityHeading
    L4_3 = PlayerPedId
    L4_3, L5_3, L6_3 = L4_3()
    L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3, L5_3, L6_3)
    L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
    L1_3 = L2_1
    L2_3 = A0_3
    L3_3 = L2_2
    L1_3(L2_3, L3_3)
    L1_3 = GetVehicleNumberPlateText
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L2_3 = TriggerEvent
    L3_3 = "vehiclekeys:client:SetOwner"
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = TaskWarpPedIntoVehicle
    L3_3 = PlayerPedId
    L3_3 = L3_3()
    L4_3 = A0_3
    L5_3 = -1
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = Config
    L2_3 = L2_3.Fuel
    if "LegacyFuel" == L2_3 then
      L2_3 = L12_1
      L3_3 = A0_3
      L4_3 = A0_2.status
      L4_3 = L4_3.fuel
      L2_3(L3_3, L4_3)
    else
      L2_3 = Config
      L2_3 = L2_3.Fuel
      if "myFuel" == L2_3 then
        L2_3 = math
        L2_3 = L2_3.floor
        L3_3 = A0_2.status
        L3_3 = L3_3.fuel
        L2_3 = L2_3(L3_3)
        if not L2_3 then
          L2_3 = 100
        end
        L3_3 = exports
        L3_3 = L3_3.myFuel
        L4_3 = L3_3
        L3_3 = L3_3.SetFuel
        L5_3 = A0_3
        L6_3 = L2_3
        L3_3(L4_3, L5_3, L6_3)
      else
        L2_3 = Custom
        L2_3 = L2_3.SetFuel
        L3_3 = A0_3
        L4_3 = A0_2.status
        L4_3 = L4_3.fuel
        L2_3(L3_3, L4_3)
      end
    end
    L2_3 = TriggerEvent
    L3_3 = "origen_ilegal:server:garageInOunt"
    L4_3 = true
    L5_3 = L1_3
    L6_3 = A0_3
    L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = TriggerServerEvent
    L3_3 = "origen_ilegal:server:garageInOunt"
    L4_3 = true
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  L6_2 = FW_SpawnVehicle
  L7_2 = L1_2
  L8_2 = L5_2
  L9_2 = GetEntityCoords
  L10_2 = PlayerPedId
  L10_2 = L10_2()
  L9_2 = L9_2(L10_2)
  L10_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2)
end
L13_1(L14_1, L15_1)
L13_1 = exports
L14_1 = "fnOpenGarage"
L15_1 = L11_1
L13_1(L14_1, L15_1)
