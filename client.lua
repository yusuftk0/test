local Cooldown = false

local function ShowNotification(message)
    lib.notify({
        description = message,
        type = 'inform'
    })
end

local function SpawnMotor()
    if Cooldown then
        ShowNotification('You must wait before spawning another motor.')
        return
    end

    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    RequestModel('sanchez')

    while not HasModelLoaded('sanchez') do
        Wait(100)
    end

    local vehicle = CreateVehicle('sanchez', coords.x + 2.0, coords.y, coords.z, GetEntityHeading(playerPed), true, false)

    if not DoesEntityExist(vehicle) then
        return
    end

    SetPedIntoVehicle(playerPed, vehicle, -1)
    SetModelAsNoLongerNeeded('sanchez')

    Cooldown = true

    ShowNotification('Motor spawned successfully.')

    CreateThread(function()
        Wait(300000)
        Cooldown = false
    end)
end

RegisterCommand('motor', SpawnMotor, false)