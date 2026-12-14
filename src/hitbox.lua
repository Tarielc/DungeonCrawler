local Hitbox = {}
Hitbox.__index = Hitbox

function Hitbox.new(hitbox, scale)
    local self = {}
    setmetatable(self, Hitbox)

    self.scale = scale or 1
    -- collision hitbox size and offset
    self.width = hitbox.width * self.scale
    self.height = hitbox.height * self.scale
    self.offsetX = hitbox.offsetX * self.scale
    self.offsetY = hitbox.offsetY * self.scale

    self.color = hitbox.color or RED

    return self
end

function Hitbox:update(dt)
    -- for moving hitbox
    -- self.offsetX = self.offsetX - 20 * dt
end

-- collision hitbox translated from center origin to top-left origin
function Hitbox:getHitbox(x, y, facing)
    local facing = facing or 1
    return {
        x = x + (self.offsetX * facing) - self.width / 2,
        y = y + self.offsetY - self.height / 2,
        width = self.width,
        height = self.height,
        color = self.color
    }
end

return Hitbox