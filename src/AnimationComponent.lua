local RESOURCES = require "resources"
local AnimationComponent = {}
AnimationComponent.__index = AnimationComponent

function AnimationComponent.new(image, horizontal_frame_count, vertical_frame_count)
function AnimationComponent.new(image, horizontal_frame_count, vertical_frame_count)

    local self = {}
    setmetatable(self, AnimationComponent)
    setmetatable(self, AnimationComponent)
    self.spriteSheet = image
    self.frameWidth, self.frameHeight, self.animationQuadsOffsetIndex =
        RESOURCES:createAnimationQuads(
            self.spriteSheet, horizontal_frame_count, vertical_frame_count
        )

    self.frameWidth, self.frameHeight, self.animationQuadsOffsetIndex =
        RESOURCES:createAnimationQuads(
            self.spriteSheet, horizontal_frame_count, vertical_frame_count
        )

    self.animations = {}
    self.quads = {}


    self.currentTime = 0
    self.currentAnim = nil
    self.previousAnim = nil

    return self
end

function AnimationComponent:createAnimation(animationKey, startFrame, endFrame, duration)
function AnimationComponent:createAnimation(animationKey, startFrame, endFrame, duration)
    local animation = {}
    local animationQuads = {}
    for frame = startFrame, endFrame do
        table.insert(animationQuads, self.animationQuadsOffsetIndex + frame)
    for frame = startFrame, endFrame do
        table.insert(animationQuads, self.animationQuadsOffsetIndex + frame)
    end

    animation = {
        -- quads is just a number (An index), not actual sprite
        -- quads is just a number (An index), not actual sprite
        quads = animationQuads,
        duration = duration or 1,
        duration = duration or 1,
    }

    self.animations[animationKey] = animation
end

function AnimationComponent:play(animationKey)
function AnimationComponent:play(animationKey)
    self.previousAnim = self.currentAnim
    self.currentAnim = self.animations[animationKey]
    if self.previousAnim ~= self.currentAnim then
        self.currentTime = 0
    end
end

function AnimationComponent:update(dt)
function AnimationComponent:update(dt)
    if self.currentAnim == nil then
        return
    end
    self.currentTime = self.currentTime + dt
    if self.currentTime >= self.currentAnim.duration then
        self.currentTime = self.currentTime - self.currentAnim.duration
    end
end

function AnimationComponent:draw(x, y, facing, scale)
function AnimationComponent:draw(x, y, facing, scale)
    if self.currentAnim == nil then
        return
    end

    local currentAnimFrame = math.floor(self.currentTime / self.currentAnim.duration * #self.currentAnim.quads) + 1
    currentAnimFrame = math.min(currentAnimFrame, #self.currentAnim.quads)
    local globalQuadIndex = self.currentAnim.quads[currentAnimFrame]
    local globalQuadIndex = self.currentAnim.quads[currentAnimFrame]

    love.graphics.draw(
        self.spriteSheet, RESOURCES.animationQuads[globalQuadIndex],
        self.spriteSheet, RESOURCES.animationQuads[globalQuadIndex],
        x, y,
        0,
        (scale * facing), scale,
        self.frameWidth / 2, self.frameHeight / 2
        self.frameWidth / 2, self.frameHeight / 2
    )
end

return AnimationComponent