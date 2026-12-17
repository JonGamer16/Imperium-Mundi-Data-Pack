# As the display, still where the trident was last tick. Face from there to where the trident is
# now (its direction of travel), then move onto it. teleport_duration smooths the step on clients.
function imperium:javelin/found
# Didn't move this tick (stuck in a block): keep the last heading (facing a point you're on is
# undefined) and let the trident rest until it moves again (rest_check).
execute at @s if entity @e[type=minecraft:trident,tag=im.trident_cur,distance=..0.01] run return run tag @e[type=minecraft:trident,tag=im.trident_cur,distance=..0.01,limit=1] add im.trident_rest
execute at @s facing entity @e[type=minecraft:trident,tag=im.trident_cur,limit=1] feet positioned as @e[type=minecraft:trident,tag=im.trident_cur,limit=1] run tp @s ~ ~ ~ ~ ~
