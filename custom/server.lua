--? CHECK IF PLAYER IS STAFF
function isPlayerStaff(src)
    if Config.Framework == 'qb-core' then
        local permissions = Framework.Functions.GetPermission(src)
        for _, permission in ipairs(Config.GroupPermissions) do
            if IsPlayerAceAllowed(src, permission) or IsPlayerAceAllowed(src, 'command') or permissions[permission] then
                return true
            end
        end
        return false
    elseif Config.Framework == 'esx' then
        local xPlayer = Framework.GetPlayerFromId(src)
        local group = 'user'
        if xPlayer then
            group = xPlayer.getGroup()
        end
        for _, permission in ipairs(Config.GroupPermissions) do
            if IsPlayerAceAllowed(src, permission) or IsPlayerAceAllowed(src, 'command') or permission == group then
                return true
            end
        end
        return false
    end
end

function GetPlayerPhone(src, identifier)
    local retrval = 'XXXXXX'
    if Config.Phone == 'lb-phone' then
        local phone = MySQL.query.await("SELECT phone_number FROM phone_phones WHERE id = ?", { identifier})
        if phone[1] then
            phone = phone[1].phone_number
            retrval = phone
        end
    end
    return retrval
end

function onDrugSell(src, drug, amount)
    --? Function on drug sell
end