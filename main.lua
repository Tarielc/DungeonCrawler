local RESOURCES = require "RESOURCES"
local Scenes = require "src.scenes.SCENES"

NextSceneId = nil
local CurrentSceneId = nil
local CurrentScene = nil

local function applySceneChange()
    assert(Scenes[NextSceneId], "[SceneManager] Invalid NextSceneId: " .. tostring(NextSceneId))

    -- change the scene, if necessary
    if NextSceneId ~= CurrentSceneId  then
        -- release resources of current scene they aren't needed anymore
        if CurrentScene then
            -- resources only used in the current scene
            if CurrentScene.destroy then
                CurrentScene:destroy()
            end
            -- shared resources across different classes
            if Scenes[CurrentSceneId].unloadSceneResources then
                Scenes[CurrentSceneId].unloadSceneResources()
            end
        end

        -- load needed resources for the scene
        CurrentSceneId = NextSceneId
        if Scenes[CurrentSceneId].loadSceneResources then
            Scenes[CurrentSceneId].loadSceneResources()
        end
        
        -- create a scene
        CurrentScene = Scenes[CurrentSceneId].createScene()
        assert(CurrentScene, "[SceneManager] Something went wrong while create CurrentScene")
    end

end

function love.load()
    RESOURCES:loadPersistent()
    WindowWidth, WindowHeight = love.window.getMode()
    NextSceneId = "MainMenuScene"
    applySceneChange()
end

function love.update(dt)
    applySceneChange()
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

function love.mousepressed(x, y, button)
    if CurrentScene.mousepressed then
        CurrentScene:mousepressed(x, y, button)
    end
end