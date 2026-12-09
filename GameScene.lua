require "src.map"
require "src.entities.player"
require "src.entities.coin"
require "src.collisionManager"
require "src.entities.orc"
local CONFIG = require "gameConfig"

GameScene = {}
GameScene.__index = GameScene

function GameScene.new()

    local self = {}
    setmetatable(self, GameScene)

    self:load()
    self.coinCounter = 0

    return self
end
-- used to display hitboxes, when true
-- score/coin counter

function GameScene:load()
    -- for pixel art game, we want to use nearest neighbor filter
    love.graphics.setDefaultFilter("nearest", "nearest")

    self.map = Map.new()

    self.entities = {}
    
    self.player = Player.new(300, 400)
    table.insert(self.entities, self.player)

    local coin1 = Coin.new(400, 500)
    table.insert(self.entities, coin1)
    local coin2 = Coin.new(880, 520)
    table.insert(self.entities, coin2)

    local orc = Orc.new(600, 140)
    table.insert(self.entities, orc)
    
    self.collisionManager = CollisionManager.new()

    self.collisionManager:addCollision(self.player, coin1, function() self:collectCoin(coin1) end, true)
    self.collisionManager:addCollision(self.player, coin2, function() self:collectCoin(coin2) end, true)
    self.collisionManager:addCollision(self.player, orc, function() self.player:flashDamage() end, false)
end

function GameScene:update(dt)
    for i = #self.entities, 1, -1 do
        local object = self.entities[i]
        object:update(dt, self.map)

        if object.destroyed then
            object:destroy()
            table.remove(self.entities, i)
        end
    end
    self.map:update(dt)
    self.collisionManager:update(dt)
end

function GameScene:draw()
    self.map:draw()

    for i = #self.entities, 1, -1 do
        self.entities[i]:draw()
    end

    -- coin counter
    love.graphics.print("Coins: " .. self.coinCounter, 10, 10)
    

    -- only drawn if debug is true
    if CONFIG.debug == true then
        for _, entity in ipairs(self.entities) do
            if entity.hitbox then
                self:drawHitbox(entity:getHitbox())
            end
        end
    end
end

function GameScene:drawHitbox(hb)
    love.graphics.setColor(hb.color)
    love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
    love.graphics.setColor(WHITE)
end

-- collect coin
function GameScene:collectCoin(coin)
    coin:collect()
    self.coinCounter = self.coinCounter + 1
end

function GameScene:keypressed(key)
    if key == "escape" then
        NextSceneId = "MainMenuScene"
    end

end

return GameScene