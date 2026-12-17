# As a resting trident, at it. Its display was teleported exactly onto it, so if its display isn't
# within 0.01 any more, the trident has moved: wake it up (loop's next line then follows it).
scoreboard players operation #id im_tridentId = @s im_tridentId
scoreboard players set #found im_tridentId 0
execute as @e[type=minecraft:item_display,tag=im.trident_vis,distance=..0.01] if score @s im_tridentId = #id im_tridentId run function imperium:javelin/found
execute if score #found im_tridentId matches 0 run tag @s remove im.trident_rest
