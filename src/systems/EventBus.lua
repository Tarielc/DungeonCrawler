local EventBus = {}
local listeners = {}

function EventBus.on(event, callback)
    if listeners[event] == nil then
        listeners[event] = {}
    end

    table.insert(listeners[event], callback)
end

function EventBus.emit(event, ...)

    local callbacks = listeners[event]
    if callbacks == nil then
        return
    end

    for i=1, #callbacks do
        callbacks[i](...)
    end
end

return EventBus