local function collectTelemetry()
    local players = {}
    for _, id in ipairs(Config.SharePlayerNames and GetPlayers() or {}) do
        if #players >= 100 then break end
        table.insert(players, {
            id = tonumber(id),
            name = GetPlayerName(id) or 'Unknown'
        })
    end

    local resources = {}
    local count = GetNumResources()
    for i = 0, count - 1 do
        local name = GetResourceByFindIndex(i)
        if #resources >= 200 then break end
        if name then
            table.insert(resources, {
                name = name,
                state = GetResourceState(name)
            })
        end
    end

    return {
        
        playerCount = #GetPlayers(),
        players = players,
        resources = resources,
        timestamp = os.time()
    }
end

CreateThread(function()
    while true do
        if Void.connected() then Void.request('heartbeat',collectTelemetry(),function() end) end
        Wait(Config.HeartbeatIntervalMs)
    end
end)
