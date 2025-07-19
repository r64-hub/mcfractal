#z2
function fractal:mult
#+c
scoreboard players operation z real += c real
scoreboard players operation z imag += c imag

#|z|>2
scoreboard players operation rad int = z real
scoreboard players operation rad int *= z real
scoreboard players operation rad imag = z imag
scoreboard players operation rad imag *= z imag
scoreboard players operation rad int += rad imag
execute if score rad int matches 40000.. run function fractal:final

#max iter
scoreboard players add iter int 1
execute if score iter int > iterlimit int run function fractal:final

#continue iter
execute if score iter int <= iterlimit int if score rad int matches 0..39999 run function fractal:iter