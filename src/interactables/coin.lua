require "src.CONSTANTS"
require "src.components.AnimationComponent"
require "src.components.hitbox"
local RESOURCES = require "resources"

Coin = {}
Coin.__index = Coin

function Coin.new(x, y)
    local self = {}
    setmetatable(self, Coin)

    self.destroyed = false
    self.collected = false
    self.collectTimer = 1.5

    self.x = x
    self.y = y
    self.scale = 2

    self.coinImg = RESOURCES.sprites.coin
    self.animation = AnimationComponent.new(self.coinImg, 8, 2)

    self.animation:createAnimation("idle", 1, 8, 1)
    self.animation:createAnimation("collect", 9, 16, self.collectTimer)
    self.animation:play("idle")

    self.hitbox = Hitbox.new(8, 8, 0, -2, self.scale, GREEN)

    return self
end

function Coin:update(dt)
    self.animation:update(dt)

    if self.collected then
        self.collectTimer = self.collectTimer - dt
        if self.collectTimer <= 0 then
            self.destroyed = true
        end
    end
end

function Coin:draw()
    self.animation:draw(
        self.x, self.y,
        1,
        self.scale
    )
end

function Coin:getHitbox()
    local hitbox = self.hitbox:getHitbox(self.x, self.y)
    return hitbox
end

function Coin:collect()
    self.collected = true
    self.animation:play("collect")
end

function Coin:destroy()
    self.animation = nil
    self.coinImg = nil
    self.hitbox = nil
end