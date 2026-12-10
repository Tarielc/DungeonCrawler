local huds = require "src.huds.HUDS"
local CONFIG = require "CONFIG"

local Scene = {}
Scene.__index = Scene

function Scene.new()
    local self = setmetatable({}, Scene)

    self:init()

    return self
end

function Scene:init() 
    self.sceneIndex = "Base Scene"
    self.prevHudIndex = nil
    self.currHudIndex = nil
    self.currHud = nil
end

function Scene:update(dt)
    if self.currHud then
        self.currHud:update(dt)
    end
end

function Scene:draw()
    if self.currHud then
        self.currHud:draw()
    end

    if CONFIG.debug then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.print("Scene: " .. self.sceneIndex, CONFIG.sceneX, CONFIG.sceneY)
    end
end

function Scene:keypressed(key)
    if self.currHud then
        self.currHud:keypressed(key)
    end
end

function Scene:mousepressed(x, y, button)
    if self.currHud then
        self.currHud:mousepressed(x, y, button)
    end
end

function Scene:openHud(hudIndex)
    assert(huds[hudIndex], "[Hud Manager] Invalid HUD: "..tostring(hudIndex))
    self:closeHud()
    
    self.currHudIndex = hudIndex
    self.currHud = huds[hudIndex].createHud(self)
end

function Scene:closeHud()
    if self.currHud then
        self.currHud:destroy()
    end

    self.prevHudIndex = self.currHudIndex
    self.currHud = nil
    self.currHudIndex = nil
end

function Scene:destroy()
    self:closeHud()
end

function Scene:prevHud()
    self:openHud(self.prevHudIndex)
end

return Scene