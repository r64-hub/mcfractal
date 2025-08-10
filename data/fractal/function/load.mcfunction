scoreboard objectives add real dummy "real"
scoreboard objectives add imag dummy "imag"
scoreboard objectives add int dummy "int"

scoreboard objectives add lobby trigger "lobby"

scoreboard players set 4 int 4
scoreboard players set -1 int -1
scoreboard players set x int 0

execute unless score size int matches 16.. run scoreboard players set size int 128
execute unless score iterlimit int matches 8.. run scoreboard players set iterlimit int 35
execute unless score precision int matches 100.. run scoreboard players set precision int 100
execute unless score stallratio real matches 10000.. run scoreboard players set stallratio real 10000

scoreboard players operation cutoff real = precision int
scoreboard players operation cutoff real *= precision int
scoreboard players operation cutoff real *= 4 int
scoreboard players operation cutoff real *= 4 int
scoreboard players operation ncutoff real = cutoff real
scoreboard players operation ncutoff real *= -1 int

scoreboard players operation stall real = precision int
scoreboard players operation stall real *= precision int
scoreboard players operation stall real /= stallratio real


gamerule maxCommandChainLength 2000000000

scoreboard players set p int 2
scoreboard players set q int 3

scoreboard objectives add chatclick trigger "chatclick"