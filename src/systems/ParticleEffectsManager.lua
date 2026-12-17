local ParticleEffect = {}
ParticleEffect.__index = ParticleEffect

function ParticleEffect.new()

    local self = setmetatable({}, ParticleEffect)

    self.isActive = false
    self.everySpecialEffectTable = {}
    self.activeEffects = {}

    return self

end

function ParticleEffect:createParticleEffect(effectName, img, cols)

    local frameWidth, frameHeight = img:getWidth() / cols, img:getHeight()
    local quads = {}
    for i = 0, cols - 1 do
        quads[#quads + 1] = love.graphics.newQuad(i*frameWidth, 0, frameWidth, frameHeight, img:getDimensions())
    end

    local particleEffect = love.graphics.newParticleSystem(img, 64)
    particleEffect:setQuads(quads)
    particleEffect:setOffset(frameWidth / 2, frameHeight / 2)
    particleEffect:setParticleLifetime(0.4, 0.6)
    particleEffect:setSpeed(8, 36)
    particleEffect:setSpread(math.pi * 2)
    particleEffect:setColors(1,1,1,1, 1,1,1,0)

    self.everySpecialEffectTable[effectName] = particleEffect

end

function ParticleEffect:spawnEffect(particleName, x, y)
    local effectTemplate = self.everySpecialEffectTable[particleName]
    if not effectTemplate then
        return
    end

    local effectInstance = effectTemplate:clone()

    effectInstance:setPosition(x, y)

    local rd = math.random(11)
    effectInstance:emit(rd)

    table.insert(self.activeEffects, effectInstance)
end

function ParticleEffect:update(dt)
    for i = #self.activeEffects, 1, -1 do
        local effect = self.activeEffects[i]
        effect:update(dt)
        if effect:getCount() == 0 then
            table.remove(self.activeEffects, i)
        end
    end
end

function ParticleEffect:draw()
    for i = 1, #self.activeEffects do
        love.graphics.draw(self.activeEffects[i])
    end
end

return ParticleEffect