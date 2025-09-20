
--@ gang: The gang ID
--@ garagetype: The type of the garage (e.g., "garage", "gang_garage")
--@ coords: The coordinates of the garage vector4(x, y, z, w)
--@ vehicle: nil or the vehicle
Custom.OpenGarage = function(gang, garagetype, coords, vehicle)
    -- Put your code here if you want to use a custom garage system
end

RegisterNetEvent('origen_ilegal:server:garageInOunt', function(take, plate, vehicle)
    if take then
        --? Take out vehicle from garage of gang
    else
        --? Save vehicle in garage of gang
    end
end)

Custom.SetFuel = function(vehicle, fuel)
    if not vehicle or not DoesEntityExist(vehicle) then return end
    local lvl = math.max(0.0, math.min(100.0, fuel or 0.0))
    -- cdn-fuel export (commonly):
    if exports and exports['cdn-fuel'] and exports['cdn-fuel'].SetFuel then
        exports['cdn-fuel']:SetFuel(vehicle, lvl)
        return
    end
    -- LegacyFuel fallback (caso esteja usando outro fuel)
    if exports and exports['LegacyFuel'] and exports['LegacyFuel'].SetFuel then
        exports['LegacyFuel']:SetFuel(vehicle, lvl)
        return
    end
    -- ps-fuel fallback por evento
    TriggerEvent('ps-fuel:setFuel', vehicle, lvl)
end