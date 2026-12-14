local HealthComponent = {}
HealthComponent.__index = HealthComponent

function HealthComponent.new(config, parent)

    local self = setmetatable({}, HealthComponent)

    self.parent = parent

    self.dead = false

    self.maxHp = config.maxHp
    self.currHp = self.maxHp
    self.invulnerabilityTime = config.invulnerabilityTime
    self.invTimer = 0

    return self

end

function HealthComponent:update(dt)
    if self.dead then return end

    if self.invTimer > 0 then
        self.invTimer = self.invTimer - dt
    end
end

function HealthComponent:takeDamage(dmg)
    if self.invTimer > 0 or self.dead then
        return false, false
    end

    self.currHp = math.max(0, self.currHp - dmg)
    if self.currHp == 0 then
        self.dead = true
        return true, true
    end
    self.invTimer = self.invulnerabilityTime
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