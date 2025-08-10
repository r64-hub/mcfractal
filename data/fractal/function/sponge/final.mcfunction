$execute store result score doplace int run data get storage fractal:map $(x)_$(y)_$(z) 1
execute if score doplace int matches 1 run function fractal:clone with storage fractal:clone