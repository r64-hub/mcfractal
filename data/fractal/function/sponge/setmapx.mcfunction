scoreboard players set y int 0
execute store result storage fractal:coords x int 1 run scoreboard players get x int
function fractal:sponge/setmapy
scoreboard players add x int 1
execute if score x int < max int run function fractal:sponge/setmapx