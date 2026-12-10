require "Button"
local Resources = require "resources"

local Hud = require "hud"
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
        -- {label="Continue", event= function() end},
        {label="Display Size", event= function()  end},
        {label="Sound", event= function()  end},
        {label="Music", event= function()  end},
        {label="Back", event= function() self.parentScene:prevHud() end}
    }
    self:menuNavigationToButtons()
end

function SettingsHud:draw()
    love.graphics.setColor(0, 0, 0, 0.78)
    love.graphics.rectangle("fill", 0, 0, WindowWidth, WindowHeight)
    love.graphics.setColor(1, 1, 1, 1)
    Hud.draw(self)
end

function SettingsHud:keypressed(key)
    if key == "escape" then
        self.parentScene:prevHud()
    else
        Hud.keypressed(self, key)
    end
end

return SettingsHud
