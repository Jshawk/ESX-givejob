local ESX = exports['es_extended']:getSharedObject()

local function isAdmin(xPlayer)
    if not xPlayer then
        return false
    end

    local group = xPlayer.getGroup()
    return Config.AdminGroups[group] == true
end

local function findPlayer(sourceId)
    local targetId = tonumber(sourceId)
    if not targetId then
        return nil
    end

    return ESX.GetPlayerFromId(targetId)
end

RegisterCommand('givejob', function(source, args)
    if source == 0 then
        return
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not isAdmin(xPlayer) then
        TriggerClientEvent('esx:showNotification', source, 'You are not authorized to use this command.')
        return
    end

    local target = tonumber(args[1])
    if not target then
        TriggerClientEvent('esx:showNotification', source, 'Usage: /givejob [playerId]')
        return
    end

    local targetPlayer = findPlayer(target)
    if not targetPlayer then
        TriggerClientEvent('esx:showNotification', source, 'Invalid player ID.')
        return
    end

    TriggerClientEvent('esx_givejob:openMenu', source, Config.Jobs, target)
end, false)

RegisterNetEvent('esx_givejob:setJob', function(jobName, targetId)
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)
    if not isAdmin(xPlayer) then
        TriggerClientEvent('esx:showNotification', source, 'You are not authorized to do that.')
        return
    end

    local targetPlayer = findPlayer(targetId)
    if not targetPlayer then
        TriggerClientEvent('esx:showNotification', source, 'Target player not found.')
        return
    end

    local jobExists = false
    for i = 1, #Config.Jobs do
        if Config.Jobs[i].name == jobName then
            jobExists = true
            break
        end
    end

    if not jobExists then
        TriggerClientEvent('esx:showNotification', source, 'Invalid job.')
        return
    end

    targetPlayer.setJob(jobName, 0)
    TriggerClientEvent('esx:showNotification', source, ('Set job for ID %s to %s.'):format(targetId, jobName))
    TriggerClientEvent('esx:showNotification', targetId, ('Your job has been set to %s.'):format(jobName))
end)
