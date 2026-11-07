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
        local hitboxA = c.objectA:getHitbox()
        local hitboxB = c.objectB:getHitbox()
        local doesCollide = self:CheckCollision(hitboxA, hitboxB)
        if doesCollide then
            c.callback()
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

return CollisionManager