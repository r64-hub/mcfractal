me z
scoreboard players operation offsetz int = spsize int
scoreboard players operation offsetz int *= z int
execute store result storage fractal:clone offsetz int 1 run scoreboard players get offsetz int
execute store result storage fractal:coords z int 1 run scoreboard players get z int

function fractal:sponge/final with storage fractal:coords
scoreboard players add z int 1
execute if score z int < max int run function fractal:sponge/z