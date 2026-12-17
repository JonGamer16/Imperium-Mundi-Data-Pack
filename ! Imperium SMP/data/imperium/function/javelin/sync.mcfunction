# As a moving tracked trident, at it: move its display (same im_tridentId) onto it. No NBT reads.
# The display was on the trident last tick, so look nearby first (a local query, not a scan of
# every display); fall back to a full search only if it wasn't found (e.g. a very fast Loyalty return).
scoreboard players operation #id im_tridentId = @s im_tridentId
scoreboard players set #found im_tridentId 0
tag @s add im.trident_cur
execute as @e[type=minecraft:item_display,tag=im.trident_vis,distance=..8] if score @s im_tridentId = #id im_tridentId run function imperium:javelin/follow
execute if score #found im_tridentId matches 0 as @e[type=minecraft:item_display,tag=im.trident_vis] if score @s im_tridentId = #id im_tridentId run function imperium:javelin/follow
tag @s remove im.trident_cur
