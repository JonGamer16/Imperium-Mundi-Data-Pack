# SMP load. Idempotent; creates only what the SMP pack's own functions use.

# Thrown-trident models (javelin/*). Links each thrown trident to its display (same number on
# both); #next is the counter, #id / #found are scratch.
scoreboard objectives add im_tridentId dummy

# One-time cleanup from the first version (2026-11-29): its throw counter and riding displays.
scoreboard objectives remove im_tridentThrow
kill @e[type=minecraft:item_display,tag=im.javelin_vis]
