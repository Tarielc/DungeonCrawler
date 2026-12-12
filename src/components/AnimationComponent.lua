local RESOURCES = require "resources"

local AnimationComponent = {}
AnimationComponent.__index = AnimationComponent

function AnimationComponent.new()

    local self = {}
    setmetatable(self, AnimationComponent)

    self.parent = nil
    self.spriteSheet = nil
    self.rows = nil
    self.cols = nil
    self.frameWidth = nil
    self.frameHeight = nil
    self.animationQuadsIndex = nil

    self.animations = {}
    self.quads = {}

    self.currentTime = 0
    self.finished = false
    self.currentAnim = nil
    self.previousAnim = nil

    return self
end

function AnimationComponent:initialize(parent, spriteSheet, rows, columns)
    self.rows = rows
    self.cols = columns
    self.parent = parent
    self.spriteSheet = spriteSheet
    self.frameWidth, self.frameHeight, self.animationQuads =
    RESOURCES:createAnimationQuads(
        self.parent.index, self.spriteSheet, rows, columns
    )
end

function AnimationComponent:createAnimation(animationKey, startFrame, endFrame, duration, loop, priority)
    local animation = {}
    local currentAnimationQuads = {}
    for frame = startFrame, endFrame do
        table.insert(currentAnimationQuads, frame)
    end

    animation = {
        -- quads is just a number (An index), not actual sprite
        quads = currentAnimationQuads,
        duration = duration or 1,
        loop = loop,
        priority = priority or 1,
    }

    self.animations[animationKey] = animation
end

function AnimationComponent:play(animationKey)
    local newAnim = self.animations[animationKey]
    assert(newAnim, "[AnimationComponent] invalid animation key.")

    if self.currentAnim ~= nil
        and not self.finished
        and newAnim.priority < self.currentAnim.priority then
        return
    end

    self.previousAnim = self.currentAnim
    self.currentAnim = newAnim
    if self.previousAnim ~= self.currentAnim then
        self.currentTime = 0
        self.finished = false
    end
end

function AnimationComponent:update(dt)
    if self.currentAnim == nil then
        return
    end
    self.currentTime = self.currentTime + dt
    if self.currentTime >= self.currentAnim.duration then
        if self.currentAnim.loop then
            self.currentTime = self.currentTime - self.currentAnim.duration
        else
            self.currentTime = self.currentAnim.duration
            self.finished = true
        end
    end
end

function AnimationComponent:draw(x, y, facing, scale)
    if self.currentAnim == nil then
        return
    end

    -- currentAnimFrameIndex is the   -key-   of the table, it represents frame number for  -current animation-
    -- currentAnimFrameValue is the  -value-  of the table, it represents frame number for  -whole spritesheet-
    -- currentAnimFrameValue can be also called globalAnimFrameIndex

    local currentAnimFrameIndex = math.floor(self.currentTime / self.currentAnim.duration * #self.currentAnim.quads) + 1
    currentAnimFrameIndex = math.min(currentAnimFrameIndex, #self.currentAnim.quads)

    local currentAnimFrameValue = self.currentAnim.quads[currentAnimFrameIndex]

    love.graphics.draw(
        self.spriteSheet, self.animationQuads[currentAnimFrameValue],
        x, y,
        0,
        (scale * facing), scale,
        self.frameWidth / 2, self.frameHeight / 2
    )
end

return AnimationComponent