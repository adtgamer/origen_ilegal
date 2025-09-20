Custom.AddBlackMoney = function(src, amount)
    if Config.Framework == 'qb-core' then
        local xPlayer = Framework.Functions.GetPlayer(src)
        local success = xPlayer.Functions.AddItem('marked_bills', ammount)
        return success
    elseif Config.Framework == 'esx' then
        local xPlayer = Framework.GetPlayerFromId(src)
        xPlayer.addAccountMoney('black_money', amount)
        return true
    end
end

Custom.RemoveBlackMoney = function(src, amount)
    if Config.Framework == 'qb-core' then
        local xPlayer = Framework.Functions.GetPlayer(src)
        local success = xPlayer.Functions.RemoveItem('marked_bills', amount)
        return success
    elseif Config.Framework == 'esx' then
        local xPlayer = Framework.GetPlayerFromId(src)
        local moneyCount = xPlayer.getAccount('black_money').money
        if moneyCount >= amount then
            xPlayer.removeAccountMoney('black_money', amount)
            return true
        else
            return false
        end
    end
end

Custom.AddMoney = function(src, amount)
    if Config.Framework == 'qb-core' then
        local xPlayer = Framework.Functions.GetPlayer(src)
        local success = xPlayer.Functions.AddMoney('cash', amount)
        return succes
    elseif Config.Framework == 'esx' then
        local xPlayer = Framework.GetPlayerFromId(src)
        xPlayer.addMoney(amount)
        return true
    end
end

Custom.RemoveMoney = function(src, amount)
    if Config.Framework == 'qb-core' then
        local xPlayer = Framework.Functions.GetPlayer(src)
        local success = xPlayer.Functions.RemoveMoney('cash', amount)
        return success
    elseif Config.Framework == 'esx' then
        local xPlayer = Framework.GetPlayerFromId(src)
        local moneyCount = xPlayer.getMoney()
        if moneyCount >= amount then
            xPlayer.removeMoney(amount)
            return true
        else
            return false
        end
    end
end
