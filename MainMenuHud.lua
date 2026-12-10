require "Button"
local Resources = require "resources"

local Hud = require "hud"
local MainMenuHud = setmetatable({}, {__index = Hud})
MainMenuHud.__index = MainMenuHud

function MainMenuHud.new(parentScene)
    local self = setmetatable({}, MainMenuHud)

    Hud.init(self, parentScene)
    self.hudIndex = "MainMenuHud"

    self:load()

    return self
end

function MainMenuHud:load()
    --- LOGO OF THE GAME
    self.logo =  love.graphics.newImage("assets/menu/logo.png")
    self.logoStartX = self.marginX + WindowWidth * 0.079
    self.logoStartY = self.marginY + WindowHeight * 0.25

    --- NAVIGATION ITEMS OF THE PAGE
    self.menuStartX = self.logoStartX + self.logo:getWidth() / 2
    self.menuStartY = self.logoStartY + self.logo:getHeight() + self.gapY - 20
    self.menu_navigation = {
        -- {label="Continue", event= function() end},
        {label="New Game", event= function() NextSceneId = "GameScene" end},
        {label="Settings",
            event= function()
                self.parentScene:openHud("SettingsHud")
                self.curr_option = 1
                end},
        {label="Exit", event= function() love.event.quit() end}
    }
    self:menuNavigationToButtons(self.menuStartX, self.menuStartY)

    -- SOCIAL ICON
    self.socialIcon = love.graphics.newImage("assets/menu/socialIcon.png")
    local socialX = WindowWidth - self.marginX - self.socialIcon:getWidth()
    local socialY = self.marginY
    self.socialUrl = "https://github.com/Tarielc/DungeonCrawler"

    table.insert(self.buttons, Button.new(
        socialX, socialY, self.socialIcon:getWidth(), self.socialIcon:getHeight(),
        function(button) love.system.openURL(self.socialUrl) end,
        function(button)
            local box = button.clickBox
            love.graphics.draw(self.socialIcon, box.x, box.y)
            love.graphics.setColor(1, 1, 1, 1)
        end,
        function(button)
            love.graphics.setColor(1, 1, 1, button.hovered and 1 or 0.7)
        end
    ))
end


function MainMenuHud:draw()
    Hud.draw(self)
    -- draw images
    love.graphics.draw(self.logo, self.logoStartX, self.logoStartY)
    love.graphics.setColor(1, 1, 1, self.socialHovered and 1 or 0.7)
end

function MainMenuHud:destroy()
    self.logo:release()
    self.logo = nil
    self.socialIcon:release()
    self.socialIcon = nil
end

return MainMenuHud
