Config = {}

Config.VoidEndpoint = GetConvar('void_api','')..'heartbeat'
Config.PairingKey = GetConvar('void_bridge_key', '')
Config.HeartbeatIntervalMs = 15000

Void={api=Config.VoidEndpoint:gsub('heartbeat$',''),platform='fivem'}

Config.AllowedScripts = {} -- explicitly grant each server resource
Config.SharePlayerNames = false

if not Void.api:match('^https://[%w%.%-]+/v1/nexus/$') then Void.api=nil;error('Set void_api to the trusted HTTPS Nexus base') end
