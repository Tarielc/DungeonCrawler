require "src.ui.Button"
local RESOURCES = require "RESOURCES"

local Hud = require "src.huds.Hud"
local GameHud = setmetatable({}, {__index = Hud})
GameHud.__index = GameHud


function GameHud.new(parentScene)
    local self = setmetatable({}, GameHud)

    Hud.init(self, parentScene)
    self.hudIndex = "PauseHud"

    self:load()

    return self
end

function GameHud:load()
    self.pauseText = "PAUSED"
    local largeFont = RESOURCES.fonts.largeFont
    self.pauseStartX = WindowWidth / 2 - largeFont:getWidth(self.pauseText) / 2
    self.pauseStartY = WindowHeight * 0.125
    self.pauseTextMargin = 20

    self.menu_navigation = {
        {label="Continue", event= function() self.parentScene:togglePause() end},
        {label="Settings", event= function() self.parentScene:openHud("SettingsHud") end},
        {label="Main Menu", event= function() NextSceneId = "MainMenuScene" end},
        {label="Exit Game", event= function() love.event.quit() end}
    }
    self:menuNavigationToButtons(nil, self.pauseStartY + largeFont:getHeight() + self.pauseTextMargin)
end

function GameHud:draw()
    love.graphics.push("all")

    love.graphics.setColor(0, 0, 0, 0.7)
    love.graphics.rectangle("fill", 0, 0, WindowWidth, WindowHeight)

    love.graphics.setFont(RESOURCES.fonts.largeFont)
    
    love.graphics.setColor(0, 0, 0, 0.8)
    love.graphics.print(self.pauseText, self.pauseStartX + 3, self.pauseStartY + 3)

    love.graphics.setColor(self.menuActiveTextColor)
    love.graphics.print(self.pauseText, self.pauseStartX, self.pauseStartY)

    love.graphics.pop()
    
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
