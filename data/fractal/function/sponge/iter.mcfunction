scoreboard players operation temp int = spsize int
scoreboard players remove temp int 1
execute store result storage fractal:clone sizex int 1 run scoreboard players get temp int
execute store result storage fractal:clone sizey int 1 run scoreboard players get temp int
execute store result storage fractal:clone sizez int 1 run scoreboard players get temp int

scoreboard players set x int 0
scoreboard players operation max int = scaleup int
function fractal:sponge/x

scoreboard players operation spsize int *= scaleup int