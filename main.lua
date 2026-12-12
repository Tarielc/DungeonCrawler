require "src.CONSTANTS"

local RESOURCES = require "resources"
SceneManager = require "src.scenes.SceneManager"

WindowWidth, WindowHeight = love.window.getMode()

function love.load()
    RESOURCES:loadPersistent()
    SceneManager:load()
end

function love.update(dt)
    SceneManager:update(dt)
end

function love.draw()
    SceneManager:draw()
end

function love.keypressed(key)
    SceneManager:keypressed(key)
end

function love.mousepressed(x, y, button)
    SceneManager:mousepressed(x, y, button)
end

function love.destroy()
    SceneManager:destroy()
end