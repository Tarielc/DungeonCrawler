local Entity = require "src.entities.Entity"
local ENTITIES = require "src.data.entities"
local EventBus = require "src.systems.EventBus"
local EVENTS = require "src.data.events"
local PlayerStateMachine = require "src.components.PlayerStateMachine"
local Player = setmetatable({}, Entity)
Player.__index = Player

function Player.new(scene, x, y, scale)
    local self = setmetatable({}, Player)

    Entity.init(self, scene, x, y, ENTITIES.player, scale)

    self.statemachine = PlayerStateMachine.new(self, ENTITIES.player.statemachine)

    self:load()

    return self
end

function Player:load()
    self.speed = ENTITIES.player.movement.speed
end

function Player:keypressed(key)
    if self.statemachine then
        self.statemachine:keypressed(key)
    end
end

-- function Player:update(dt)
--     self.statemachine:update(dt)
--     Entity.update(self, dt)
-- end

function Player:takeDamage(dmg)
    local damaged, lethal = Entity.takeDamage(self, dmg)
    if lethal then
        self.statemachine:enterDeath()
        EventBus.emit(EVENTS.PlayerDeath)
    elseif damaged then
        self.statemachine:enterHurt()
        EventBus.emit(EVENTS.PlayerHurt, self.health.currHp / self.health.maxHp)
    end
    return damaged, lethal
end

function Player:mousepressed(x,y,button)
    if self.statemachine then
        self.statemachine:mousepressed(x,y,button)
    end
end

-- Control PLAYERNO movement
function Player:movement(dt)
    local move_h = 0
    local move_v = 0
    -- Horizontal movement input
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        move_v = move_v - 1
    end
    if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        move_v = move_v + 1
    end
    -- Vertical movement input
    if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
        move_h = move_h - 1
    end
    if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
        move_h = move_h + 1
    end

    -- Normalize diagonal movement and apply movement speed
    local direction = math.atan2(move_v, move_h)

    if move_v ~= 0 or move_h ~= 0 then
        self.statemachine:enterMove()
        -- play animation
        -- set facing direction
        if move_h ~= 0 then
            self.facing = (move_h > 0) and 1 or -1
        end
        -- apply normalized movement speed, one axis at a time so the
        -- PLAYERNO slides along walls instead of sticking to them
        local dx = math.cos(direction) * self.speed * dt
        local dy = math.sin(direction) * self.speed * dt
        self:moveX(dx)
        self:moveY(dy)
        return true
    else
        return false
    end
end

return Player
