local MainMenuScene = require "src.scenes.MainMenuScene"
local GameScene = require "src.scenes.GameScene"
local RESOURCES = require "RESOURCES"

local function executeResourceCallback(callbackFunction)
    assert(
    type(callbackFunction) == "function",
    "[ResourceManager] Invalid load/unload function.")
    return callbackFunction()
end

local SCENES = {
    MainMenuScene = {
        name = "MainMenu",
        createScene = MainMenuScene.new,
    },
    GameScene = {
        name = "MainMenu",
        createScene = GameScene.new,
        loadSceneResources = function() executeResourceCallback(RESOURCES.loadGame)  end,
        unloadSceneResources = function() executeResourceCallback(RESOURCES.unloadGame) end,
    },
    SettingsScene = {
        name = "SettingScene",
        createScene = GameScene.new
    }
}

return SCENES