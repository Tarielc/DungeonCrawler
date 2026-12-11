local RESOURCES = {
    fonts = {},
    images = {},
    sprites = {},
    animationQuads = {},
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

function RESOURCES:createAnimationQuads(image, horizontal_frame_count, vertical_frame_count)
    local animation_quads_offset_index = #RESOURCES.animationQuads
    local frame_width = image:getWidth() / horizontal_frame_count
    local frame_height = image:getHeight() / vertical_frame_count

    for row = 0, vertical_frame_count - 1 do
        local y = row * frame_height
        for col = 0, horizontal_frame_count - 1 do
            local x = col * frame_width
            table.insert(
                RESOURCES.animationQuads,
                love.graphics.newQuad(x, y, frame_width, frame_height, image:getDimensions())
            )
        end
    end

    return frame_width, frame_height, animation_quads_offset_index
end

function RESOURCES.loadGame()
    love.graphics.setDefaultFilter("nearest", "nearest")
    RESOURCES.sprites.player = love.graphics.newImage("assets/sprites/soldier.png")
    RESOURCES.sprites.orc = love.graphics.newImage("assets/sprites/orc.png")
    RESOURCES.sprites.coin = love.graphics.newImage("assets/sprites/coin.png")

end

function RESOURCES.unloadGame()
    RESOURCES.sprites.player:release()
    RESOURCES.sprites.player = nil
    RESOURCES.sprites.orc:release()
    RESOURCES.sprites.orc = nil
    RESOURCES.sprites.coin:release()
    RESOURCES.sprites.coin = nil
end

return RESOURCES