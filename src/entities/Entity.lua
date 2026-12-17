local AnimationComponent = require "src.components.AnimationComponent"
local CombatComponent    = require "src.components.CombatComponent"
local HealthComponent    = require "src.components.HealthComponent"
local Hitbox             = require "src.hitbox"
local RESOURCES          = require "resources"
local CONFIG             = require "CONFIG"

local Entity = {}
Entity.__index = Entity

function Entity.new(scene, x, y, config, scale)

    local self = setmetatable({}, Entity)

    self:init(scene, x, y, config, scale)

    return self

end

function Entity:init(scene, x, y, config, scale)

    assert(type(config) == "table", "[Entity] Expected a config table.")

    -- utils
    self.destroyed = false

    -- general
    self.parentScene = scene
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
    -- combat
    self.combat = CombatComponent.new(self.config.combat, self)
    -- statemachine (should be registered by player and foe)
    self.statemachine = nil
    -- health
    self.health = HealthComponent.new(self.config.health, self)
    self.dead = false
end

function Entity:isAnimationFinished()
    return self.animation.finished
end
function Entity:onCooldown()
    return self.combat.isCooldown
end
function Entity:isStunned()
    return self.combat.isStunned
end
function Entity:takeDamage(dmg)
    return self.health:takeDamage(dmg)
end
function Entity:isAttacking()
    return self.combat.isSwinging or self.combat.isCooldown
end
function Entity:isDead()
    return self.health.dead
end
function Entity:swing()
    local swung = self.combat:swing()
end
function Entity:play(animKey)
    self.animation:play(animKey)
end
function Entity:isInvulnerable()
    return self.health.isInvulnerable
end
function Entity:kill()
    self.health:kill()
end
-- animations of the current entity
function Entity:createAnimations()
    assert(
        self.config.animation
        or self.config.animation.row
        or self.config.animation.col
        or self.config.animation.anims,
        "[Entity] Invalid animation config."
    )

    self.animation:initialize(self, self.sprite, self.config.animation.rows, self.config.animation.cols)

    for _, anim in ipairs(self.config.animation.anims) do
        assert(
            anim
            or anim.startFrame <= 0
            or anim.endFrame > (self.config.animation.rows * self.config.animation.cols)
            or self.config.animation.anims.animKey
            or anim.duration <= 0,
            "[Entity] animation can't be created. Invalid data for: "..tostring(anim.animationKey)
        )

        -- if safe, create animation 
        self.animation:createAnimation(anim.animKey, anim.startFrame, anim.endFrame, anim.duration, anim.loop, anim.priority)
    end
    self.animation:play("idle")
end

function Entity:getHitbox()
    return self.hitbox:getHitbox(self.x, self.y, self.facing)
end

function Entity:update(dt)
    if self.animation then
        self.animation:update(dt)
    end
    
    if self.combat then
        self.combat:update(dt)
    end
    if self.health then
        self.health:update(dt)
    end
    if self.statemachine then
        self.statemachine:update(dt)
    end
end

function Entity:movement(dt)

end

function Entity:draw()
    if self.animation then
        self.animation:draw(self.x, self.y, self.facing, self.scale)
    end
    if self.combat then
        self.combat:draw()
    end
    if CONFIG.debug == true then
        local hb = self:getHitbox()
        if hb then
            love.graphics.setColor(hb.color)
            love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
            love.graphics.setColor(WHITE)
            love.graphics.circle("fill", self.x, self.y, 2)
        end

        local previousFont = love.graphics.getFont()
        local currentFont = RESOURCES.fonts.debugFont
        love.graphics.setFont(currentFont)
            local text = "state: "..tostring(self.statemachine.currState)
            local tw = currentFont:getWidth(text)
            love.graphics.print(text, self.x - tw / 2, self.y + self.hitbox.height / 2)
            local text2 = self.health.currHp.."/"..self.health.maxHp
            local tw2 = currentFont:getWidth(text2)
            love.graphics.print(text2, self.x - tw2 / 2, self.y - self.hitbox.height)
        love.graphics.setFont(previousFont)
    end
end

-- move horizontally, snap against solid tile
function Entity:moveX(dx)
    if dx == 0 then return end
    self.x = self.x + dx

    local map = self.parentScene.map

    -- check collision with solid tiles around hitbox
    if not map then return end

    local hb = self:getHitbox()
    local mapCollides = map:rectCollides(hb)
    if mapCollides then
        local tw = map.tileWidth
        if dx > 0 then
            -- right edge hit a tile: align it to that tile's left edge
            local tileX = math.floor((hb.x + hb.width) / tw)
            hb.x = tileX * tw - hb.width
        else
            -- left edge hit a tile: align it to that tile's right edge
            local tileX = math.floor(hb.x / tw) + 1
            hb.x = tileX * tw
        end
        self.x = hb.x - self.hitbox.offsetX + self.hitbox.width / 2
    end
    return mapCollides
end

-- move vertically, snap against solid tile
function Entity:moveY(dy)
    if dy == 0 then return end
    self.y = self.y + dy
    
    local map = self.parentScene.map

    -- check collision with solid tiles around hitbox
    if not map then return end

    local hb = self:getHitbox()
    local mapCollides = map:rectCollides(hb)
    if mapCollides then
        local th = map.tileHeight
        if dy > 0 then
            -- bottom edge hit a tile: align it to that tile's top edge
            local tileY = math.floor((hb.y + hb.height) / th)
            hb.y = tileY * th - hb.height
        else
            -- top edge hit a tile: align it to that tile's bottom edge
            local tileY = math.floor(hb.y / th) + 1
            hb.y = tileY * th
        end
        self.y = hb.y - self.hitbox.offsetY + self.hitbox.height / 2
    end
    return mapCollides
end

function Entity:isDestroyed()
    return self.destroyed
end

function Entity:flagDestroyed()
    self.destroyed = true
end

function Entity:destroy()
    -- remove from entities table
    -- remove from collisions
    self.animation = nil
    self.hitbox = nil
    self.statemachine = nil
    self.combat = nil
    self.health = nil
end

return Entity
