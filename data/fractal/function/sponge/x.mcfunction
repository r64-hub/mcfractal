me x
scoreboard players operation offsetx int = spsize int
scoreboard players operation offsetx int *= x int
execute store result storage fractal:clone offsetx int 1 run scoreboard players get offsetx int
execute store result storage fractal:coords x int 1 run scoreboard players get x int

scoreboard players set y int 0
function fractal:sponge/y
scoreboard players add x int 1
execute if score x int < max int run function fractal:sponge/x