# On: say so, then turn it off and stop
execute if score #elhc mct_elhc matches 1 run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"ELHC Mode Disabled.","color":"white"}]
execute if score #elhc mct_elhc matches 1 run return run scoreboard players reset #elhc mct_elhc

# Only gets here if it was off
scoreboard players set #elhc mct_elhc 1
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"ELHC Mode Active.","color":"white"}]