require "src.map"
require "src.entities.player"
require "src.entities.coin"
require "src.collisionManager"
require "src.entities.orc"

-- used to display hitboxes, when true
debug = false

-- score/coin counter
coinCounter = 0 

function love.load()
    -- for pixel art game, we want to use nearest neighbor filter
    love.graphics.setDefaultFilter("nearest", "nearest")

    map = Map.new()

    physical_objects = {}
    
    player = Player.new(300, 400)
    table.insert(physical_objects, player)

    local coin1 = Coin.new(400, 500)
    table.insert(physical_objects, coin1)
    local coin2 = Coin.new(880, 520)
    table.insert(physical_objects, coin2)

    local orc = Orc.new(600, 140)
    table.insert(physical_objects, orc)
    
    collisionManager = CollisionManager.new()

    collisionManager:addCollision(player, coin1, function() collectCoin(coin1) end, true)
    collisionManager:addCollision(player, coin2, function() collectCoin(coin2) end, true)
    collisionManager:addCollision(player, orc, function() player:flashDamage() end, false)
end

function love.update(dt)
    for i = #physical_objects, 1, -1 do
        local object = physical_objects[i]
        object:update(dt, map)

        if object.destroyed then
            object:destroy()
            table.remove(physical_objects, i)
        end
    end
    map:update(dt)
    collisionManager:update(dt)
end

function love.draw()
    map:draw()

    for i = #physical_objects, 1, -1 do
        physical_objects[i]:draw()
    end

    -- coin counter
    love.graphics.print("Coins: " .. coinCounter, 10, 10)
end

-- draw hitbox rectangle when debug mode on
function drawHitbox(hb, color)
    if debug == true then
        love.graphics.setColor(color)
        love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
        
        -- reset color
        love.graphics.setColor(1, 1, 1, 1)
    end
end

-- collect coin
function collectCoin(coin)
    coin:collect()
    coinCounter = coinCounter + 1
end