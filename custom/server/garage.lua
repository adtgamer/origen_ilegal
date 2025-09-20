RegisterNetEvent('origen_ilegal:server:garageInOunt', function(take, plate)
    local table_name, plate_column, state_column = 'player_vehicles', 'plate', 'state'
    if Config.Framework == 'esx' then
        table_name, plate_column, state_column = 'owned_vehicles', 'plate', 'stored'
    end
    local state = take and 0 or 3
    local query = 'UPDATE ' .. table_name .. ' SET ' .. state_column .. ' = @state WHERE ' .. plate_column .. ' = @plate OR ' .. plate_column .. ' = @plate_with_spaces'
    local parameters = { ['@plate'] = plate, ['@plate_with_spaces'] = string.gsub(plate, "%s+", ""), ['@state'] = state }
    MySQL.query(query, parameters)
    
    if take then
        --? Take out vehicle from garage of gang
    else
        --? Save vehicle in garage of gang
    end
end)