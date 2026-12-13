CollisionManager = {}
CollisionManager.__index = CollisionManager

function CollisionManager.new()
    local self = {}
    setmetatable(self, CollisionManager)

    self.collisions = {}

    return self
end

function CollisionManager:update(dt)
    for i = #self.collisions, 1, -1 do
        local c = self.collisions[i]
        local doesCollide
        if c.solid then
            doesCollide = self:resolveSolid(c.objectA, c.objectB, c.bothMove)
        else
            doesCollide = self:CheckCollision(c.objectA:getHitbox(), c.objectB:getHitbox())
        end
        if doesCollide then
            if c.callback then c.callback() end
            if c.once then
                table.remove(self.collisions, i)
            end
        end
    end
end

function CollisionManager:CheckCollision(obj1, obj2)
    local left1 = obj1.x
    local right1 = obj1.x + obj1.width
    local top1 = obj1.y
    local bottom1 = obj1.y + obj1.height

    local left2 = obj2.x
    local right2 = obj2.x + obj2.width
    local top2 = obj2.y
    local bottom2 = obj2.y + obj2.height

    local doesCollide =
        right1 > left2 and
        left1 < right2 and
        bottom1 > top2 and
        top1 < bottom2

    return doesCollide
end

function CollisionManager:addCollision(objectA, objectB, callback, once)
    local collision = {
        objectA = objectA,
        objectB = objectB,
        callback = callback,
        once = once or false
    }

    table.insert(self.collisions, collision)
end

-- like addCollision, but the objects can't overlap: objectA gets pushed out of objectB.
-- bothMove = true splits the push between them (e.g. two orcs bumping into each other).
-- callback is optional and runs whenever they touch.
function CollisionManager:addSolidCollision(objectA, objectB, bothMove, callback)
    local collision = {
        objectA = objectA,
        objectB = objectB,
        callback = callback,
        once = false,
        solid = true,
        bothMove = bothMove or false
    }

    table.insert(self.collisions, collision)
end

-- move an entity by (dx, dy). Uses the entity's own moveX/moveY when it has them,
-- so being pushed still snaps against solid map tiles instead of going through walls.
local function pushEntity(entity, dx, dy)
    if entity.moveX and entity.moveY then
        entity:moveX(dx)
        entity:moveY(dy)
    else
        entity.x = entity.x + dx
        entity.y = entity.y + dy
    end
end

-- Solid collision: if mover overlaps obstacle, push mover out along the axis
-- where they overlap the least (the shortest way out). Returns true if they overlapped.
function CollisionManager:resolveSolid(mover, obstacle, bothMove)
    local a = mover:getHitbox()
    local b = obstacle:getHitbox()

    if not self:CheckCollision(a, b) then
        return false
    end

    -- how deep the two rectangles are inside each other on each axis
    local overlapX = math.min(a.x + a.width, b.x + b.width) - math.max(a.x, b.x)
    local overlapY = math.min(a.y + a.height, b.y + b.height) - math.max(a.y, b.y)

    -- which way to push: away from the obstacle's center
    local dirX = (a.x + a.width / 2 < b.x + b.width / 2) and -1 or 1
    local dirY = (a.y + a.height / 2 < b.y + b.height / 2) and -1 or 1

    -- only push along the smaller overlap, so the mover slides along the other axis
    local pushX, pushY = 0, 0
    if overlapX < overlapY then
        pushX = overlapX * dirX
    else
        pushY = overlapY * dirY
    end

    if bothMove then
        pushEntity(mover, pushX / 2, pushY / 2)
        pushEntity(obstacle, -pushX / 2, -pushY / 2)
    else
        pushEntity(mover, pushX, pushY)
    end

    return true
end

return CollisionManager