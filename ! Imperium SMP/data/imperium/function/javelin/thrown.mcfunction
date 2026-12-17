# Thrown-trident models. The resource pack makes the hardcoded thrown-trident texture
# (entity/trident/trident.png) transparent, so EVERY thrown trident (players, Drowned, /summon) is
# drawn by an item_display of its own item instead: a Diamond Javelin shows the javelin, a vanilla
# trident the vanilla trident. Each trident is checked once, the tick after it appears.
execute as @e[type=minecraft:trident,tag=!im.trident_checked] at @s run function imperium:javelin/check
