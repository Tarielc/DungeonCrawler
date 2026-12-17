local HealthComponent = {}
HealthComponent.__index = HealthComponent

function HealthComponent.new(config, parent)

    local self = setmetatable({}, HealthComponent)

    self.parent = parent

    self.dead = false

    self.isInvulnerable = false
    self.maxHp = config.maxHp * (self.parent.difficultyModifier or 1)
    self.currHp = self.maxHp
    self.invulnerabilityTime = config.invulnerabilityTime
    self.stunTime = config.stunTime
    self.currTime = 0

    return self

end

function HealthComponent:update(dt)
    if self.dead then return end

    self.currTime = self.currTime + dt

    if self.currTime > self.invulnerabilityTime then
        self.isInvulnerable = false
    end
    if self.currTime > self.stunTime then
        self.isStunned = false
    end
end

function HealthComponent:takeDamage(dmg)
    if self.isInvulnerable or self.dead then
        return false, false
    end

    self.currHp = math.max(0, self.currHp - dmg)
    if self.currHp == 0 then
        self.dead = true
        return true, true
    end
    self.isInvulnerable = true
    self.isStunned = true
    self.currTime = 0
    return true, false
end

function HealthComponent:kill()
    self.currHp = 0
    self.dead = true
end

function HealthComponent:heal(hp)
    if self.dead then return false end
    self.currHp = math.min(self.currHp + hp, self.maxHp)
    return true
end


return HealthComponent