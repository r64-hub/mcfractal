me y
scoreboard players operation offsety int = spsize int
scoreboard players operation offsety int *= y int
execute store result storage fractal:clone offsety int 1 run scoreboard players get offsety int
execute store result storage fractal:coords y int 1 run scoreboard players get y int

scoreboard players set z int 0
function fractal:sponge/z
scoreboard players add y int 1
execute if score y int < max int run function fractal:sponge/y