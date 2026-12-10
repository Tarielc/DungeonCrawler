local MainMenuScene = require "MainMenuScene"
local GameScene = require "GameScene"
local Resources = require "resources"

local function executeResourceCallback(callbackFunction)
    assert(
    type(callbackFunction) == "function",
    "[ResourceManager] Invalid load/unload function.")
    return callbackFunction()
end

local Scenes = {
    MainMenuScene = {
        name = "MainMenu",
        createScene = MainMenuScene.new,
    },
    GameScene = {
        name = "MainMenu",
        createScene = GameScene.new,
        loadSceneResources = function() executeResourceCallback(Resources.loadGame)  end,
        unloadSceneResources = function() executeResourceCallback(Resources.unloadGame) end,
    },
    SettingsScene = {
        name = "SettingScene",
        createScene = GameScene.new
    }
}

return Scenes