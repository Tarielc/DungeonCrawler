local sti = require "Libraries/sti"

Map = {}
Map.__index = Map

function Map.new()
    local self = {}
    setmetatable(self, Map)

    self.map = sti("maps/dungeon.lua")

    self.width = self.map.width
    self.height = self.map.height
    self.tileWidth = self.map.tilewidth
    self.tileHeight = self.map.tileheight

    self:buildSolidGrid()

    return self
end

-- build solid[y][x] lookup from tiles with the "solid" property (any tile layer)
function Map:buildSolidGrid()
    self.solid = {}
    for y = 1, self.height do
        self.solid[y] = {}
    end

    for _, layer in ipairs(self.map.layers) do
        if layer.type == "tilelayer" then
            for y = 1, self.height do
                local row = layer.data[y]
                if row then
                    for x = 1, self.width do
                        local tile = row[x]
                        if tile and tile.properties and tile.properties.solid then
                            self.solid[y][x] = true
                        end
                    end
                end
            end
        end
    end
end

-- tile coordinates are 1-indexed; anything outside the map counts as solid
function Map:isSolidTile(tx, ty)
    if tx < 1 or ty < 1 or tx > self.width or ty > self.height then
        return true
    end
    return self.solid[ty][tx] == true
end

-- convert a world pixel position to 1-indexed tile coordinates
function Map:toTile(px, py)
    return math.floor(px / self.tileWidth) + 1, math.floor(py / self.tileHeight) + 1
end

-- does rectangle {x, y, width, height} overlap any solid tile?
function Map:rectCollides(rect)
    -- small epsilon so a rect touching a tile edge doesn't count as overlapping
    local tx1, ty1 = self:toTile(rect.x, rect.y)
    local tx2, ty2 = self:toTile(rect.x + rect.width - 0.001, rect.y + rect.height - 0.001)

    for ty = ty1, ty2 do
        for tx = tx1, tx2 do
            if self:isSolidTile(tx, ty) then
                return true
            end
        end
    end
    return false
end

function Map:update(dt)
    self.map:update(dt)
end

function Map:draw()
    self.map:draw()
end

function Map:destory()
    sti:flush()
end