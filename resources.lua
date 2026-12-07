local Resources = {
    fonts = {},
    images = {},
    sprites = {},
    sounds = {},
    music = {}
}

function Resources.loadPersistent()

    Resources.fonts.menuFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Regular.ttf", 32
    )
    
end

function Resources.loadMenu()

    Resources.images.menuBackground = love.graphics.newImage(
        "assets/menu/anato-finnstark-web.jpg"
    )
    Resources.images.menuLogo = love.graphics.newImage(
        "assets/menu/logo.png"
    )

end

function Resources.unloadMenu()

    Resources.images.menuBackground:release()
    Resources.images.menuLogo:release()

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