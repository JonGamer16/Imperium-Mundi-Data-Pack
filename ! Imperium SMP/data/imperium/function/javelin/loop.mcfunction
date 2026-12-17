# Every tick while a tracked trident is loaded (smp/tick).
# The display doesn't ride the trident: a passenger sits on top of the hitbox, an offset no fixed
# translation can undo once it tilts (it floated above landed tridents). It follows by teleport.
#
# Cost: a resting (stuck) trident costs one tiny-radius entity check per tick; only moving ones run
# follow. A stuck trident that moves again (piston, slime block, the block under it broken, Loyalty)
# fails rest_check and is followed again in this same tick.

execute as @e[type=minecraft:trident,tag=im.trident_rest] at @s run function imperium:javelin/rest_check
execute as @e[type=minecraft:trident,tag=im.trident,tag=!im.trident_rest] at @s run function imperium:javelin/sync

# A display whose trident wasn't found (picked up, killed) is removed.
kill @e[type=minecraft:item_display,tag=im.trident_vis,tag=!im.trident_ok]
tag @e[type=minecraft:item_display,tag=im.trident_ok] remove im.trident_ok
