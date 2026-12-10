local RESOURCES = require "RESOURCES"
local Scenes = require "src.scenes.SCENES"

local SceneManager = {}
SceneManager.__index = SceneManager

function SceneManager.new()
    local self = setmetatable({}, SceneManager)
    return self
end

function SceneManager:load()
    self.prevSceneId = nil
    self.currentScene = nil
    self.currentSceneId = nil
    self.nextSceneId = nil

    self:switchTo("MainMenuScene")
end

function SceneManager:loadMusics(musics)
    for _, music in ipairs(musics) do
        table.insert(self.musics, music)
    end
end

function SceneManager:update(dt)
    if self.currentScene and self.currentScene.update then
        self.currentScene:update(dt)
    end
end

function SceneManager:draw()
    if self.currentScene and self.currentScene.draw then
        self.currentScene:draw()
    end
end

function SceneManager:keypressed(key)
    if self.currentScene and self.currentScene.keypressed then
        self.currentScene:keypressed(key)
    end
end

function SceneManager:mousepressed(x, y, button)
    if self.currentScene and self.currentScene.mousepressed then
        self.currentScene:mousepressed(x, y, button)
    end
end

function SceneManager:switchTo(newSceneId)
    assert(Scenes[newSceneId], "[SceneManager] Invalid NextSceneId: " .. tostring(NextSceneId))
    self.nextSceneId = newSceneId
    self:applySceneChange()
end

function SceneManager:applySceneChange()
    assert(Scenes[self.nextSceneId], "[SceneManager] Invalid NextSceneId: " .. tostring(NextSceneId))

    -- change the scene, if necessary
    if self.nextSceneId ~= self.currentSceneId  then
        self.prevSceneId = self.currentSceneId
        -- release resources of current scene they aren't needed anymore
        if self.currentScene then
            -- resources only used in the current scene
            if self.currentScene.destroy then
                self.currentScene:destroy()
            end
            -- shared resources across different classes
            if Scenes[self.currentSceneId].unloadSceneResources then
                Scenes[self.currentSceneId].unloadSceneResources()
            end
        end

        -- load needed resources for the scene
        self.currentSceneId = self.nextSceneId
        if Scenes[self.currentSceneId].loadSceneResources then
            Scenes[self.currentSceneId].loadSceneResources()
        end
        
        -- create a scene
        self.currentScene = Scenes[self.currentSceneId].createScene()
        assert(self.currentScene, "[SceneManager] Something went wrong while create CurrentScene")
    end

end

return SceneManager