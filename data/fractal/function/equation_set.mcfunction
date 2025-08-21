scoreboard players set functionfound int 0
$execute store result score functionfound int run function fractal:equations/$(file)
$execute if score functionfound int matches 0 run me didn't find datapacks/fractal/data/function/equations/$(file).mcfunction make sure the file is there and reload the game.
execute if score functionfound int matches 0 run return fail
$data modify storage fractal:iter equation set value $(file)
$me selected $(file)
bossbar remove minecraft:equation
$bossbar add equation "$(file)"
execute if score functionfound int matches 1 run bossbar set minecraft:equation players @a