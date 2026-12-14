local STATES = require "src.data.states"

local StateMachine = {}
StateMachine.__index = StateMachine

function StateMachine.new(parent, config, target)

    local self = {}
    setmetatable(self, StateMachine)

    self.parent = parent

    self.target = target
    self.direction = nil -- angle in radians, nil = not moving
    self.distanceToTarget = nil

    self.chaseSpeed = config.chaseSpeed
    self.walkSpeed = config.walkSpeed
    self.attackRange = config.attackRange
    self.chaseRange = config.chaseRange
    self.stopChaseRange = config.stopChaseRange
    self.deathFadeTime = config.deathFadeTime

    self.stateTime = 0
    self.aimTimer = 0
    self.currState = STATES.IDLE
    self:enterIdle()

    return self
end


function StateMachine:update(dt)
    self.stateTime = self.stateTime + dt
    self.distanceToTarget = self:countDistance()

    if self.currState == STATES.IDLE then
        self:updateIdle(dt)
    elseif self.currState == STATES.WANDER then
        self:updateWander(dt)
    elseif self.currState == STATES.CHASE then
        self:updateChase(dt)
    elseif self.currState == STATES.ATTACK then
        self:updateAttack(dt)
    elseif self.currState == STATES.HURT then
        self:updateHurt(dt)
    elseif self.currState == STATES.DEATH then
        self:updateDeath(dt)
    end
end

---------------- Idle State ----------------
function StateMachine:enterIdle()
    self.currState = STATES.IDLE
    self.parent.animation:play("idle")
    self.direction = nil
    self.stateTime = 0
end
function StateMachine:updateIdle(dt)
    if self.distanceToTarget and self.distanceToTarget <= self.chaseRange then
        self:enterChase()
    elseif self.stateTime > 2 then
        self:enterWander()
    end
end
---------------- Wander State ----------------
function StateMachine:enterWander()
    self.currState = STATES.WANDER
    self.stateTime = 0
    self.parent.animation:play("run")
    self.direction = math.random() * math.pi * 2
end
function StateMachine:updateWander(dt)
    local hitWall = self:movement(dt, self.walkSpeed)
    if hitWall then
        self:enterIdle()
    elseif self.distanceToTarget and self.distanceToTarget <= self.chaseRange then
        self:enterChase()
    elseif self.stateTime > 3 then
        self:enterIdle()
    end
end
---------------- Chase State ----------------
function StateMachine:enterChase()
    self.currState = STATES.CHASE
    self.stateTime = 0
    self.aimTimer = 0
    self.parent.animation:play("run")
    self.direction = self:countDirectionToPlayer()
end
function StateMachine:updateChase(dt)
    if not self.distanceToTarget then
        self:enterIdle()
        return
    end
    self:movement(dt, self.chaseSpeed)

    if self.distanceToTarget <= self.attackRange then
        self:enterAttack()
    elseif self.distanceToTarget > self.stopChaseRange then
        self:enterIdle()
    else
        -- update direction every once in a while
        self.aimTimer = self.aimTimer + dt
        if self.aimTimer >= 0.9 then
            self.aimTimer = 0
            self.direction = self:countDirectionToPlayer()
        end
    end
end
---------------- Attack State ----------------
function StateMachine:enterAttack()
    self.currState = STATES.ATTACK
    self.stateTime = 0
    self.direction = nil
    self.parent:swing()
    self.parent:play("simpleAattack")
end
function StateMachine:updateAttack(dt)
    if not self.parent:isAttacking() then
        self:enterChase()
    end
end
---------------- Hurt State ----------------
function StateMachine:enterHurt(dmg)
    self.currState = STATES.HURT
    self.stateTime = 0
    self.direction = nil
    self.parent:play("hurt")
end
function StateMachine:updateHurt(dt)
    if self.parent:isInvulnerable() then
        self:enterIdle()
    end
end
---------------- Death State ----------------
function StateMachine:enterDeath()
    self.currState = STATES.DEATH
    self.stateTime = 0
    self.parent:play("death")
    self.parent:kill()
end
function StateMachine:updateDeath(dt)
    if self.stateTime > self.deathFadeTime then
        self.parent:flagDestroyed()
    end
end

---------------- Helper functions ----------------
function StateMachine:countDistance()
    if not self.target then
        return nil
    end
    local px = self.parent.x
    local py = self.parent.y
    local tx = self.target.x
    local ty = self.target.y

    local dx = tx - px
    local dy = ty - py

    return math.sqrt(dx * dx + dy * dy)
end
function StateMachine:countDirectionToPlayer()

    local px = self.parent.x
    local py = self.parent.y
    local tx = self.target.x
    local ty = self.target.y

    if not (px and py and tx and ty) then
        return self.direction
    end

    local dx = tx - px
    local dy = ty - py

    -- if distance is 0, don't get direction vector
    if dx == 0 and dy == 0 then
        return self.direction
    end

    return math.atan2(dy, dx)

end

-- Orc movement control, returns true if a wall was hit
function StateMachine:movement(dt, speed)
    if not self.direction then return false end

    self:updateFacing()
    -- apply normalized movement speed, one axis at a time so the
    -- orc slides along walls instead of sticking to them
    local dx = math.cos(self.direction) * speed * dt
    local dy = math.sin(self.direction) * speed * dt

    local collides = self.parent:moveX(dx)
    collides = self.parent:moveY(dy) or collides
    return collides and true or false
end

function StateMachine:updateFacing()
    local vx = math.cos(self.direction)
    if vx > 0 then
        self.parent.facing = 1
    elseif vx < 0 then
        self.parent.facing = -1
    end
end

return StateMachine
