scoreboard players operation result real = z real
scoreboard players operation result real *= z real
scoreboard players operation temp real = z imag
scoreboard players operation temp real *= z imag
scoreboard players operation result real -= temp real

scoreboard players operation result imag = z real
scoreboard players operation result imag *= z imag
scoreboard players operation result imag += result imag

scoreboard players operation z real = result real
scoreboard players operation z imag = result imag

scoreboard players operation z real /= precision int
scoreboard players operation z imag /= precision int