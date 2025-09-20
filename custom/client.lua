function ShowHelpNotification(msg)
    -- Put your code here if you want to use a custom notification
end

function canOpenGangMenu()
    local retreval = true
    -- INSERT YOUR OWN CODE HERE TO CHECK IF THE PLAYER CAN OPEN THE GANG MENU 
    return retreval
end

function onPlayerVisibleToggle(state)
    if state then
        -- The player is visible
    else
        -- The player is not visible
    end
end

function HideHelpNotification()
    if Config.Framework == "qb-core" then 
        exports["qb-core"]:HideText()
        return
    end
    -- Write your code here if you want to use a custom notification and delete the code above
end

RegisterNetEvent('origen_ilegal:sendDispatch', function(tittle, message, type, coords, vehicle)
    if not vehicle then
        TriggerServerEvent("SendAlert:police", {
            coords = coords,
            title = tittle,
            job = "police",
            type = type,
        })
    else
        local vehicle = vehicle
        TriggerServerEvent("SendAlert:police", {
            coords = coords,
            title = tittle,
            type = type,
            job = "police",
            message = message,
            metadata = {
                model = GetLabelText(GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))),
                color = {GetVehicleColor(vehicle)},
                plate = GetVehicleNumberPlateText(vehicle)
            }
        })
    end
end)

function OpenStash(Sid, Sslots, label, create)
    --INSERT YOUR OWN CODE HERE TO OPEN THE STASH
end

function openPlayerInventory(pID, playerPed)
    --INSERT YOUR OWN CODE HERE TO OPEN THE PLAYER INVENTORY
end

function OpenOutfitMenu()
    if Config.Clothes == "qb-clothing" then 
        TriggerEvent('qb-clothing:client:openOutfitMenu')
    elseif Config.Clothes == "illenium-appearance" then
        TriggerEvent('illenium-appearance:client:openOutfitMenu')
    else
        Internal.ShowNotification(Lang[Config.Locales].notifications.no_clothing_system)
    end
end

function handCuff(cb)
    cb(true)
end

--? This function is used to check if the player can search another player
local animsToSearch = {
    { dict = 'missminuteman_1ig_2', anim = 'handsup_base', flag = 3 },
    { dict = 'mp_arresting', anim = 'idle', flag = 3 },
    { dict = 'random@mugging3', anim = 'handsup_standing_base', flag = 3},
    { dict = 'combat@damage@writhe', anim = 'writhe_loop', flag = 3 },
    { dict = 'veh@low@front_ps@idle_duck', anim = 'sit', flag = 3 },
    { dict = 'move_injured_ground', anim = 'front_loop', flag = 3 },
    { dict = 'dead', anim = 'dead_a', flag = 3 },
}

function CanSearchPlayer(player)
    -- Check if player can search another player
    for k,v in pairs(animsToSearch) do
        if IsEntityPlayingAnim(GetPlayerPed(player), v.dict, v.anim, v.flag) == 1 then
            return true
        end
    end
    if IsEntityDead(GetPlayerPed(player)) then
        return true
    end
    Internal.ShowNotification(Lang[Config.Locales].notifications.cant_search)
    return false
end

function CantSellDrugs(itemName)
    -- Check if player can sell drugs
    return true
end