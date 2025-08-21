execute if score spsize int matches 1 run fill ~ ~ ~ ~ ~ ~ stone replace air

scoreboard players operation temp int = spsize int
scoreboard players remove temp int 1
execute store result storage fractal:clone sizex int 1 run scoreboard players get temp int
execute store result storage fractal:clone sizey int 1 run scoreboard players get temp int
execute store result storage fractal:clone sizez int 1 run scoreboard players get temp int

scoreboard players set x int 0
scoreboard players operation max int = scaleup int
function fractal:sponge/x

execute store result score origin_included int run data get storage fractal:map 0_0_0 1

execute if score origin_included int matches 0 run function fractal:sponge/delete_origin with storage fractal:clone

scoreboard players operation spsize int *= scaleup int