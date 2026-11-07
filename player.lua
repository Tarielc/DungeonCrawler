Player = {}
Player.__index = Player

function Player.new(x, y)
    local self = {}
    setmetatable(self, Player)

    self.x = x
    self.y = y

    self.speed = 200

    return self
end


function Player:update(dt)

end

function Player:draw()

end
