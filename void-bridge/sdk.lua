exports('TriggerVoidEvent', function(name, summary)
    local resource = GetInvokingResource()
    if not resource or Config.AllowedScripts[resource] ~= true then return false end
    if not Void.connected() or type(name) ~= 'string' or type(summary) ~= 'string' then return false end
    Void.request('events',{event=name,summary=summary},function() end)
    return true
end)
