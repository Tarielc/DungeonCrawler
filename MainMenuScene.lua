require "Button"
local Resources = require "resources"

MainMenuScene = {}
MainMenuScene.__index = MainMenuScene


function MainMenuScene.new()
    local self = {}
    setmetatable(self, MainMenuScene)

    self:load()

    return self
end

function MainMenuScene:load()
    self.menuBackground = love.graphics.newImage("assets/menu/background.png")
    self.logo =  love.graphics.newImage("assets/menu/logo.png")
    self.socialIcon = love.graphics.newImage("assets/menu/socialIcon.png")

    self.main_menu = {
        -- {label="Continue", event= function() end},
        {label="New Game", event= function() NextSceneId = "GameScene" end},
        {label="Settings", event= function() NextSceneId = "SettingsScene" end},
        {label="Exit", event= function() love.event.quit() end}
    }

    self.buttons = {}

    self.menu_color = {0.9, 0.9, 0.9, 1}
    self.menu_select_color = {0.8275, 0.6863, 0.2157}

    self.marginX = 20
    self.marginY = 20
    self.gapY = 60
    self.textMaxWidthX = 140

    self.curr_option = 1

    self.logoStartX = self.marginX + WindowWidth * 0.079
    self.logoStartY = self.marginY + WindowHeight * 0.25
    self.menuStartX = self.logoStartX + self.logo:getWidth() / 2
    self.menuStartY = self.logoStartY + self.logo:getHeight() + self.gapY - 20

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


    -- draw menu options
    for i, item in ipairs(self.main_menu) do
        local currY = self.menuStartY + (i-1) * self.gapY
        local text = item.label
        if item.val ~= nil then
            text = text .. " " .. tostring(item.val)
        end
        
        table.insert(self.buttons, Button.new(
            self.menuStartX - Resources.fonts.menuFont:getWidth(text), currY, Resources.fonts.menuFont:getWidth(text) * 2, Resources.fonts.menuFont:getHeight(),
            item.event,
            function(button) self:drawMenuItem(text, self.menuStartX, currY, self.curr_option == i or button.hovered) end,
            nil
        ))
    end
end

function MainMenuScene:update(dt)
    local anyHovered = false
    for _, button in ipairs(self.buttons) do
        button:update(dt)
        anyHovered = anyHovered or button.hovered
    end
    if self.handCursorActive ~= anyHovered then
        love.mouse.setCursor(anyHovered and Resources.cursors.HandCursor or nil)
        self.handCursorActive = anyHovered
    end
end

function MainMenuScene:draw()
    -- draw images
    love.graphics.draw(self.menuBackground, 0, 0, 0, 0.9)
    love.graphics.draw(self.logo, self.logoStartX, self.logoStartY)
    love.graphics.setColor(1, 1, 1, self.socialHovered and 1 or 0.7)

    -- to keep
    for _, button in ipairs(self.buttons) do
        button:draw()
    end
end

function MainMenuScene:drawMenuItem(text, x, y, selected)
    love.graphics.push("all")
    
    local font = Resources.fonts.menuFont
    love.graphics.setFont(font)

    local textWidth = font:getWidth(text)
    local textHeight = font:getHeight()

    local textX = x - textWidth / 2

    -- selected text
    if selected then
        local time = love.timer.getTime()
        local pulse = 0.75 + math.sin(time * 2) * 0.25

        for radius = 5, 1, -1 do
            love.graphics.setColor(
                1, 0.65, 0.15, 0.025 * pulse
            )

            for angle = 0, math.pi * 2, math.pi / 4 do
                love.graphics.print(
                    text,
                    textX + math.cos(angle) * radius,
                    y + math.sin(angle) * radius
                )
            end
        end

       self:drawOrnaments(textX, y, textWidth, textHeight, time, pulse)
        
        love.graphics.setColor(1, 0.88, 0.60, 1)
    else
        love.graphics.setColor(self.menu_color)
    end

    love.graphics.print(text, textX, y)
    love.graphics.pop()
end

function MainMenuScene:drawOrnaments(textX, y, textWidth, textHeight, time, pulse)
     -- Animated ornament distance
        local offset = 25 + math.sin(time * 2) * 4
        local centerY = y + textHeight / 2

        local leftX = textX - offset
        local rightX = textX + textWidth + offset

        local size = 5

        love.graphics.setColor(0.85, 0.68, 0.35, pulse)

        for _, px in ipairs({leftX, rightX}) do
            love.graphics.polygon("fill",
                px, centerY - size,
                px + size, centerY,
                px, centerY + size,
                px - size, centerY
            )
        end

        -- Decorative horizontal lines
        love.graphics.setLineWidth(1)

        love.graphics.line(
            leftX - 50, centerY,
            leftX - 12, centerY
        )

        love.graphics.line(
            rightX + 12, centerY,
            rightX + 50, centerY
        )
end


function MainMenuScene:keypressed(key)
    if key == "up" or key == "w" then
        self.curr_option = self.curr_option - 1
    elseif key == "down" or key == "s" then
        self.curr_option = self.curr_option + 1
    elseif key == "return" then
        self.main_menu[self.curr_option].event()
    end

    if self.curr_option < 1 then
        self.curr_option = #self.main_menu
    elseif self.curr_option > #self.main_menu then
        self.curr_option = 1
    end
end

function MainMenuScene:mousepressed(x, y, mouseButton)
    for _, button in ipairs(self.buttons) do
        button:mousepressed(x, y, mouseButton)
    end
end

function MainMenuScene:destroy()
    love.mouse.setCursor()
    self.menuBackground:release()
    self.menuBackground = nil
    self.logo:release()
    self.logo = nil
    self.socialIcon:release()
    self.socialIcon = nil
end

return MainMenuScene
