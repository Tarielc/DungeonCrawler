local Hitbox = require "src.components.hitbox"
local AnimationComponent = require "src.components.AnimationComponent"
local CONFIG             = require "CONFIG"
local RESOURCES          = require "resources"

local Interactable = {}
Interactable.__index = Interactable

function Interactable.new(x, y, config, scale)

    local self = setmetatable({}, Interactable)

    self:init(x, y, config, scale)

    return self

end

function Interactable:init(x, y, config, scale)

    assert(config, "[Interactable] Invalid config.")

    -- general
    self.index = config.index
    self.x = x
    self.y = y
    self.config = config
    self.sprite = RESOURCES.sprites[self.index]
    -- animation
    self.facing = 1
    self.scale = scale or 1
    self.animation = AnimationComponent.new()
    self:createAnimations()
    -- hitbox
    self.hitbox = Hitbox.new(config.hitbox, self.scale)
end

-- animations of the current Interactable
function Interactable:createAnimations()
    assert(
        self.config.animation
        or self.config.animation.row
        or self.config.animation.col
        or self.config.animation.anims,
        "[Interactable] Invalid animation config."
    )

    self.animation:initialize(self, self.sprite, self.config.animation.rows, self.config.animation.cols)

    for _, anim in ipairs(self.config.animation.anims) do
        assert(
            anim
            or anim.startFrame <= 0
            or anim.endFrame > (self.config.animation.rows * self.config.animation.cols)
            or self.config.animation.anims.animKey
            or anim.duration <= 0,
            "[Interactable] animation can't be created. Invalid data for: "..tostring(anim.animationKey)
        )

        -- if safe, create animation 
        self.animation:createAnimation(anim.animKey, anim.startFrame, anim.endFrame, anim.duration)
    end
    self.animation:play("idle")
end

function Interactable:getHitbox()
    return self.hitbox:getHitbox(self.x, self.y)
end

function Interactable:update(dt)
    if self.animation then
        self.animation:update(dt)
    end
end

function Interactable:draw()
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

return Interactable