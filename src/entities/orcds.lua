require "src.CONSTANTS"
require "src.components.AnimationComponent"
require "src.hitbox"
local RESOURCES = require "resources"

Orc = {}
Orc.__index = Orc

function Orc.new(x, y)
    local self = {}
    setmetatable(self, Orc)

    self.x = x
    self.y = y

    self.homeX = x
    self.homeY = y
    self.patrolRangeX = 300

    self.facing = 1

    self.speed = 100
    self.scale = 2
    self.facing = 1

    self.orcImg = RESOURCES.sprites.orc

    -- create animation controller
    self.animation = AnimationComponent.new(self.orcImg, 8, 6)
    -- create idle, animations
    self.animation:createAnimation("idle", 0, 6, 0.7)
    self.animation:createAnimation("patrol", 10, 17, 1)
    self.animation:play("idle")

    -- collision hitbox size and offset
    self.hitbox = Hitbox.new(8, 16, 0, -1, self.scale, BLUE)

    return self
end

function Orc:update(dt, map)
    self.animation:update(dt)
    self:movement(dt, map)
end

function Orc:draw()
    self.animation:draw(
        self.x, self.y,
        self.facing,
        self.scale
    )
end

-- Control player movement
function Orc:movement(dt)
    local maxDistanceLeft = self.homeX - self.patrolRangeX
    local maxDistanceRight = self.homeX + self.patrolRangeX
    local move_v = 0
    if self.facing == 1 then
        if self.x < maxDistanceRight then
            move_v = 1
        else
            self.facing = -1
            move_v = -1
        end
    elseif self.facing == -1 then
        if self.x > maxDistanceLeft then
            move_v = -1
        else
            self.facing = 1
            move_v = 1
        end
        
    end

    if move_v ~= 0 then
        self.x = self.x + self.speed * move_v * dt
        self.animation:play("patrol")
    end
end


function Orc:getHitbox()
    local hitbox = self.hitbox:getHitbox(self.x, self.y)
    return hitbox
end