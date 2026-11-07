require "animation"
require "hitbox"

Player = {}
Player.__index = Player

function Player.new(x, y)
    local self = {}
    setmetatable(self, Player)

    self.x = x
    self.y = y

    self.speed = 200
    self.scale = 2
    self.facing = 1

    self.playerImg = love.graphics.newImage("assets/sprites/soldier.png")

    -- create animation controller
    self.animation = Animation.new(self.playerImg, 9, 7)
    -- create idle, animations
    self.animation:createAnimation("idle", 0, 6, 0.7)
    self.animation:createAnimation("run", 10, 17, 1)
    self.animation:play("idle")

    -- collision hitbox size and offset
    self.hitbox = Hitbox.new(8, 16, 0, -1, self.scale)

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
    
    -- draw hitbox rectangle when in debug mode
    if debug == true then
        local hb = self.hitbox:getHitbox(self.x, self.y)
        love.graphics.setColor(1, 0, 0, 0.5)
        love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
        
        -- reset color
        love.graphics.setColor(1, 1, 1, 1)
    end
end

-- Control player movement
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
        -- play animation
        self.animation:play("run")
        -- set facing direction
        if move_h ~= 0 then
            self.facing = (move_h > 0) and 1 or -1
        end
        -- apply normalized movement speed
        self.y = self.y + (math.sin(direction) * self.speed * dt)
        self.x = self.x + (math.cos(direction) * self.speed * dt)
    else
        -- if no movement input, play idle animation
        self.animation:play("idle")
    end
end

