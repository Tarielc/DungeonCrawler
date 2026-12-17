require "src.ui.Button"
local EventBus = require "src.systems.EventBus"
local CONFIG = require "CONFIG"
local EVENTS = require "src.data.events"

local Hud = require "src.huds.Hud"
local GameHud = setmetatable({}, {__index = Hud})
GameHud.__index = GameHud


function GameHud.new(parentScene)
    local self = setmetatable({}, GameHud)

    Hud.init(self, parentScene)
    self.hudIndex = "GameHud"

    self:load()

    self.ratio = 1
    self.level = ((self.parentScene.difficultyModifier - 1) / CONFIG.scaleFactor) + 1

    self.eventHandles = {
        EventBus.on(EVENTS.PlayerHurt, function(hpRatio)
            self.ratio = math.max(0, math.min(hpRatio, 1))
        end),
        EventBus.on(EVENTS.PlayerDeath, function(hpRatio)
            self.ratio = 0
        end),
    }

    return self
end

function GameHud:load()
    
end

function GameHud:draw()
    -- healthbar
    love.graphics.print("GAME RUNNING...", 550, 300)
    love.graphics.rectangle("line", 20, 20, 300, 30)
    love.graphics.setColor(GREEN)
    love.graphics.rectangle("fill", 20, 20, 300*self.ratio, 30)
    love.graphics.setColor(WHITE)

    -- level
    love.graphics.print("Level: "..self.level, WindowWidth - 80, 20)
    Hud.draw(self)
end

function GameHud:keypressed(key)
    if key == "escape" then
        self.parentScene:togglePause()
    else
        Hud.keypressed(self, key)
    end
end

function GameHud:destroy()
    for _, handle in ipairs(self.eventHandles) do
        handle()
    end
    self.eventHandles = {}
    Hud.destroy(self)
end

return GameHud
