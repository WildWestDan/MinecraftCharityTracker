$team empty mct_p$(id)
$execute as @a[scores={mct_player=$(id)}] run tag @s remove mct_active
$execute as @a[scores={mct_player=$(id)}] run tag @s remove mct_global_view
$execute as @a[scores={mct_player=$(id)}] run scoreboard players reset @s mct_last_amt
$execute as @a[scores={mct_player=$(id)}] run scoreboard players reset @s mct_last_grp
$execute as @a[scores={mct_player=$(id)}] run scoreboard players reset @s mct_player