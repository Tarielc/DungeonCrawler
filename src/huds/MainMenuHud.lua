require "src.ui.Button"

local Hud = require "src.huds.Hud"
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
        {label="New Game", event= function() SceneManager:switchTo("GameScene") end},
        {label="Settings",
            event = function()
                self.parentScene:openHud("SettingsHud")
            end
        },
        {label="Exit", event= function() love.event.quit() end}
    }
    self:menuNavigationToButtons(self.menuStartX, self.menuStartY)

    -- SOCIAL ICON
    self.githubIcon = love.graphics.newImage("assets/menu/github.png")
    self.githubUrl = "https://github.com/Tarielc/DungeonCrawler"
    self.artstationIcon = love.graphics.newImage("assets/menu/artstation.png")
    self.artstationUrl = "https://www.artstation.com/anto-finnstark"
    local socialX = WindowWidth - self.marginX - self.githubIcon:getWidth() -- they are both 32, so ignore for now
    local socialY = self.marginY
    local socialGapY = 40

    table.insert(self.buttons, Button.new(
        socialX, socialY, self.githubIcon:getWidth(), self.githubIcon:getHeight(),
        function(button) love.system.openURL(self.githubUrl) end,
        function(button)
            local box = button.clickBox
            love.graphics.draw(self.githubIcon, box.x, box.y)
            love.graphics.setColor(1, 1, 1, 1)
        end,
        function(button)
            love.graphics.setColor(1, 1, 1, button.hovered and 1 or 0.7)
        end
    ))
    table.insert(self.buttons, Button.new(
        socialX, socialY + socialGapY, self.artstationIcon:getWidth(), self.artstationIcon:getHeight(),
        function(button) love.system.openURL(self.artstationUrl) end,
        function(button)
            local box = button.clickBox
            love.graphics.draw(self.artstationIcon, box.x, box.y)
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
end

function MainMenuHud:destroy()
    Hud.destroy(self)
    self.logo:release()
    self.logo = nil
    self.githubIcon:release()
    self.githubIcon = nil
    self.artstationIcon:release()
    self.artstationIcon = nil
end

return MainMenuHud
