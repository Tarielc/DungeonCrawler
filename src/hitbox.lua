Hitbox = {}
Hitbox.__index = Hitbox

function Hitbox.new(width, height, offsetX, offsetY, scale, color)
    local self = {}
    setmetatable(self, Hitbox)

    self.scale = scale or 1

    -- collision hitbox size and offset
    self.width = width * self.scale
    self.height = height * self.scale
    self.offsetX = offsetX * self.scale
    self.offsetY = offsetY * self.scale

    self.color = color or RED

    return self
end

-- collision hitbox translated from center origin to top-left origin
function Hitbox:getHitbox(x, y)
    return {
        x = x + self.offsetX - self.width / 2,
        y = y + self.offsetY - self.height / 2,
        width = self.width,
        height = self.height,
        color = self.color
    }
end