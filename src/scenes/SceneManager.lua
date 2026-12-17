local Scenes = require "src.scenes.SCENES"
local AudioManager = require "src.systems.AudioManager"
local CONFIG = require "CONFIG"
local RESOURCES = require "resources"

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

    RESOURCES:loadPersistent()

    self.audioManager = AudioManager.new()
    
    self:switchTo("MainMenuScene")
end

function SceneManager:update(dt)
    if self.currentScene and self.currentScene.update then
        self.currentScene:update(dt)
    end
    self.audioManager:update(dt)
   
end

function SceneManager:draw()
    if self.currentScene and self.currentScene.draw then
        self.currentScene:draw()
    end

    self:drawDebug()
end

function SceneManager:drawDebug()
    if CONFIG.debug then
        love.graphics.push("all")

        love.graphics.setColor(0,0,0,0.7)
        love.graphics.rectangle("fill", 20, 20, 200, 60)
        love.graphics.setColor(1,1,1,1)
        local i = 0
        local debugData = {
            Scene = self.currentSceneId,
            Hud = self.currentScene.currHudIndex,
            Music = tostring(self.audioManager.currMusicName or nil)
        }
        for key, value in pairs(debugData) do
            i = i + 1
            love.graphics.print(
                key,
                CONFIG.keyX,
                CONFIG.textY + i*CONFIG.gapY
            )
            love.graphics.print(
                ": "..(value or "Nil"),
                CONFIG.valueX,
                CONFIG.textY + i*CONFIG.gapY
            )
        end


        love.graphics.pop("")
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

function SceneManager:switchTo(newSceneId, force, ...)
    assert(Scenes[newSceneId], "[SceneManager] Invalid NextSceneId: " .. tostring(NextSceneId))
    self.nextSceneId = newSceneId
    self:applySceneChange((force == true), ...)
end

function SceneManager:applySceneChange(force, ...)
    assert(Scenes[self.nextSceneId], "[SceneManager] Invalid NextSceneId: " .. tostring(NextSceneId))

    -- change the scene, if necessary
    if self.nextSceneId ~= self.currentSceneId or force  then
        self.prevSceneId = self.currentSceneId
        -- release resources of current scene they aren't needed anymore
        if self.currentScene then
            -- resources only used in the current scene
            if self.currentScene.destroy then
                self.currentScene:destroy()
            end
            -- shared resources across different classes
            if Scenes[self.currentSceneId].unloadSceneResources and force == false then
                Scenes[self.currentSceneId].unloadSceneResources()
            end
        end

        -- load needed resources for the scene
        self.currentSceneId = self.nextSceneId
        if Scenes[self.currentSceneId].loadSceneResources and force == false then
            Scenes[self.currentSceneId].loadSceneResources()
        end
        
        -- create a scene
        self.currentScene = Scenes[self.currentSceneId].createScene(...)
        assert(self.currentScene, "[SceneManager] Something went wrong while create CurrentScene")
    end

end

return SceneManager