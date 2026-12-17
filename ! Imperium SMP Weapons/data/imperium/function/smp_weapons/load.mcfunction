# SMP Weapons load: only the objectives the weapons' enchantments use. Idempotent.
# Trimmed from Imperium Core's core/load.

# Shared scratch objective (Knockback Control math)
scoreboard objectives add im.temp dummy

# Player launch module (imperium:motion/*), used by Knockback Control on player victims.
scoreboard objectives add im.motion dummy
scoreboard players set #max im.motion 131071
scoreboard players set #min im.motion -131072
scoreboard players set #1000 im.motion 1000
scoreboard players set #-1 im.motion -1

# Knockback Control: game tick the holder was last seen sprinting
scoreboard objectives add im.kbSprint dummy
# Offhand Attack (Diamond Dagger): ticks until the bonus hit is ready again
scoreboard objectives add im_offhandCd dummy

function imperium:main/constants
