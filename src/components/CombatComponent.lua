local RESOURCES = require "resources"
local Hitbox    = require "src.components.hitbox"
local CONFIG    = require "CONFIG"

local CombatComponent = {}
CombatComponent.__index = CombatComponent

function CombatComponent.new(config, parent)

    local self = {}
    setmetatable(self, CombatComponent)

    self.parent = parent

    self.damage = config.damage * (self.parent.difficultyModifier or 1)
    self.animName = config.animationKey
    self.windupTime = config.windupTime
    self.openTime = config.openTime
    self.cooldownTime = config.cooldownTime
    self.hitbox = Hitbox.new(config.hitbox, self.parent.scale)
    self.alreadyHit = {}
    
    self.isSwinging = false
    self.doesDamage = false
    self.isCooldown = false
    self.currentTime = 0

    return self
end

function CombatComponent:swing()
    -- can't swing when in swing or cooldown
    if self.isSwinging or self.isCooldown then return end

    self.isSwinging = true
    self.currentTime = 0
    self.alreadyHit = {}
end

function CombatComponent:checkHits(entities, cm)
    if not self.doesDamage or self.parent:isDead() then return end

    local hb = self:getHitbox()
    for _, e in ipairs(entities) do
        -- friendly fire off, enemies can't damage each other
        local hasPlayer = self.parent.index == "player" or e.index == "player" or false

        if e ~= self.parent and not self.alreadyHit[e] and e.takeDamage
            and cm:CheckCollision(hb, e:getHitbox()) and hasPlayer then
                self.alreadyHit[e] = true
                local hit = e:takeDamage(self.damage)
                return hit, e
        end
    end

    return false, nil
end

function CombatComponent:update(dt)
    -- if not swinging, there's nothing to update
    if not self.isSwinging then return end

    self.currentTime = self.currentTime + dt

    local activeEnd = self.windupTime + self.openTime
    local cooldownEnd = activeEnd + self.cooldownTime

    self.doesDamage = self.currentTime >= self.windupTime
                    and self.currentTime < activeEnd

    self.isCooldown = self.currentTime >= activeEnd
    
    if self.currentTime >= cooldownEnd then
        self.currentTime = 0
        self.isSwinging = false
        self.isCooldown = false
        self.doesDamage = false
    end

    self.hitbox:update(dt)
end

function CombatComponent:getHitbox()

    local hb = self.hitbox:getHitbox(self.parent.x, self.parent.y, self.parent.facing)
    return hb

end

function CombatComponent:draw()
    if CONFIG.debug and self.doesDamage then
        local hb = self:getHitbox()
        love.graphics.setColor(hb.color)
        love.graphics.rectangle("fill", hb.x, hb.y, hb.width, hb.height)
        love.graphics.setColor(WHITE)
    end
end

return CombatComponent