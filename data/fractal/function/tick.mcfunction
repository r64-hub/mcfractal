#interaction cube buttons
scoreboard players remove @e[type=interaction,tag=fractal,scores={int=1..}] int 1
execute as @e[type=interaction,tag=fractal,tag=render_mandelbrot,nbt={interaction:{}},scores={int=..1}] run scoreboard players set @s int 100
execute as @e[type=interaction,tag=fractal,tag=render_mandelbrot,nbt={interaction:{}},scores={int=100}] at @s run function fractal:render_mandelbrot
execute as @e[type=interaction,tag=fractal,nbt={interaction:{}}] run data remove entity @s interaction

#chat buttons
execute as @a[scores={chatclick=1..}] run me clicked!*
scoreboard players enable @a chatclick
scoreboard players set @a chatclick 0