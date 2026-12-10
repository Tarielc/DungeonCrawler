local Resources = {
    fonts = {},
    images = {},
    sprites = {},
    sounds = {},
    music = {},
    cursors = {}
}

function Resources.loadPersistent()

    Resources.fonts.menuFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 32
    )
    Resources.fonts.largeFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 64
    )
    
    Resources.cursors.HandCursor = love.mouse.getSystemCursor("hand")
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