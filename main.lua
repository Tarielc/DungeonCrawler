require "src.map"
require "src.entities.player"
require "src.entities.coin"
require "src.collisionManager"
require "src.entities.orc"

-- used to display hitboxes, when true
local debug = true

-- score/coin counter
coinCounter = 0 

function love.load()
    -- for pixel art game, we want to use nearest neighbor filter
    love.graphics.setDefaultFilter("nearest", "nearest")

    map = Map.new()

    entities = {}
    
    player = Player.new(300, 400)
    table.insert(entities, player)

    local coin1 = Coin.new(400, 500)
    table.insert(entities, coin1)
    local coin2 = Coin.new(880, 520)
    table.insert(entities, coin2)

    local orc = Orc.new(600, 140)
    table.insert(entities, orc)
    
    collisionManager = CollisionManager.new()

    collisionManager:addCollision(player, coin1, function() collectCoin(coin1) end, true)
    collisionManager:addCollision(player, coin2, function() collectCoin(coin2) end, true)
    collisionManager:addCollision(player, orc, function() player:flashDamage() end, false)
end

function love.update(dt)
    for i = #entities, 1, -1 do
        local object = entities[i]
        object:update(dt, map)

        if object.destroyed then
            object:destroy()
            table.remove(entities, i)
        end
    end
    map:update(dt)
    collisionManager:update(dt)
end

function love.draw()
    map:draw()

    for i = #entities, 1, -1 do
        entities[i]:draw()
    end

    -- coin counter
    love.graphics.print("Coins: " .. coinCounter, 10, 10)
    
    if debug == true then
        for _, entity in ipairs(entities) do
            if entity.hitbox then
                drawHitbox(entity:getHitbox())
            end
        end
    end
end

function drawHitbox(hb)
    love.graphics.setColor(hb.color)
    love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
    love.graphics.setColor(WHITE)
end


-- collect coin
function collectCoin(coin)
    coin:collect()
    coinCounter = coinCounter + 1
end
