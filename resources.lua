local Resources = {
    fonts = {},
    images = {},
    sprites = {},
    sounds = {},
    music = {}
}

function Resources.loadPersistent()

    Resources.fonts.menuFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 32
    )
    
end

function Resources.loadGame()
    -- nothing yet
    return

end

function Resources.unloadGame()
    -- nothing yet
    return

end

return Resources