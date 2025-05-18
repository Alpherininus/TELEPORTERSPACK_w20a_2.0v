# [] setspawn
execute as @a[gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:red_wool if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=false] run tag @s add setspawnA
execute as @a[gamemode=!spectator] at @s if block ~ ~-2 ~ minecraft:iron_block if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=false] run tag @s add setspawnA

execute as @a[gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:blue_wool if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=false] run tag @s add setspawnB
execute as @a[gamemode=!spectator] at @s if block ~ ~-2 ~ minecraft:iron_block if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=false] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=false] run tag @s add setspawnB

execute as @a[scores={sneak=1}] at @s[tag=setspawnA] run summon armor_stand ~ ~-1 ~ {UUID:[I;0,0,0,1],ShowArms:0b,DisabledSlots:63,Invisible:1b,NoBasePlate:1b,Tags:["spawnA"],CustomName:[{text:"-[ Point B ]-",color:green}],CustomNameVisible:1b,NoGravity:1b,Marker:1b}
execute as @a[scores={sneak=1}] at @s[tag=setspawnB] run summon armor_stand ~ ~-1 ~ {UUID:[I;0,0,0,2],ShowArms:0b,DisabledSlots:63,Invisible:1b,NoBasePlate:1b,Tags:["spawnB"],CustomName:[{text:"-[ Point A ]-",color:green}],CustomNameVisible:1b,NoGravity:1b,Marker:1b}

# [] weitere armorstands
execute as @a[tag=setspawnA] at @s if entity @e[tag=spawnA] run particle minecraft:crit ~ ~1.5 ~ 1 1 1 1 3 normal
execute as @a[tag=setspawnB] at @s if entity @e[tag=spawnB] run particle minecraft:crit ~ ~1.5 ~ 1 1 1 1 3 normal

# [] remove points
execute as @a[scores={click=..1}] if entity @e[tag=spawnA] at @s[tag=setspawnA] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:item_model="tele:point_remover"] run dialog show @s tele:tele_red_options
execute as @a[scores={click=..1}] if entity @e[tag=spawnB] at @s[tag=setspawnB] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:item_model="tele:point_remover"] run dialog show @s tele:tele_blue_options

execute as @a[scores={click=..1}] unless entity @e[tag=spawnA] at @s[tag=setspawnA] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:item_model="tele:point_remover"] run particle minecraft:angry_villager ~ ~1.5 ~ 1 1 1 1 3 force
execute as @a[scores={click=..1}] unless entity @e[tag=spawnB] at @s[tag=setspawnB] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:item_model="tele:point_remover"] run particle minecraft:angry_villager ~ ~1.5 ~ 1 1 1 1 3 force
execute as @a[scores={click=..1}] unless entity @e[tag=spawnA] at @s[tag=setspawnA] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick run particle minecraft:angry_villager ~ ~1.5 ~ 1 1 1 1 3 force
execute as @a[scores={click=..1}] unless entity @e[tag=spawnB] at @s[tag=setspawnB] if items entity @s weapon.mainhand minecraft:carrot_on_a_stick run particle minecraft:angry_villager ~ ~1.5 ~ 1 1 1 1 3 force

scoreboard players reset @a[scores={sneak=1..}] sneak
scoreboard players reset @a[scores={click=1..}] click

tag @a remove setspawnA
tag @a remove setspawnB

# [] trigger
execute at @a[scores={killPointA=1..}] run function tele:trigger/apoint
execute at @a[scores={killPointB=1..}] run function tele:trigger/bpoint
execute at @a[scores={pointremover=1..}] run function tele:trigger/givepointremover

scoreboard players reset @a[scores={killPointA=1..}] killPointA
scoreboard players reset @a[scores={killPointB=1..}] killPointB
scoreboard players reset @a[scores={pointremover=1..}] pointremover

scoreboard players enable @a killPointA
scoreboard players enable @a killPointB
scoreboard players enable @a pointremover

# [] teleporter on
execute as @a[gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:blue_wool if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=true] run tag @s add teleA
execute as @a[gamemode=!spectator] at @s if block ~ ~-2 ~ minecraft:iron_block if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=true] run tag @s add teleA

execute as @a[gamemode=!spectator] at @s if block ~ ~-1 ~ minecraft:red_wool if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=true] run tag @s add teleB
execute as @a[gamemode=!spectator] at @s if block ~ ~-2 ~ minecraft:iron_block if block ~-1 ~-1 ~-1 minecraft:iron_block if block ~-1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~-1 minecraft:iron_block if block ~1 ~-1 ~1 minecraft:iron_block if block ~1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~-1 ~-1 ~ minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~1 minecraft:redstone_lamp[lit=true] if block ~ ~-1 ~-1 minecraft:redstone_lamp[lit=true] run tag @s add teleB

# [] armorstands sind nicht da.
execute as @a[tag=teleA] at @s unless entity @e[tag=spawnA] run particle minecraft:angry_villager ~ ~1.5 ~ 1 1 1 1 3 force
execute as @a[tag=teleB] at @s unless entity @e[tag=spawnB] run particle minecraft:angry_villager ~ ~1.5 ~ 1 1 1 1 3 force

# [] teleport
execute as @a[tag=teleB] at @e[tag=spawnB] run teleport ~ ~6.5 ~1.2
execute as @a[tag=teleA] at @e[tag=spawnA] run teleport ~1.2 ~6.5 ~

tag @a remove teleA
tag @a remove teleB

