require "animation"

Player = {}
Player.__index = Player

function Player.new(x, y)
    local self = {}
    setmetatable(self, Player)

    self.x = x
    self.y = y

    self.speed = 200

    self.scale = 4
    self.facing = 1

    self.sprite = love.graphics.newImage("assets/sprites/knight_idle_6s.png")

    self.idleAnim = Animation.new(self.sprite, 16, 16, 0.7)

    return self
end


function Player:update(dt)
    self.idleAnim:update(dt)
end

function Player:draw()
    self.idleAnim:draw(
        self.x, self.y,
        self.facing,
        self.scale
    )
end
