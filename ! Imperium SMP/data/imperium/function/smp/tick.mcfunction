# SMP tick. With no thrown tridents loaded: two type-filtered entity selectors.
function imperium:javelin/thrown
# Gated on displays, not tridents: every tracked trident has a display, and the tick after the last
# trident is picked up, its display still needs the loop to remove it. Called from tick (not
# scheduled) so it picks tridents up again whenever their chunk reloads.
execute if entity @e[type=minecraft:item_display,tag=im.trident_vis,limit=1] run function imperium:javelin/loop
