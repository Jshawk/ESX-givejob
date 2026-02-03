local ESX = exports['es_extended']:getSharedObject()

RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob', function(job)
    ESX.PlayerData.job = job
end)

RegisterNetEvent('esx_givejob:openMenu', function(jobs, target)
    local options = {}

    for i = 1, #jobs do
        options[#options + 1] = {
            title = jobs[i].label,
            description = jobs[i].name,
            event = 'esx_givejob:selectJob',
            args = {
                job = jobs[i].name,
                target = target,
            }
        }
    end

    lib.registerContext({
        id = 'esx_givejob_menu',
        title = 'Select Job',
        options = options,
    })

    lib.showContext('esx_givejob_menu')
end)

RegisterNetEvent('esx_givejob:selectJob', function(data)
    TriggerServerEvent('esx_givejob:setJob', data.job, data.target)
end)
