local ParticleEffect = {}
ParticleEffect.__index = ParticleEffect

function ParticleEffect.new(img, col)

    local self = setmetatable({}, ParticleEffect)

    self.isActive = false
    self.effect = self:createParticleEffect(img, col)
    self.activeEffects = {}

    return self

end

function ParticleEffect:createParticleEffect(img, cols)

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

    return particleEffect

end

function ParticleEffect:makeEffect(x, y, count)
    -- one shared system: particles already emitted stay where they spawned
    self.effect:setPosition(x, y)
    self.effect:emit(count or 6)
end

function ParticleEffect:update(dt)
    self.effect:update(dt)
end

function ParticleEffect:draw()
    love.graphics.draw(self.effect)
end

return ParticleEffect