require "src.ui.Button"
local RESOURCES = require "resources"
local CONFIG = require "CONFIG"

local Hud = require "src.huds.Hud"
local GameFinishHud = setmetatable({}, {__index = Hud})
GameFinishHud.__index = GameFinishHud


function GameFinishHud.new(parentScene, hasWon)
    local self = setmetatable({}, GameFinishHud)

    Hud.init(self, parentScene)
    self.hudIndex = "GameFinishHud"
    self.hasWon = hasWon

    self:load()

    return self
end

function GameFinishHud:load()
    self.pauseText = self.hasWon and "Level Complete!" or "Game Lost."
    local largeFont = RESOURCES.fonts.largeFont
    self.pauseStartX = WindowWidth / 2 - largeFont:getWidth(self.pauseText) / 2
    self.pauseStartY = WindowHeight * 0.125
    self.pauseTextMargin = 20

    local navBtn
    if self.hasWon then
        navBtn = {label="next level", event= function() SceneManager:switchTo("GameScene", true, self.parentScene.difficultyModifier + CONFIG.scaleFactor) end}
    else
        navBtn = {label="restart", event= function() SceneManager:switchTo("GameScene", true, nil) end}
    end

    self.menu_navigation = {
        navBtn,
        {label="Main Menu", event= function() SceneManager:switchTo("MainMenuScene") end},
        {label="Exit Game", event= function() love.event.quit() end}
    }
    self:menuNavigationToButtons(nil, self.pauseStartY + largeFont:getHeight() + self.pauseTextMargin)
end

function GameFinishHud:updatE(dt)
    Hud.update(self, dt)

    self.time = self.time + dt
end

function GameFinishHud:draw()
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

return GameFinishHud
