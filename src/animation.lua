Animation = {}
Animation.__index = Animation

function Animation.new(image, horizontal_frame_count, vertical_frame_count)

    local self = {}
    setmetatable(self, Animation)
    self.spriteSheet = image
    self.frame_width = image:getWidth() / horizontal_frame_count
    self.frame_height = image:getHeight() / vertical_frame_count
    self.animations = {}
    self.quads = {}

    for y = 0, image:getHeight() - self.frame_height, self.frame_height do
        for x = 0, image:getWidth() - self.frame_width, self.frame_width do
            table.insert(self.quads, love.graphics.newQuad(x, y, self.frame_width, self.frame_height, image:getDimensions()))
        end
    end
    
    self.currentTime = 0
    self.currentAnim = nil
    self.previousAnim = nil

    return self
end

function Animation:createAnimation(animationKey, startFrame, endFrame, duration)
    local animation = {}
    local animationQuads = {}
    for i = 0, endFrame - startFrame do
        animationQuads[i] = startFrame + i
    end

    animation = {
        quads = animationQuads,
        duration = duration or 1
    }

    self.animations[animationKey] = animation
end

function Animation:play(animationKey)
    self.previousAnim = self.currentAnim
    self.currentAnim = self.animations[animationKey]
    if self.previousAnim ~= self.currentAnim then
        self.currentTime = 0
    end
end

function Animation:update(dt)
    if self.currentAnim == nil then
        return
    end
    self.currentTime = self.currentTime + dt
    if self.currentTime >= self.currentAnim.duration then
        self.currentTime = self.currentTime - self.currentAnim.duration
    end
end

function Animation:draw(x, y, facing, scale)
    if self.currentAnim == nil then
        return
    end

    local currentAnimFrame = math.floor(self.currentTime / self.currentAnim.duration * #self.currentAnim.quads) + 1
    currentAnimFrame = math.min(currentAnimFrame, #self.currentAnim.quads)
    local globalQuadsFrame = self.currentAnim.quads[currentAnimFrame]

    love.graphics.draw(
        self.spriteSheet, self.quads[globalQuadsFrame],
        x, y,
        0,
        (scale * facing), scale,
        self.frame_width / 2, self.frame_height / 2
    )
end

