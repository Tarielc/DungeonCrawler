-- require "src.CONSTANTS"
-- require "src.AnimationComponent"
-- require "src.hitbox"
-- local RESOURCES = require "resources"

-- PLAYERNO = {}
-- PLAYERNO.__index = PLAYERNO

-- function PLAYERNO.new(x, y)
--     local self = {}
--     setmetatable(self, PLAYERNO)

--     self.x = x
--     self.y = y

--     self.speed = 200
--     self.scale = 2
--     self.facing = 1

--     self.flashTimer = 0

--     self.PLAYERNOImg = RESOURCES.sprites.PLAYERNO
--     -- create animation controller
--     self.animation = AnimationComponent.new(self.PLAYERNOImg, 9, 7)
--     -- create idle, animations
--     self.animation:createAnimation("idle", 1, 6, 0.7)
--     self.animation:createAnimation("run", 10, 17, 1)
--     self.animation:play("idle")

--     -- collision hitbox size and offset
--     self.hitbox = Hitbox.new(8, 16, 0, -1, self.scale, RED)

--     return self
-- end

-- function PLAYERNO:update(dt, map)
--     self.animation:update(dt)
--     self:movement(dt, map)

--     if self.flashTimer > 0 then
--         self.flashTimer = self.flashTimer - dt
--     end
-- end

-- function PLAYERNO:draw()
--     if self.flashTimer > 0 then
--         love.graphics.setColor(1, 0.2, 0.2)
--     end

--     self.animation:draw(
--         self.x, self.y,
--         self.facing,
--         self.scale
--     )

--     love.graphics.setColor(1, 1, 1, 1)
-- end


-- -- Control PLAYERNO movement
-- function PLAYERNO:movement(dt, map)
--     local move_h = 0
--     local move_v = 0
--     -- Horizontal movement input
--     if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
--         move_v = move_v - 1
--     end
--     if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
--         move_v = move_v + 1
--     end
--     -- Vertical movement input
--     if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
--         move_h = move_h - 1
--     end
--     if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
--         move_h = move_h + 1
--     end

--     -- Normalize diagonal movement and apply movement speed
--     local direction = math.atan2(move_v, move_h)

--     if move_v ~= 0 or move_h ~= 0 then
--         -- play animation
--         self.animation:play("run")
--         -- set facing direction
--         if move_h ~= 0 then
--             self.facing = (move_h > 0) and 1 or -1
--         end
--         -- apply normalized movement speed, one axis at a time so the
--         -- PLAYERNO slides along walls instead of sticking to them
--         local dx = math.cos(direction) * self.speed * dt
--         local dy = math.sin(direction) * self.speed * dt
--         self:moveX(dx, map)
--         self:moveY(dy, map)
--     else
--         -- if no movement input, play idle animation
--         self.animation:play("idle")
--     end
-- end

-- -- move horizontally, snap against solid tile
-- function PLAYERNO:moveX(dx, map)
--     if dx == 0 then return end
--     self.x = self.x + dx

--     -- check collision with solid tiles around hitbox
--     if not map then return end

--     local hb = self:getHitbox()
--     if map:rectCollides(hb) then
--         local tw = map.tileWidth
--         if dx > 0 then
--             -- right edge hit a tile: align it to that tile's left edge
--             local tileX = math.floor((hb.x + hb.width) / tw)
--             hb.x = tileX * tw - hb.width
--         else
--             -- left edge hit a tile: align it to that tile's right edge
--             local tileX = math.floor(hb.x / tw) + 1
--             hb.x = tileX * tw
--         end
--         self.x = hb.x - self.hitbox.offsetX + self.hitbox.width / 2
--     end
-- end

-- -- move vertically, snap against solid tile
-- function PLAYERNO:moveY(dy, map)
--     if dy == 0 then return end
--     self.y = self.y + dy

--     -- check collision with solid tiles around hitbox
--     if not map then return end

--     local hb = self:getHitbox()
--     if map:rectCollides(hb) then
--         local th = map.tileHeight
--         if dy > 0 then
--             -- bottom edge hit a tile: align it to that tile's top edge
--             local tileY = math.floor((hb.y + hb.height) / th)
--             hb.y = tileY * th - hb.height
--         else
--             -- top edge hit a tile: align it to that tile's bottom edge
--             local tileY = math.floor(hb.y / th) + 1
--             hb.y = tileY * th
--         end
--         self.y = hb.y - self.hitbox.offsetY + self.hitbox.height / 2
--     end
-- end

-- function PLAYERNO:getHitbox()
--     local hitbox = self.hitbox:getHitbox(self.x, self.y)
--     return hitbox
-- end

-- -- flash PLAYERNONO sprite to simulate damage
-- function PLAYERNONO:flashDamage()
--     self.flashTimer = 1
-- end
