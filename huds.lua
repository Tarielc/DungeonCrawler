local SettingsHud = require "SettingsHud"
local MainMenuHud = require "MainMenuHud"
local GameHud = require "GameHud"
local PauseHud = require "PauseHud"
local Resources = require "resources"

local function executeResourceCallback(callbackFunction)
    assert(
    type(callbackFunction) == "function",
    "[ResourceManager] Invalid load/unload function.")
    return callbackFunction()
end

local Huds = {
    MainMenuHud = {
        name = "MainMenuHud",
        createHud = MainMenuHud.new,
    },
    SettingsHud = {
        name = "SettingsHud",
        createHud = SettingsHud.new,
    },
    PauseHud = {
        name = "PauseHud",
        createHud = PauseHud.new,
    },
    GameHud = {
        name = "GameHud",
        createHud = GameHud.new,
    },
}

return Huds