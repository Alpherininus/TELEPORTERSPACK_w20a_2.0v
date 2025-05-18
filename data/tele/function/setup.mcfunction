tellraw @a {"text":"INFO || Datapack is succly loaded.","color":"green"}
execute as @a[gamemode=!spectator] at @s unless entity @e[tag=spawnA] run tellraw @a {"text":"WARN || armorstand with tag 'spawnA' not found!","color":"red"}
execute as @a[gamemode=!spectator] at @s unless entity @e[tag=spawnB] run tellraw @a {"text":"WARN || armorstand with tag 'spawnB' not found!","color":"red"}

execute as @a[gamemode=!spectator] at @s if entity @e[tag=spawnA] run tellraw @a {"text":"INFO || armorstand with tag 'spawnA' found! (Point B ACTIVE)","color":"gray"}
execute as @a[gamemode=!spectator] at @s if entity @e[tag=spawnB] run tellraw @a {"text":"INFO || armorstand with tag 'spawnB' found! (Point A ACTIVE)","color":"gray"}

scoreboard objectives add sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add click minecraft.used:minecraft.carrot_on_a_stick

scoreboard objectives add killPointA trigger
scoreboard objectives add killPointB trigger
scoreboard objectives add pointremover trigger