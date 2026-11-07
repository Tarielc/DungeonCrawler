Animation = {}
Animation.__index = Animation

function Animation.new(image, frame_width, frame_height, duration)

    local self = {}
    setmetatable(self, Animation)
    self.spriteSheet = image
    self.frame_width = frame_width
    self.frame_height = frame_height
    self.quads = {}

    for y = 0, image:getHeight() - frame_height, frame_height do
        for x = 0, image:getWidth() - frame_width, frame_width do
            table.insert(self.quads, love.graphics.newQuad(x, y, frame_width, frame_height, image:getDimensions()))
        end
    end

    self.duration = duration or 1
    self.currentTime = 0

    return self
end
