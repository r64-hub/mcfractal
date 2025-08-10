execute store result storage fractal:coords z int 1 run scoreboard players get z int
function fractal:sponge/setmapfinal with storage fractal:coords
scoreboard players add z int 1
execute if score z int < max int run function fractal:sponge/setmapz