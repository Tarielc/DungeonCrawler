local PLAYER_STATES = require "src.data.player_states"
local SFX_LIST = require "src.data.sfx_list"
local AudioManager = require "src.systems.AudioManager"

local PlayerStateMachine = {}
PlayerStateMachine.__index = PlayerStateMachine

function PlayerStateMachine.new(parent, config)

    local self = {}
    setmetatable(self, PlayerStateMachine)

    self.parent = parent

    self.deathFadeTime = config.deathFadeTime

    self.stateTime = 0
    self.currState = PLAYER_STATES.IDLE
    self:enterIdle()

    return self
end


function PlayerStateMachine:update(dt)
    self.stateTime = self.stateTime + dt

    local moved = self.parent:movement(dt)
    if moved and self.currState == PLAYER_STATES.IDLE then
        self:enterMove()
    elseif not moved and self.currState == PLAYER_STATES.MOVE then
        self:enterIdle()
    end

    if self.currState == PLAYER_STATES.IDLE then
        self:updateIdle(dt)
    elseif self.currState == PLAYER_STATES.MOVE then
        self:updateMove(dt)
    elseif self.currState == PLAYER_STATES.ATTACK then
        self:updateAttack(dt)
    elseif self.currState == PLAYER_STATES.HURT then
        self:updateHurt(dt)
    elseif self.currState == PLAYER_STATES.DEATH then
        self:updateDeath(dt)
    end
end

function PlayerStateMachine:keypressed(key)
    if self.currState == PLAYER_STATES.IDLE or self.currState == PLAYER_STATES.RUN then
        if key == "e" and not self.parent:onCooldown() then
            self:enterAttack()
        end
    end
end

---------------- Idle State ----------------
function PlayerStateMachine:enterIdle()
    self.currState = PLAYER_STATES.IDLE
    self.parent:play("idle")
    self.stateTime = 0
end
function PlayerStateMachine:updateIdle(dt)
    
end
---------------- Wander State ----------------
function PlayerStateMachine:enterMove()
    self.currState = PLAYER_STATES.MOVE
    self.stateTime = 0
    self.parent:play("run")
end
function PlayerStateMachine:updateMove(dt)

end
---------------- Attack State ----------------
function PlayerStateMachine:enterAttack()
    self.currState = PLAYER_STATES.ATTACK
    self.stateTime = 0
    self.parent:swing()
    self.parent:play("simpleAattack")
end
function PlayerStateMachine:updateAttack(dt)
    if self.parent:isAnimationFinished() then
        self:enterIdle()
    end
end
---------------- Hurt State ----------------
function PlayerStateMachine:enterHurt(dmg)
    self.currState = PLAYER_STATES.HURT
    self.stateTime = 0
    self.parent:play("hurt")
    AudioManager:playSfx(SFX_LIST.entities.hurt)
end
function PlayerStateMachine:updateHurt(dt)
    if not self.parent:isStunned() then
        self:enterIdle()
    end
end
---------------- Death State ----------------
function PlayerStateMachine:enterDeath()
    self.currState = PLAYER_STATES.DEATH
    self.stateTime = 0
    self.parent:play("death")
    self.parent:kill()
end
function PlayerStateMachine:updateDeath(dt)
    if self.stateTime > self.deathFadeTime then
        self.parent:flagDestroyed()
    end
end

---------------- Helper functions ----------------

return PlayerStateMachine
