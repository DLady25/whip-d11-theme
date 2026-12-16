-- whip_core hands its page the theme as soon as whip_core starts on this game, which can be before this resource
-- has: theme.css does not load yet and the page keeps WHIP's base look (welcome and loading screens) until the
-- character loads. Once started here, ask the server to send it again (server.lua: only while this theme is
-- WHIP's active one). A few tries: the page may not be listening yet on the first.
CreateThread(function()
    for _, ms in ipairs({ 500, 2500, 6000 }) do
        Wait(ms)
        TriggerServerEvent('d11_theme:server:resend')
    end
end)
