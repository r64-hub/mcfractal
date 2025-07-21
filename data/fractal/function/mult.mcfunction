scoreboard players operation result real = z real
scoreboard players operation result real *= x real
scoreboard players operation temp real = z imag
scoreboard players operation temp real *= x imag

scoreboard players operation result real -= temp real

scoreboard players operation result imag = z real
scoreboard players operation result imag *= x imag
scoreboard players operation temp imag = x real
scoreboard players operation temp imag *= z imag

scoreboard players operation result imag += temp imag

scoreboard players operation result real /= precision int
scoreboard players operation result imag /= precision int
scoreboard players operation z real = result real
scoreboard players operation z imag = result imag