#iabs(z^2)+c

#z = iabs(z)
execute if score z imag matches ..0 run scoreboard players operation z imag *= -1 int

#z=z^2
scoreboard players operation x real = z real
scoreboard players operation x imag = z imag
scoreboard players set power int 2
function fractal:pwr

#z=z+c
scoreboard players operation z real += c real
scoreboard players operation z imag += c imag

return 1