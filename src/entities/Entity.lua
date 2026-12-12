local Hitbox = require "src.hitbox"
local AnimationComponent = require "src.components.AnimationComponent"
local CONFIG             = require "CONFIG"
local RESOURCES          = require "resources"
local Entity = {}
Entity.__index = Entity

function Entity.new(x, y, config, scale)

    local self = setmetatable({}, Entity)

    self:init(x, y, config, scale)

    return self

end

function Entity:init(x, y, config, scale)

    -- general
    self.index = config.index
    self.x = x
    self.y = y
    self.config = config
    self.sprite = RESOURCES.sprites[self.index]
    -- animation
    self.facing = 1
    self.scale = scale or 1
    self.animation = AnimationComponent.new(self, self.sprite)
    -- hitbox
    self.hitbox = Hitbox.new(config.hitbox, self.scale)
end

function Entity:initializeAnimation()
    -- must be overriden for every entity that needs animations
end

function Entity:getHitbox()
    return self.hitbox:getHitbox(self.x, self.y)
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
    if CONFIG.debug == true then
        local hb = self:getHitbox()
        if hb then
            love.graphics.setColor(hb.color)
            love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
            love.graphics.setColor(WHITE)
        end
    end
end

return Entity