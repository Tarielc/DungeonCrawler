local SettingsHud = require "src.huds.SettingsHud"
local MainMenuHud = require "src.huds.MainMenuHud"
local GameHud = require "src.huds.GameHud"
local PauseHud = require "src.huds.PauseHud"
local GameFinishHud = require "src.huds.GameFinishHud"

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
    GameFinishHud = {
        name = "GameFinishHud",
        createHud = GameFinishHud.new,
    }
}

return Huds