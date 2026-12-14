local ENTITIES = {
    player = {
        index = "player",
        animation = {
            rows = 7, cols = 9,
            anims = {
                {animKey = "idle",          startFrame = 1,  endFrame = 6,  duration = 0.7, loop = true},
                {animKey = "run",           startFrame = 10, endFrame = 17, duration = 1.0, loop = true},
                {animKey = "simpleAattack", startFrame = 19, endFrame = 24, duration = 0.6, loop = false, priority = 5},
                {animKey = "heavyAttack",   startFrame = 28, endFrame = 33, duration = 0.7, loop = false, priority = 5},
                {animKey = "shoot",         startFrame = 37, endFrame = 46, duration = 0.9, loop = false, priority = 5},
                {animKey = "hurt",          startFrame = 46, endFrame = 49, duration = 0.4, loop = false, priority = 10},
                {animKey = "death",         startFrame = 55, endFrame = 59, duration = 1.3, loop = false, priority = 15},
            }
        },
        hitbox = {
            width = 8,
            height = 16,
            offsetX = 0,
            offsetY = -1,
            color = {0.8, 0.2, 0.1, 0.6}
        },
        movement = {
            speed = 200
        },
        combat = {
            damage = 30,
            animationKey = "simpleAattack",
            windupTime = 0.2,
            openTime = 0.3,
            cooldownTime = 0.2,
            hitbox = {
                width = 22,
                height = 18,
                offsetX = 8,
                offsetY = 0,
                color = {0.75, 0.65, 0.13, 0.7}
            }
        },
        statemachine = {
            deathFadeTime = 2.0
        },
        health = {
            maxHp = 100,
            invulnerabilityTime = 1.0,
            stunTime = 1.0
        }
    },
    orc = {
        index = "orc",
        animation = {
            rows = 6, cols = 8,
            anims = {
                {animKey = "idle",          startFrame = 1,  endFrame = 6,  duration = 0.7, loop = true},
                {animKey = "run",           startFrame = 9,  endFrame = 17, duration = 1.0, loop = true},
                {animKey = "simpleAattack", startFrame = 16, endFrame = 22, duration = 0.7, loop = false, priority = 5},
                {animKey = "heavyAttack",   startFrame = 24, endFrame = 30, duration = 0.7, loop = false, priority = 5},
                {animKey = "hurt",          startFrame = 32, endFrame = 36, duration = 0.4, loop = false, priority = 10},
                {animKey = "death",         startFrame = 40, endFrame = 44, duration = 0.6, loop = false, priority = 15},
            }
        },
        hitbox = {
            width = 8,
            height = 16,
            offsetX = 0,
            offsetY = -1,
            color = BLUE
        },
        movement = {
            speed = 200,
        },
        combat = {
            damage = 10,
            animationKey = "simpleAattack",
            windupTime = 0.2,
            openTime = 0.3,
            cooldownTime = 1.0,
            hitbox = {
                width = 12,
                height = 16,
                offsetX = 12,
                offsetY = 0,
                color = {0.75, 0.65, 0.13, 0.7}
            }
        },
        statemachine = {
            walkSpeed = 60,
            chaseSpeed = 110,
            chaseRange = 200,
            stopChaseRange = 300,
            attackRange = 40,
            deathFadeTime = 2
        },
        health = {
            maxHp = 100,
            invulnerabilityTime = 1.0,
            stunTime = 1.0
        }
    },
    skeleton = {
        index = "skeleton",
        animation = {
            rows = 7, cols = 8,
            anims = {
                {animKey = "idle",          startFrame = 1,  endFrame = 6,  duration = 0.6, loop = true},
                {animKey = "run",           startFrame = 9,  endFrame = 16, duration = 0.8, loop = true},
                {animKey = "simpleAattack", startFrame = 17, endFrame = 22, duration = 0.6, loop = false, priority = 5},
                {animKey = "heavyAttack",   startFrame = 25, endFrame = 31, duration = 0.7, loop = false, priority = 5},
                {animKey = "block",         startFrame = 33, endFrame = 36, duration = 0.4, loop = false, priority = 5},
                {animKey = "hurt",          startFrame = 41, endFrame = 44, duration = 0.4, loop = false, priority = 10},
                {animKey = "death",         startFrame = 49, endFrame = 52, duration = 0.4, loop = false, priority = 15},
            }
        },
        hitbox = {
            width = 8,
            height = 15,
            offsetX = 3,
            offsetY = 0,
            color = BLUE
        },
        movement = {
            speed = 200,
        },
        combat = {
            damage = 30,
            animationKey = "simpleAattack",
            windupTime = 0.2,
            openTime = 0.3,
            cooldownTime = 0.8,
            hitbox = {
                width = 12,
                height = 16,
                offsetX = 12,
                offsetY = 0,
                color = {0.75, 0.65, 0.13, 0.7}
            }
        },
        statemachine = {
            walkSpeed = 70,
            chaseSpeed = 120,
            chaseRange = 150,
            stopChaseRange = 200,
            attackRange = 30,
            deathFadeTime = 2
        },
        health = {
            maxHp = 100,
            invulnerabilityTime = 1.0,
            stunTime = 1.0
        }
    },
}

return ENTITIES