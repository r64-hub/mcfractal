scoreboard players reset @s lobby
fill ~-5 ~ ~-5 ~5 ~2 ~5 air
fill ~-5 ~-1 ~-5 ~5 ~-1 ~5 blue_concrete
fill ~-5 ~-1 ~-2 ~5 ~-1 ~-2 white_concrete
fill ~-5 ~-1 ~2 ~5 ~-1 ~2 white_concrete
fill ~-2 ~-1 ~-5 ~-2 ~-1 ~5 white_concrete
fill ~2 ~-1 ~-5 ~2 ~-1 ~5 white_concrete
execute rotated ~ 0 run tp @s ^ ^ ^3
execute align xyz run summon block_display ~-1 ~-0 ~-1 {CustomName:"map_highlighter",Tags:["fractal","map_highlighter"]}

setblock ~ ~ ~-5 command_block{Command:"execute if score scaleup int matches 3.. run scoreboard players remove scaleup int 1",auto:0b,TrackOutput:0b} replace
setblock ~ ~ ~-4 stone_button[facing=south,face=wall]
setblock ~-2 ~ ~-5 command_block{Command:"scoreboard players add scaleup int 1",auto:0b,TrackOutput:0b} replace
setblock ~-2 ~ ~-4 stone_button[facing=south,face=wall]
setblock ~-4 ~ ~-5 command_block{Command:"scoreboard players set scaleup int 2",auto:0b,TrackOutput:0b} replace
setblock ~-4 ~ ~-4 stone_button[facing=south,face=wall]

setblock ~-1 ~1 ~4 command_block{Command:"execute positioned ~7 32 ~2 run fill ~ ~ ~ ~ ~ ~ stone replace air",auto:0b,TrackOutput:0b} replace
setblock ~-1 ~ ~4 command_block{Command:"scoreboard players set spsize int 1",auto:0b,TrackOutput:0b} replace
setblock ~-1 ~ ~5 command_block{Command:"execute at @e[tag=fractal,tag=map_highlighter,limit=1,sort=nearest] run function fractal:sponge/setmap",auto:0b,TrackOutput:0b} replace
setblock ~1 ~ ~4 command_block{Command:"execute positioned ~5 1 ~2 run function fractal:sponge/iter",auto:0b,TrackOutput:0b} replace

setblock ~ ~ ~4 repeater[facing=west,delay=4]
setblock ~-1 ~ ~3 stone_button[facing=north,face=wall]
setblock ~1 ~ ~3 stone_button[facing=north,face=wall]