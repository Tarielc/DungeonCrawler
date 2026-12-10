local CONFIG = require "CONFIG"
local EVENTS   = require "src.systems.EVENTS"
local EventBus = require "src.systems.EventBus"
Button = {}
Button.__index = Button

function Button.new(x, y, width, height, onClick, drawContent, onHover)

    local self = {}
    setmetatable(self, Button)

    self.clickBox = {
        x = x,
        y = y,
        width = width,
        height = height,
    }
    self.onClick = onClick
    self.drawContent = drawContent
    self.onHover = onHover

    self.hovered = false

    return self

end

function Button:update()
    self.hovered = self:isMouseOverClickBox(love.mouse.getPosition())
end

function Button:draw()
    if(CONFIG.debug) then
        love.graphics.setColor(1, 1, 1, self.hovered and 1 or 0.7)
        love.graphics.rectangle("fill", self.clickBox.x, self.clickBox.y, self.clickBox.width, self.clickBox.height)
        love.graphics.setColor(1, 1, 1, 1)
    end

    if self.onHover then
        self.onHover(self)
    end

    if self.drawContent then
        self.drawContent(self)
    end
end

function Button:isMouseOverClickBox(mouseX, mouseY)
    return mouseX >= self.clickBox.x and mouseX < self.clickBox.x  + self.clickBox.width
        and mouseY >= self.clickBox.y and mouseY < self.clickBox.y + self.clickBox.height
end

function Button:mousepressed(mouseX, mouseY, mouseButton)
    if mouseButton == 1 and self:isMouseOverClickBox(mouseX, mouseY) then
        self:click()
    end
end

function Button:hover()
    self.hovered = true
end
function Button:click(button)
    local clickable = false
    if self.onClick then
        clickable = true
        self.onClick(button or self)
    end

    EventBus.emit(EVENTS.buttonClick, clickable)
end
