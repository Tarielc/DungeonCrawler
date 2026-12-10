local Settings = require "Settings"
local CONFIG   = require "CONFIG"

local AudioManager = {}
AudioManager.__index = AudioManager

local MUSIC_LIST = {
    MainMenuScene = {
        "Medieval Vol. 2 4 (Loop).mp3",
        "Pixel 1.mp3"
    },
    GameScene = {
        "Action 3.mp3",
        "Action 5.mp3",
        "Ambient 3.mp3"
    }
}

function AudioManager.new()
    local self = setmetatable({}, AudioManager)

    self:load()

    return self
end

function AudioManager:load()
    self.currMusic = nil
    self.currMusicName = nil
    self.currSceneId = nil
    self.musicVolume = Settings.General * Settings.MusicVolume
    
    self.fadeDuration = 1.0
    self.fadingTracks = {}
end

function AudioManager:update(dt)
    local sceneId = SceneManager.currentSceneId

    if sceneId ~= self.currSceneId then
        if self.currMusic and self.currMusic:isPlaying() then
            table.insert(self.fadingTracks, {
                source = self.currMusic,
                startVolume = self.currMusic:getVolume(),
                remaining = self.fadeDuration
            })
            self:fadeMusic(dt)
        end
        self.currMusic = nil
        self.currMusicName = nil
        self.currSceneId = sceneId
    end

    self:fadeMusic(dt)

    if self.currMusic and self.currMusic:isPlaying() then
        return
    end

    local playlist = MUSIC_LIST[sceneId]
    if not playlist or #playlist == 0 then
        return
    end

    local filename = playlist[math.random(#playlist)]
    self.currMusic = love.audio.newSource("assets/audio/music/" .. filename, "stream")
    self.currMusicName = filename
    self.currMusic:setVolume(self.musicVolume)
    self.currMusic:play()
end

function AudioManager:fadeMusic(dt)
    for i = #self.fadingTracks, 1, -1 do
        local track = self.fadingTracks[i]
        track.remaining = math.max(0, track.remaining - dt)
        
        if track.remaining == 0 or not track.source:isPlaying() then
            track.source:stop()
            table.remove(self.fadingTracks, i)
        else
            local fraction = track.remaining / self.fadeDuration
            track.source:setVolume(track.startVolume * fraction)
        end
    end

end

function AudioManager:destroy()
    if self.currMusic then
        self.currMusic:stop()
    end

    for _, track in ipairs(self.fadingTracks) do
        track.source:stop()
    end

    self.fadingTracks = {}
    self.currMusic = nil
    self.currMusicName = nil
    self.currSceneId = nil
end

return AudioManager
