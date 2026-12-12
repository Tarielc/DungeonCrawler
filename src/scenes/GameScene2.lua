-- require "src.map"
-- require "src.entities.player"
-- require "src.entities.coin"
-- require "src.collisionManager"
-- require "src.entities.orc"
-- local CONFIG = require "CONFIG"
-- local EventBus = require "src.systems.EventBus"
-- local EVENTS = require "src.data.EVENTS"

-- local Scene = require "src.scenes.Scene"
-- local GameScene = setmetatable({}, {__index = Scene})
-- GameScene.__index = GameScene

-- function GameScene.new()

--     local self = setmetatable({}, GameScene)

--     Scene.init(self)
--     self.sceneIndex = "GameScene2"
--     self:openHud("GameHud")
    
--     self:load()
--     self.isPaused = false
    

--     return self
-- end

-- function GameScene:togglePause()
--     self.isPaused = not self.isPaused
--     EventBus.emit(EVENTS.pauseToggle, self.isPause)
--     if self.isPaused then
--         self:openHud("PauseHud")
--     else
--         self:openHud("GameHud")
--     end
-- end

-- function GameScene:load()
--     -- for pixel art game, we want to use nearest neighbor filter
--     self.coinCounter = 0
--     self.map = Map.new()

--     self.entities = {}
    
--     self.player = Player.new(300, 400)
--     table.insert(self.entities, self.player)

--     local coin1 = Coin.new(400, 500)
--     table.insert(self.entities, coin1)
--     local coin2 = Coin.new(880, 520)
--     table.insert(self.entities, coin2)

--     local orc = Orc.new(600, 140)
--     table.insert(self.entities, orc)
    
--     self.collisionManager = CollisionManager.new()

--     self.collisionManager:addCollision(self.player, coin1, function() self:collectCoin(coin1) end, true)
--     self.collisionManager:addCollision(self.player, coin2, function() self:collectCoin(coin2) end, true)
--     self.collisionManager:addCollision(self.player, orc, function() self.player:flashDamage() end, false)
-- end

-- function GameScene:update(dt)
--     Scene.update(self, dt)
--     if self.isPaused then
--         return
--     end

--     for i = #self.entities, 1, -1 do
--         local object = self.entities[i]
--         object:update(dt, self.map)

--         if object.destroyed then
--             object:destroy()
--             table.remove(self.entities, i)
--         end
--     end
--     self.map:update(dt)
--     self.collisionManager:update(dt)
-- end

-- function GameScene:draw()
--     self.map:draw()

--     for i = #self.entities, 1, -1 do
--         self.entities[i]:draw()
--     end

--     -- coin counter
--     love.graphics.print("Coins: " .. self.coinCounter, 10, 10)
    

--     -- only drawn if debug is true
--     if CONFIG.debug == true then
--         for _, entity in ipairs(self.entities) do
--             if entity.hitbox then
--                 self:drawHitbox(entity:getHitbox())
--             end
--         end
--     end

--     Scene.draw(self)
-- end

-- function GameScene:drawHitbox(hb)
--     love.graphics.setColor(hb.color)
--     love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
--     love.graphics.setColor(WHITE)
-- end

-- -- collect coin
-- function GameScene:collectCoin(coin)
--     coin:collect()
--     self.coinCounter = self.coinCounter + 1
-- end

-- return GameScene