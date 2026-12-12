local Entity = require "src.entities.Entity"
local ENTITIES = require "src.data.entities"
local Player = setmetatable({}, Entity)
Player.__index = Player

function Player.new(x, y, scale)
    local self = setmetatable({}, Player)

    Entity.init(self, x, y, ENTITIES.player, scale)

    self:load()

    return self
end

function Player:load()
    self.something = "no"
end

return Player