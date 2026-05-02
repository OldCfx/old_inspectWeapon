local function RequestAnimation(dict)
    if HasAnimDictLoaded(dict) then return true end
    RequestAnimDict(dict)
    local timeout = 1000
    while not HasAnimDictLoaded(dict) and timeout > 0 do
        timeout = timeout - 1
        Wait(1)
    end
    return HasAnimDictLoaded(dict)
end

local function GetAnimationData(group)
    for i = 1, #Config.Animations do
        local data = Config.Animations[i]
        for j = 1, #data.groups do
            if data.groups[j] == group then
                return data
            end
        end
    end
    return nil
end

local function playInspectWeapon()
    local ped = PlayerPedId()
    local weapon = GetSelectedPedWeapon(ped)
    local group = GetWeapontypeGroup(weapon)
    local animData = GetAnimationData(group)

    if not animData or not IsPedArmed(ped, 7) or IsPedInAnyVehicle(ped, true) then
        return
    end

    if IsEntityPlayingAnim(ped, animData.dict, animData.anim, 3) then
        return
    end

    if RequestAnimation(animData.dict) then
        local flag = Config.Settings.MovementAllowed and 49 or 48

        TaskPlayAnim(ped, animData.dict, animData.anim, 1.0, -1.0, -1, flag, 0, false, false, false)

        CreateThread(function()
            Wait(100)
            while IsEntityPlayingAnim(ped, animData.dict, animData.anim, 3) do
                local isAiming = Config.Settings.CancelOnAim and
                    (GetControlNormal(0, 25) > 0.1 or IsPlayerFreeAiming(PlayerId()))
                local isShooting = Config.Settings.CancelOnShoot and
                    (IsPedShooting(ped) or GetControlNormal(0, 24) > 0.1)
                local pressedCancel = IsControlJustPressed(0, Config.Settings.CancelKey)

                if isAiming or isShooting or pressedCancel then
                    StopAnimTask(ped, animData.dict, animData.anim, 1.5)
                    break
                end

                Wait(Config.Settings.WaitTime)
            end
            RemoveAnimDict(animData.dict)
        end)
    end
end

RegisterCommand("inspectweapon", function()
    playInspectWeapon()
end, false)

RegisterKeyMapping("inspectweapon", "Inspecter l'arme", "keyboard", "G")
