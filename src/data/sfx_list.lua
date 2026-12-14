local SFX_LIST = {
    ui = {
        buttonClick = love.audio.newSource("assets/audio/sfx/ui/click-button.wav", "static"),
        negativeButtonCLick = love.audio.newSource("assets/audio/sfx/ui/negative-button.wav", "static"),
        pauseToggle = love.audio.newSource("assets/audio/sfx/ui/Swipe - 1.wav", "static")
    },
    entities = {
        hurt = love.audio.newSource("assets/audio/sfx/entities/hurt.wav", "static")
    }
}

return SFX_LIST