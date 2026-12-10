local Settings = require "Settings"
local EVENTS   = require "src.systems.EVENTS"
local EventBus = require "src.systems.EventBus"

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

local SFX_LIST = {
    ui = {
        buttonClick = love.audio.newSource("assets/audio/sfx/ui/click-button.wav", "static"),
        negativeButtonCLick = love.audio.newSource("assets/audio/sfx/ui/negative-button.wav", "static"),
        pauseToggle = love.audio.newSource("assets/audio/sfx/ui/Swipe - 1.wav", "static")
    }
}

function AudioManager:randomPitch()
    local offset = (math.random(2) - 1) * (self.pitchVeer or 0.1)
    return math.max(0.01, (self.pitch or 1.0) + offset)
end

function AudioManager:playSfx(source, pitch)
    if not source then return end
    local instance = source:clone()
    instance:setPitch(pitch or self:randomPitch())
    instance:play()
end

function AudioManager:registerSfxAudios()
    EventBus.on(EVENTS.buttonClick, function(clickable)
            local key = clickable and "buttonClick" or "negativeButtonCLick"
            self:playSfx(SFX_LIST["ui"][key])
        end)
    EventBus.on(EVENTS.pauseToggle, function(isPaused)
            self:playSfx(SFX_LIST["ui"]["pauseToggle"])
        end)
end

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

    self.pitch = 1.0
    self.pitchVeer = 0.1

    self:registerSfxAudios()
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
