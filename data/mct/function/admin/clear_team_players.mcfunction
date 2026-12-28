# Record this free, so an offline owner loses the color when they return
scoreboard players add #free_epoch mct_slots 1
$scoreboard players operation #freed_$(id) mct_slots = #free_epoch mct_slots

$team empty mct_p$(id)
$execute as @a[scores={mct_player=$(id)}] run tag @s remove mct_active
$execute as @a[scores={mct_player=$(id)}] run tag @s remove mct_global_view
$execute as @a[scores={mct_player=$(id)}] run scoreboard players reset @s mct_last_amt
$execute as @a[scores={mct_player=$(id)}] run scoreboard players reset @s mct_last_grp
$execute as @a[scores={mct_player=$(id)}] run scoreboard players reset @s mct_player