local RESOURCES = require "resources"
local CONFIG = require "CONFIG"

local Hud = {}
Hud.__index = Hud


function Hud.new(parentScene)
    local self = setmetatable({}, Hud)

    self:init(parentScene)

    return self
end

function Hud:init(parentScene)
    self.parentScene = parentScene
    self.hudIndex = "Base Hud"

    self.curr_option = 1
    self.menu_navigation = {}
    self.backButton = Button.new(0,0,0,0,function(button) self.parentScene:prevHud() end, nil, nil)
    self.buttons = {}

    self.menuTextColor = {0.9, 0.9, 0.9, 1}
    self.menuActiveTextColor = {0.8275, 0.6863, 0.2157}

    self.marginX = 20
    self.marginY = 20
    self.gapY = 60
    self.textMaxWidthX = 140
end

function Hud:update(dt)
    local anyHovered = false
    for _, button in ipairs(self.buttons) do
        button:update(dt)
        anyHovered = anyHovered or button.hovered
    end
    if self.handCursorActive ~= anyHovered then
        love.mouse.setCursor(anyHovered and RESOURCES.cursors.HandCursor or nil)
        self.handCursorActive = anyHovered
    end
end

function Hud:getMenuHeight()
    if #self.menu_navigation == 0 then return 0 end
    return (#self.menu_navigation - 1) * self.gapY + RESOURCES.fonts.menuFont:getHeight()
end

function Hud:draw()
    for _, button in ipairs(self.buttons) do
        button:draw()
    end
end

function Hud:keypressed(key)
    
    if key == "escape" then
        if (self.hudIndex == "PauseHud" or self.hudIndex=="GameHud")
            and self.parentScene.togglePause then
            self.parentScene:togglePause()
        else
            self.backButton.click(self.backButton)
        end
        return
    end
    
    if #self.menu_navigation == 0 then return end
    if key == "up" or key == "w" then
        self.curr_option = self.curr_option - 1
    elseif key == "down" or key == "s" then
        self.curr_option = self.curr_option + 1
    elseif key == "return" then
        self.buttons[self.curr_option]:click()
        return
    end

    if self.curr_option < 1 then
        self.curr_option = #self.menu_navigation
    elseif self.curr_option > #self.menu_navigation then
        self.curr_option = 1
    end

    self.buttons[self.curr_option]:hover()
end

function Hud:mousepressed(x, y, mouseButton)
    for _, button in ipairs(self.buttons) do
        button:mousepressed(x, y, mouseButton)
    end
end

function Hud:destroy()
    love.mouse.setCursor()
    self.buttons = nil
end

function Hud:menuNavigationToButtons(x, y)
    -- if no starting point is provided, draw in the center
    local startX = x or WindowWidth / 2
    local startY = y or (WindowHeight / 2 - self:getMenuHeight() / 2)
    for i, item in ipairs(self.menu_navigation) do
        local currY = startY + (i-1) * self.gapY

        local value = type(item.val) == "function"
            and item.val()
            or item.val
        
        local text = item.label

        if value ~= nil then
            text = text .. " " .. tostring(value)
        end
        
        local width = RESOURCES.fonts.menuFont:getWidth(text)

        table.insert(self.buttons, Button.new(
            startX - width / 2, currY, width, RESOURCES.fonts.menuFont:getHeight(),
            item.event,
            function(button) self:drawMenuItem(text, startX, currY, self.curr_option == i or button.hovered) end,
            nil
        ))
    end

    return startX, startY
end

function Hud:refreshMenuItem(index)
    local item = self.menu_navigation[index]
    local button = self.buttons[index]

    if not item or not button then return end

    local value = type(item.val) == "function"
        and item.val()
        or item.val

    local text = item.label

    if value ~= nil then
        text = text .. " " .. tostring(value)
    end
        
    local width = RESOURCES.fonts.menuFont:getWidth(text)

    button.x = WindowWidth / 2 - width / 2
    button.w = width

    button.draw = function(button)
        self:drawManuItem(
            text,
            WindowWidth / 2,
            button.y,
            self.curr_option == index or button.hovered
        )
    end
end

function Hud:drawMenuItem(text, x, y, selected)
    love.graphics.push("all")
    
    local font = RESOURCES.fonts.menuFont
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
        love.graphics.setColor(self.menuTextColor)
    end

    love.graphics.print(text, textX, y)
    love.graphics.pop()
end

function Hud:drawOrnaments(textX, y, textWidth, textHeight, time, pulse)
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

return Hud
