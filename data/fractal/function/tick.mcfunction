#interaction cube buttons
scoreboard players remove @e[type=interaction,tag=fractal,scores={int=1..}] int 1
execute as @e[type=interaction,tag=fractal,tag=render_mandelbrot,nbt={interaction:{}},scores={int=..1}] run scoreboard players set @s int 100
execute as @e[type=interaction,tag=fractal,tag=render_mandelbrot,nbt={interaction:{}},scores={int=100}] at @s run function fractal:render_mandelbrot
execute as @e[type=interaction,tag=fractal,nbt={interaction:{}}] run data remove entity @s interaction

#chat buttons
execute as @a[scores={chatclick=1..}] run me clicked!*
scoreboard players enable @a chatclick
scoreboard players set @a chatclick 0

execute as @a[tag=void] at @s run fill ~-50 ~-1 ~-50 ~50 ~-1 ~50 air replace bedrock
execute as @a[tag=void] at @s run fill ~-50 ~-1 ~-50 ~50 ~-1 ~50 air replace stone

execute as @a[scores={lobby=1}] at @s run function fractal:sponge/ui_setup
execute as @a[scores={lobby=2}] at @s run function fractal:ui_setup
execute as @a if function fractal:trigger run tellraw @s [{"text":"to start, use ","color":"gray"}, {"text":"/trigger lobby set ","color":"green","obfuscated":false}, {"text":"0","obfuscated":true,"color":"green"}, {"text":" 1 for mandelbrot, 2 for clone based. you don't need allow cheats ","obfuscated":false,"color":"gray"}]

scoreboard players operation cube_x int = scaleup int
scoreboard players operation cube_y int = scaleup int
scoreboard players operation cube_z int = scaleup int
execute as @e[type=block_display,tag=fractal,tag=map_highlighter] at @s run function fractal:cube_highlight