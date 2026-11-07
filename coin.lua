require "CONSTANTS"
require "animation"
require "hitbox"

Coin = {}
Coin.__index = Coin

function Coin.new(x, y)
    local self = {}
    setmetatable(self, Coin)

    self.x = x
    self.y = y
    self.scale = 2

    self.coinImg = love.graphics.newImage("assets/sprites/coin.png")
    self.animation = Animation.new(self.coinImg, 8, 2)

    self.animation:createAnimation("idle", 1, 8, 1)
    self.animation:createAnimation("collect", 9, 16, 1.5)
    self.animation:play("idle")

    self.hitbox = Hitbox.new(8, 8, 0, -2, self.scale)

    return self
end

function Coin:update(dt)
    self.animation:update(dt)
end

function Coin:draw()
    self.animation:draw(
        self.x, self.y,
        1,
        self.scale
    )

    drawHitbox(self:getHitbox(), GREEN)
end

function Coin:getHitbox()
    local hitbox = self.hitbox:getHitbox(self.x, self.y)
    return hitbox
end