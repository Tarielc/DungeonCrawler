require "MainMenuScene"
require "GameScene"
local Resources = require "resources"

local Scenes = {
    MainMenuScene = {
        name = "MainMenu",
        createScene = MainMenuScene.new,
        loadSceneResources = function() Resources.loadMenu() end,
        unloadSceneResources = function() Resources.unloadMenu() end,
    },
    GameScene = {
        name = "MainMenu",
        createScene = GameScene.new,
        loadSceneResources = function() Resources.loadGame()  end,
        unloadSceneResources = function() Resources.unloadGame() end,
    },
}

return Scenes