#0
execute if score power int matches 0 run scoreboard players set z real 1
execute if score power int matches 0 run scoreboard players set z imag 0
execute if score power int matches 0 run return 0
#positive
scoreboard players operation x real = z real
scoreboard players operation x imag = z imag
execute if score power int matches 1.. run function fractal:pwr_p
execute if score power int matches 1.. run return 0
#negative
scoreboard players operation power int *= -1 int
function fractal:pwr_p
scoreboard players operation x real = z real
scoreboard players operation x imag = z imag
scoreboard players set z real 1
scoreboard players set z imag 0
function fractal:divd
execute if score z real > cutoff real run function fractal:final_stall
execute if score z imag > cutoff real run function fractal:final_stall
execute if score z real < ncutoff real run function fractal:final_stall
execute if score z imag < ncutoff real run function fractal:final_stall