local CONFIG = require "CONFIG"
local EventBus = require "src.systems.EventBus"
local EVENTS = require "src.data.EVENTS"
local RESOURCES = require "resources"
require "src.map"
local Player = require "src.entities.Player"
local Foe = require "src.entities.foe"
local ENTITIES = require "src.data.entities"
local CollisionManager = require "src.systems.CollisionManager"
local ParticleEffectsManager = require "src.systems.ParticleEffectsManager"

local Scene = require "src.scenes.Scene"
local GameScene = setmetatable({}, {__index = Scene})
GameScene.__index = GameScene

function GameScene.new(difficultyModifier)

    local self = setmetatable({}, GameScene)

    Scene.init(self)
    self.sceneIndex = "GameScene"
    self.difficultyModifier = difficultyModifier or 1
    self:openHud("GameHud")

    self.effects = ParticleEffectsManager.new()
    self.effects:createParticleEffect("hit", RESOURCES.sprites.hitEffect, 11)

    self:load()
    self.isPaused = false
    
    return self
end

function GameScene:load()
    self.map = Map.new()

    self.entities = {}

    self.player = Player.new(self, 300, 200, 2)
    local orc1 = Foe.new(self, 400, 500, ENTITIES.orc, 2, self.difficultyModifier)
    local orc2 = Foe.new(self, 500, 500, ENTITIES.orc, 2, self.difficultyModifier)
    local skeleton = Foe.new(self, 600, 500, ENTITIES.skeleton, 2, self.difficultyModifier)
    
    table.insert(self.entities, self.player)
    table.insert(self.entities, orc1)
    table.insert(self.entities, orc2)
    table.insert(self.entities, skeleton)

    self.collisions = CollisionManager.new()
    self.collisions:addSolidCollision(self.player, orc1, function() end, false)
    self.collisions:addSolidCollision(self.player, orc2, function() end, false)
    self.collisions:addSolidCollision(orc1, orc2, function() end, true)
    self.collisions:addSolidCollision(orc1, skeleton, function() end, true)
    self.collisions:addSolidCollision(orc2, skeleton, function() end, true)

end

function GameScene:update(dt)
    -- before the pause
    Scene.update(self, dt)

    if not self.gameComplete and (self.player == nil or self.player:isDestroyed() == true) then
        self.gameComplete = true
        self:openHud("GameFinishHud", false)
    end

    if self.isPaused or self.gameComplete then
        return
    end
    -- everything below this is frozen during pause

    for i = #self.entities, 1, -1 do
        local object = self.entities[i]
        object:update(dt, self.map)

        local hit, entity = object.combat:checkHits(self.entities, self.collisions)
        if hit then
            self.effects:spawnEffect("hit", entity.x, entity.y)
        end

        if object.destroyed then
            self:destroyEntity(object, i)
        end

        -- simple win condidition
        if object == self.player and #self.entities == 1 then
            self.gameComplete = true
            self:openHud("GameFinishHud", true)
        end
    end
    
    self.effects:update(dt)

    self.collisions:update(dt)
    self.map:update(dt)
end

function GameScene:destroyEntity(entity, index)
    table.remove(self.entities, index)
    self.collisions:removeCollisionsFor(entity)
    if entity.index == "player" then
        self.player = nil
    end
    entity:destroy()
end

function GameScene:draw()
    self.map:draw()

    self.effects:draw()

    for i = #self.entities, 1, -1 do
        self.entities[i]:draw()
    end

    -- Hud must be on top of the game
    Scene.draw(self)
end

function GameScene:keypressed(key)
    Scene.keypressed(self, key)
    if self.player and self.player.keypressed then
        self.player:keypressed(key)
    end
end

function GameScene:mousepressed(x, y, button)
    Scene.mousepressed(self, x, y, button)
    if self.player and self.player.mousepressed then
        self.player.mousepressed(self, x, y, button)
    end
end

function GameScene:togglePause()
    self.isPaused = not self.isPaused
    EventBus.emit(EVENTS.pauseToggle, self.isPause)
    if self.isPaused then
        self:openHud("PauseHud")
    else
        self:openHud("GameHud")
    end
end

return GameScene