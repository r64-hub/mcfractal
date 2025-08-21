function fractal:get_c

forceload add ~ ~
scoreboard players operation z real = c real
scoreboard players operation z imag = c imag
scoreboard players set iter int 0
scoreboard players set brokeoff int 0
function fractal:iter with storage fractal:iter