scoreboard players operation oldz real = z real
scoreboard players operation oldz imag = z imag

$function fractal:equations/$(equation)

#escapes if |delta z|^2 is too large or too small
scoreboard players operation vel real = z real
scoreboard players operation vel real -= oldz real
scoreboard players operation vel real *= vel real
scoreboard players operation vel imag = z imag
scoreboard players operation vel imag -= oldz imag
scoreboard players operation vel imag *= vel imag
scoreboard players operation vel real += vel imag
scoreboard players operation minvel real < vel real
scoreboard players operation maxvel real > vel real
execute if score vel real > cutoff real run function fractal:final
execute if score vel real < stall real run function fractal:final_stall

#max iter
scoreboard players add iter int 1
execute if score iter int > iterlimit int run function fractal:final

#continue iter
execute if score brokeoff int matches 0 run function fractal:iter