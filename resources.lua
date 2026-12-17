local ENTITIES = require "src.data.entities"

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

    RESOURCES.fonts.debugFont = love.graphics.newFont(
        "assets/fonts/Roboto-VariableFont.ttf", 10
    )
    RESOURCES.fonts.menuFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 32
    )
    RESOURCES.fonts.largeFont = love.graphics.newFont(
        "assets/fonts/CinzelDecorative-Bold.ttf", 64
    )
    
    RESOURCES.cursors.HandCursor = love.mouse.getSystemCursor("hand")
end

function RESOURCES:createAnimationQuads(index, image, rows, columns)
    -- count frame width
    local frame_width = image:getWidth() / columns
    local frame_height = image:getHeight() / rows

    -- only create new quads, if quads doesn't exists for the given index
    if not RESOURCES.animationQuads[index] then
        RESOURCES.animationQuads[index] = {}
        for row = 0, rows - 1 do
            local y = row * frame_height
            for col = 0, columns - 1 do
                local x = col * frame_width
                table.insert(
                    RESOURCES.animationQuads[index],
                    love.graphics.newQuad(x, y, frame_width, frame_height, image:getDimensions())
                )
            end
        end
    end

    -- get the index of current quads
    local animation_quads_index = RESOURCES.animationQuads[index]

    -- return useful data
    return frame_width, frame_height, animation_quads_index
end

function RESOURCES.loadGame()
    love.graphics.setDefaultFilter("nearest", "nearest")
    RESOURCES.sprites[ENTITIES.player.index] = love.graphics.newImage("assets/sprites/soldier.png")
    RESOURCES.sprites[ENTITIES.orc.index] = love.graphics.newImage("assets/sprites/orc.png")
    RESOURCES.sprites[ENTITIES.skeleton.index] = love.graphics.newImage("assets/sprites/skeleton.png")
    RESOURCES.sprites.coin = love.graphics.newImage("assets/sprites/coin.png")
    RESOURCES.sprites.hitEffect = love.graphics.newImage("assets/sprites/hit.png")
end

function RESOURCES.unloadGame()
    RESOURCES.sprites[ENTITIES.player.index]:release()
    RESOURCES.sprites[ENTITIES.player.index] = nil
    RESOURCES.sprites[ENTITIES.orc.index]:release()
    RESOURCES.sprites[ENTITIES.orc.index] = nil
    RESOURCES.sprites[ENTITIES.skeleton.index]:release()
    RESOURCES.sprites[ENTITIES.skeleton.index] = nil
    RESOURCES.sprites.coin:release()
    RESOURCES.sprites.coin = nil
    RESOURCES.sprites.hitEffect:release()
    RESOURCES.sprites.hitEffect = nil
end

return RESOURCES