ESX = exports.es_extended:getSharedObject()

local VehicleNitrous = {}

ESX.RegisterServerCallback('nos:GetNosLoadedVehs', function(source, cb)
    cb(VehicleNitrous)
end)

RegisterCommand('id', function(source, args, rawCommand)
    local playerId = source

    TriggerClientEvent('ms-notify:SendAlert', source, "ID : "..source)
end, true)

RegisterNetEvent('qb-carwash:server:washCar', function()
    local src = source
    local Player = ESX.GetPlayerFromId(src)

    if xPlayer.removeMoney('cash', Config.DefaultPrice, "car-washed") then
        TriggerClientEvent('qb-carwash:client:washCar', src)
    elseif xPlayer.removeMoney('bank', Config.DefaultPrice, "car-washed") then
        TriggerClientEvent('qb-carwash:client:washCar', src)
    else
        xPlayer.showNotification( src, 'You dont have enough money..', 'error')
    end
end)

ESX.RegisterServerCallback('smallresources:server:GetCurrentPlayers', function(source, cb)
    local TotalPlayers = 0
    for k, v in pairs(ESX.GetExtendedPlayers()) do
        TotalPlayers = TotalPlayers + 1
    end
    cb(TotalPlayers)
end)
