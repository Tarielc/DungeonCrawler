require "src.huds.MainMenuHud"
local huds = require "src.huds.HUDS"

local Scene = require "src.scenes.Scene"
local MainMenuScene = setmetatable({}, {__index = Scene})
MainMenuScene.__index = MainMenuScene

function MainMenuScene.new()
    local self = setmetatable({}, MainMenuScene)

    Scene.init(self)
    self.sceneIndex = "MainMenuScene"
    self:openHud("MainMenuHud")
    
    self:load()

    return self
end

function MainMenuScene:load()
    self.menuBackground = love.graphics.newImage("assets/menu/background.png")

end


function MainMenuScene:draw()
    love.graphics.draw(self.menuBackground, 0, 0, 0, 0.9)
    Scene.draw(self)
end


function MainMenuScene:destroy()
    self.closeHud(self)
    self.menuBackground:release()
    self.menuBackground = nil
end

return MainMenuScene
