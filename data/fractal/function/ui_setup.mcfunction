scoreboard players reset @s lobby

#cubic buttons in world
summon interaction ~1 ~ ~5 {CustomName:"render as mandelbrot",Tags:["fractal","render_mandelbrot"],height:2,width:2,response:1}
scoreboard players set @e[type=interaction,tag=fractal,distance=..6] int 99
summon block_display ~1 ~ ~5 {CustomName:"red button",Tags:["fractal","render_button"],block_state:{"Name":"minecraft:red_stained_glass"},transformation:[1f,0f,0f,-0.5f,0f,1f,0f,0f,0f,0f,1f,-0.5f,0f,0f,0f,0.5f]}
#summon interaction ~-1 ~ ~5 {CustomName:"render as julia",Tags:["fractal","render_julia"],height:2,width:2,response:1}
#summon interaction ~ ~2 ~5 {CustomName:"render as newton (polynomial only)",Tags:["fractal","render_newton"],height:2,width:2,response:1}

#button in chat
#tellraw @a {"text":"button","color":"#02FF00","clickEvent":{"action":"run_command","value":"/trigger chatclick set 1"}}

execute as @a if function fractal:trigger run tellraw @s [{"text":"to set a function, use ","color":"gray"}, {"text":"/function fractal:equation_set {file:\"","color":"green","obfuscated":false}, {"text":"mandelbrot","obfuscated":true,"color":"green"}, {"text":"\"}","obfuscated":false,"color":"green"}, {"text":" use one of the defaults \"mandelbrot\", \"perpendicular_mandelbrot\", \"celtic_mandelbrot\", \"tricorn\", or import an equation file.","obfuscated":false,"color":"gray"}]