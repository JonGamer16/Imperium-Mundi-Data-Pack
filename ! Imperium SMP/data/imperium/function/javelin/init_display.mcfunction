# As the new item_display, at its trident. Shows the thrown item itself, so its name and glint carry over.
#
# item_display "none" isn't a sprite context in either item definition (imperium:diamond_javelin,
# the RP's minecraft:trident), so their in-hand fallback is drawn, without any hand transforms.
#
# The display's local +Z is the way it faces. left_rotation turns the diagonal sprite (tip up-right)
# so the tip points along +Z: 45° about Z (tip straight up), then 90° about X (up -> forward).
#   TUNING: tip points backwards -> use [0.65328f,-0.2706f,0.2706f,0.65328f] (the other diagonal)
# scale 1.7: item_display draws smaller than the in-hand view, so this matches it by eye.
# translation pulls the sprite back so its tip (1.21 from the centre at 1.7x) sits just ahead of the
# trident's position, and so sinks into the block it sticks in. Raise z (toward 0) to sink it deeper.
tag @s remove im.trident_vis_new
scoreboard players operation @s im_tridentId = #next im_tridentId
data modify entity @s item set from entity @e[type=minecraft:trident,tag=im.trident_new,limit=1] item
data merge entity @s {item_display:"none",teleport_duration:1,transformation:{left_rotation:[0.65328f,0.2706f,-0.2706f,0.65328f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,-0.675f],scale:[1.7f,1.7f,1.7f]}}

# First heading, before follow can measure one: the trident's own rotation. Projectiles store
# yaw/pitch mirrored (yaw = atan2(vx, vz), pitch positive when rising), hence the -0.01.
execute store result entity @s Rotation[0] float -0.01 run data get entity @e[type=minecraft:trident,tag=im.trident_new,limit=1] Rotation[0] 100
execute store result entity @s Rotation[1] float -0.01 run data get entity @e[type=minecraft:trident,tag=im.trident_new,limit=1] Rotation[1] 100
