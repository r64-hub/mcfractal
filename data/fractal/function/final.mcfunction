execute if score iter int matches 0..1 run setblock ~ ~ ~ white_concrete
execute if score iter int matches 2..4 run setblock ~ ~ ~ light_gray_concrete
execute if score iter int matches 5..10 run setblock ~ ~ ~ stone
execute if score iter int matches 11..34 run setblock ~ ~ ~ gray_concrete
execute if score iter int matches 35.. run setblock ~ ~ ~ black_concrete
setblock ~ ~1 ~ air
scoreboard players set brokeoff int 1