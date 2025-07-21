#A=z^p
scoreboard players operation power int = p int
function fractal:pwr_p
scoreboard players operation a real = z real
scoreboard players operation a imag = z imag

#B=1/A
scoreboard players operation x real = z real
scoreboard players operation x imag = z imag
scoreboard players operation z real = precision int
scoreboard players set z imag 0
function fractal:divd
scoreboard players operation b real = z real
scoreboard players operation b imag = z imag

#z=A|q| + B|p|
scoreboard players operation a real *= q real
scoreboard players operation a imag *= q real
scoreboard players operation b real *= p real
scoreboard players operation b imag *= p real
scoreboard players operation z real = a real
scoreboard players operation z real -= b real
scoreboard players operation z imag = a imag
scoreboard players operation z imag -= b imag

# Multiply by c
scoreboard players operation x real = c real
scoreboard players operation x imag = c imag
function fractal:mult

# Divide by |p|+|q|
scoreboard players operation pq int = absp int
scoreboard players operation pq int = absq int
scoreboard players operation z real /= pq int
scoreboard players operation z imag /= pq int
