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

    self.playerImg = love.graphics.newImage("assets/sprites/knight_spritesheet.png")

    -- create animation controller
    self.animation = Animation.new(self.playerImg, 6, 2)
    self.animation:createAnimation("idle", 0, 6, 0.7)
    self.animation:createAnimation("run", 7, 12, 1)
    self.animation:play("idle")

    return self
end

function Player:update(dt)
    self.animation:update(dt)
    self:movement(dt)
end

function Player:draw()
    self.animation:draw(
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
        self.animation:play("run")
        --print("dir: ", math.deg(direction))    
        self.y = self.y + (math.sin(direction) * self.speed * dt)
        self.x = self.x + (math.cos(direction) * self.speed * dt)
    else
        self.animation:play("idle")
    end
end
