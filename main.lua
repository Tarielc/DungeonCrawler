local sti = require "Libraries/sti"
require "player"

-- used to display hitboxes, when true
debug = true

function love.load()
    -- for pixel art game, we want to use nearest neighbor filter
    love.graphics.setDefaultFilter("nearest", "nearest")

    map = sti("maps/dungeon.lua")

    physical_objects = {}

    player = Player.new(300, 400)
    table.insert(physical_objects, player)
end

function love.update(dt)
    for _, object in ipairs(physical_objects) do
        object:update(dt)
    end
    map:update(dt)
end

function love.draw()
    map:draw()

    for _, object in ipairs(physical_objects) do
        object:draw()
    end

end