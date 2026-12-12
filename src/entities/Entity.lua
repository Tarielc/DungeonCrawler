local RESOURCES = require "resources"
local AnimationComponent = require "src.components.AnimationComponent"
local Entity = {}
Entity.__index = Entity

function Entity.new(spriteSheet, x, y)

    local self = setmetatable({}, Entity)

    self:init(spriteSheet, x, y)

    return self

end

function Entity:init(spriteSheet, x, y)

    self.index = "BaseEntity"
    self.sprite = spriteSheet
    self.x = x
    self.y = y
    self.facing = 1
    self.scale = 2
    self.animation = AnimationComponent.new(self, self.sprite)
end

function Entity:initializeAnimation()
    -- must be overriden for every entity that needs animations
end
function Entity:update(dt)
    if self.animation then
        self.animation:update(dt)
    end
end

function Entity:draw()
    if self.animation then
        self.animation:draw(self.x, self.y, self.facing, self.scale)
    end
end

return Entity