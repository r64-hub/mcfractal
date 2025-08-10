scoreboard players set z int 0
execute store result storage fractal:coords y int 1 run scoreboard players get y int
function fractal:sponge/setmapz
scoreboard players add y int 1
execute if score y int < max int run function fractal:sponge/setmapy