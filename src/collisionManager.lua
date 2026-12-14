local CollisionManager = {}
CollisionManager.__index = CollisionManager

function CollisionManager.new()
    local self = {}
    setmetatable(self, CollisionManager)

    self.collisions = {}

    return self
end

function CollisionManager:removeCollisionsFor(object)
    for i = #self.collisions, 1, -1 do
        local c = self.collisions[i]
        if c.objectA == object or c.objectB == object then
            table.remove(self.collisions, i)
        end
    end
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

function CollisionManager:addOverlap(objectA, objectB, callback, once)
    local collision = {
        objectA = objectA,
        objectB = objectB,
        callback = callback,
        once = once or false,
        solid = false
    }

    table.insert(self.collisions, collision)
end

function CollisionManager:addSolidCollision(objectA, objectB, callback, bothMove)
    local collision = {
        objectA = objectA,
        objectB = objectB,
        callback = callback,
        bothMove = bothMove or true,
        solid = true,
    }

    table.insert(self.collisions, collision)
end

function CollisionManager:pushEntity(entity, dx, dy)
    if entity.moveX and entity.moveY then
        entity:moveX(dx)
        entity:moveY(dy)
    end
end

function CollisionManager:resolveSolid(objectA, objectB, bothMove)

    local hitboxA = objectA:getHitbox()
    local hitboxB = objectB:getHitbox()

    if not self:CheckCollision(hitboxA, hitboxB) then
        return false
    end

    local overlapX = math.min(hitboxA.x + hitboxA.width, hitboxB.x + hitboxB.width) - math.max(hitboxA.x, hitboxB.x)
    local overlapY = math.min(hitboxA.y + hitboxA.height, hitboxB.y + hitboxB.height) - math.max(hitboxA.y, hitboxB.y)


    local dirX = (hitboxA.x + hitboxA.width / 2 < hitboxB.x + hitboxB.width / 2) and -1 or 1
    local dirY = (hitboxA.y + hitboxA.height / 2 < hitboxB.y + hitboxB.height / 2) and -1 or 1

    local pushX, pushY = 0, 0
    if overlapX < overlapY then
        pushX = overlapX * dirX
    else
        pushY = overlapY * dirY
    end

    if bothMove then
        self:pushEntity(objectA, pushX/2, pushY/2)
        self:pushEntity(objectB, -pushX/2, -pushY/2)
    elseif objectB.moveX then
        self:pushEntity(objectB, -pushX, -pushY)
    elseif objectA.moveX then
        self:pushEntity(objectA, pushX, pushY)
    end

    return true
end


return CollisionManager