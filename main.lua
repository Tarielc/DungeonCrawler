require "player"

function love.load()
    physical_objects = {}

    player = Player.new(300, 400)

    table.insert(physical_objects, player)
end

function love.update(dt)
    for _, object in ipairs(physical_objects) do
        object:update(dt)
    end
end

function love.draw()
    for _, object in ipairs(physical_objects) do
        object:draw()
    end
end