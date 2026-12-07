require "GameRunner"
require "MainMenu"

CurrentScene = {}

function love.load()
    WindowWidth, WindowHeight = love.window.getMode()
    CurrentScene = MainMenu.new()
end

function love.update(dt)
    if CurrentScene.update then
        CurrentScene:update(dt)
    end
end

function love.draw()
    if CurrentScene.draw then
        CurrentScene:draw()
    end
end

function love.keypressed(key)
    if CurrentScene.keypressed then
        CurrentScene:keypressed(key)
    end
end