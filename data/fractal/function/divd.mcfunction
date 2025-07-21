scoreboard players operation x imag *= -1 int
function fractal:mult

scoreboard players operation rad real = x real
scoreboard players operation rad real *= x real
scoreboard players operation rad imag = x imag
scoreboard players operation rad imag *= x imag
scoreboard players operation rad real += rad imag
scoreboard players operation rad real /= precision int
scoreboard players operation z real *= precision int
scoreboard players operation z imag *= precision int

scoreboard players operation z real /= rad real
scoreboard players operation z imag /= rad real