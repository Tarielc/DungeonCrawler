local Entity = require "src.entities.Entity"
local ENTITIES = require "src.data.entities"
local Player = setmetatable({}, Entity)
Player.__index = Player

function Player.new(x, y, scale)
    local self = setmetatable({}, Player)

    Entity.init(self, x, y, ENTITIES.player, scale)

    self:load()

    return self
end

function Player:load()
    self:initializeAnimation()
end

function Player:initializeAnimation()
    local col = 9
    local row = 7

    self.animation:initialize(self, self.sprite, row, col)
    self.animation:createAnimation("idle", 1, 6, 0.7)
    self.animation:createAnimation("run", 10, 17, 1)
    self.animation:createAnimation("simpleAattack", 19, 24, 0.7)
    self.animation:createAnimation("heavyAttack", 28, 33, 0.7)
    self.animation:createAnimation("shoot", 37, 46, 0.9)
    self.animation:createAnimation("hurt", 46, 49, 0.6)
    self.animation:createAnimation("death", 55, 59, 1.3)
    self.animation:play("run")

end

return Player