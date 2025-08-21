#rabs(z^2)+c

#z=z^2
scoreboard players operation x real = z real
scoreboard players operation x imag = z imag
scoreboard players set power int 2
function fractal:pwr

#z = rabs(z)
execute if score z real matches ..0 run scoreboard players operation z real *= -1 int

#z=z+c
scoreboard players operation z real += c real
scoreboard players operation z imag += c imag

return 1