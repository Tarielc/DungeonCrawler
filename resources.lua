local RESOURCES = {
    fonts = {},
    images = {},
    sprites = {},
    sounds = {},
    music = {},
    cursors = {}
}

function RESOURCES.loadPersistent()

    RESOURCES.fonts.menuFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 32
    )
    RESOURCES.fonts.largeFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 64
    )
    
    RESOURCES.cursors.HandCursor = love.mouse.getSystemCursor("hand")
end

function RESOURCES.loadGame()
    -- nothing yet
    return

end

function RESOURCES.unloadGame()
    -- nothing yet
    return

end

return RESOURCES