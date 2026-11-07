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
    local anim = self.idleAnim
    anim.currentTime = anim.currentTime + dt
    if anim.currentTime >= anim.duration then
        anim.currentTime = anim.currentTime - anim.duration
    end
end

function Player:draw()
    local anim = self.idleAnim
    local frame = math.floor(anim.currentTime / anim.duration * #anim.quads) + 1
    frame = math.min(frame, #anim.quads)

    love.graphics.draw(
        anim.spriteSheet, anim.quads[frame],
        self.x, self.y,
        0,
        (self.scale * self.facing), self.scale,
        anim.frame_width / 2, anim.frame_height / 2
    )
end
