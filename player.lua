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

    self.idleImg = love.graphics.newImage("assets/sprites/knight_idle_6s.png")
    self.runImg = love.graphics.newImage("assets/sprites/knight_run_6s.png")

    self.animations = {
        idle = Animation.new(self.idleImg, 16, 16, 0.7),
        run = Animation.new(self.runImg, 16, 16, 0.7),
    }
    self.currentAnim = self.animations.idle

    return self
end


function Player:update(dt)
    self.currentAnim:update(dt)
    self:movement(dt)
end

function Player:draw()
    self.currentAnim:draw(
        self.x, self.y,
        self.facing,
        self.scale
    )
end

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
        self.currentAnim = self.animations.run
        self.y = self.y + (math.sin(direction) * self.speed * dt)
        self.x = self.x + (math.cos(direction) * self.speed * dt)
    else
        self.currentAnim = self.animations.idle
    end
end
