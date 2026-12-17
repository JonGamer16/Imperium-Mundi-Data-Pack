# As a thrown trident seen for the first time, at it.
tag @s add im.trident_checked
tag @s add im.trident
execute store result score @s im_tridentId run scoreboard players add #next im_tridentId 1

tag @s add im.trident_new
summon minecraft:item_display ~ ~ ~ {Tags:["im.trident_vis","im.trident_vis_new"]}
execute as @e[type=minecraft:item_display,tag=im.trident_vis_new,distance=..0.01,limit=1] run function imperium:javelin/init_display
tag @s remove im.trident_new

