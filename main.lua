require "GameScene"
require "MainMenuScene"
local Resources = require "resources"
local Scenes = require "scenes"

NextSceneId = nil
local CurrentSceneId = nil
local CurrentScene = nil

function love.load()
    Resources:loadPersistent()
    WindowWidth, WindowHeight = love.window.getMode()
    -- starting scene is a main menu
    NextSceneId = "MainMenuScene"
end

function love.update(dt)
    -- make sure provied NextSceneId is valid
    -- if not Scenes[NextSceneId] then
    --     error("Invalid NextSceneId: " .. tostring(NextSceneId))
    --     love.system.quit()
    --     return
    -- end
    assert(Scenes[NextSceneId], "[SceneManager] Invalid NextSceneId: " .. tostring(NextSceneId))

    -- change the scene, if necessary
    if NextSceneId ~= CurrentSceneId  then
        -- release resources of current scene they aren't needed anymore
        if CurrentScene ~= nil and Scenes[CurrentSceneId].unloadSceneResources then
            Scenes[CurrentSceneId].unloadSceneResources()
        end
        CurrentSceneId = NextSceneId
        Scenes[CurrentSceneId].loadSceneResources()
        CurrentScene = Scenes[CurrentSceneId].createScene()
    end
    assert(CurrentScene, "[SceneManager] Something went wrong while create CurrentScene")

    -- update current scene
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