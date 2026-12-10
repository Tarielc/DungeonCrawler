require "Button"
local Resources = require "resources"

local Hud = require "hud"
local GameHud = setmetatable({}, {__index = Hud})
GameHud.__index = GameHud


function GameHud.new(parentScene)
    local self = setmetatable({}, GameHud)

    Hud.init(self, parentScene)
    self.hudIndex = "GameHud"

    self:load()

    return self
end

function GameHud:load()
    
end

function GameHud:draw()
    love.graphics.print("GAME RUNNING...", 550, 300)
    Hud.draw(self)
end

function GameHud:keypressed(key)
    if key == "escape" then
        self.parentScene:togglePause()
    else
        Hud.keypressed(self, key)
    end
end

return GameHud
