local EventBus = {}
local listeners = {}

function EventBus.on(event, callback)
    local callbacks = listeners[event]

    if callbacks == nil then
        callbacks = {}
        listeners[event] = callbacks
    end

    local entry = {callback = callback}
    -- local entry = callback
    table.insert(callbacks, entry)
    
    return function()
        if entry.callback == nil then
            return
        end

        entry.callback = nil
        for i = 1, #callbacks do
            if callbacks[i] == entry then
                table.remove(callbacks, i)
                break
            end
        end

        if #callbacks == 0 then
            listeners[event] = nil
        end

    end
end

function EventBus.emit(event, ...)

    local callbacks = listeners[event]
    if callbacks == nil then
        return
    end

    local snapshot = {}
    for i=1, #callbacks do
        snapshot[i] = callbacks[i]
    end

    for i = 1, #snapshot do
        local callback = snapshot[i].callback
        if callback then
            callback(...)
        end
    end
end

return EventBus