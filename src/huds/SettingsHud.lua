require "src.ui.Button"
local CONFIG = require "CONFIG"

local Hud = require "src.huds.Hud"
local SettingsHud = setmetatable({}, {__index = Hud})
SettingsHud.__index = SettingsHud


function SettingsHud.new(parentScene)
    local self = setmetatable({}, SettingsHud)

    Hud.init(self, parentScene)
    self.hudIndex = "SettingsHud"

    self:load()

    return self
end

function SettingsHud:load()
    --- NAVIGATION ITEMS OF THE PAGE
    self.menu_navigation = {
        {label="Debug", event=function() self:toggleDebug() end, val=function() return CONFIG.debug and "(ON)" or "(OFF)" end},
        {label="Sound", event = nil,},
        {label="Music", event = nil},
        {label="Back", event = function() self.parentScene:prevHud() end}
    }
    self:menuNavigationToButtons()
end

function SettingsHud:draw()
    love.graphics.setColor(0, 0, 0, 0.78)
    love.graphics.rectangle("fill", 0, 0, WindowWidth, WindowHeight)
    love.graphics.setColor(1, 1, 1, 1)
    Hud.draw(self)
end

function SettingsHud:toggleDebug()
    CONFIG.debug = not CONFIG.debug
    self.buttons = {}
    self:menuNavigationToButtons()
end

return SettingsHud
