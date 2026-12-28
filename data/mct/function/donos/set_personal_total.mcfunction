# Only for Split players with a color
execute unless entity @s[tag=mct_active] run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Claim a color first to set a personal total.","color":"white"}]
execute unless score @s mct_server_optin matches 1 run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Turn on Split Totals to set your personal total.","color":"white"}]

# Look up the current personal and on-server totals
execute store result storage mct:temp dono.id int 1 run scoreboard players get @s mct_player
function mct:donos/fetch_personal_cents with storage mct:temp dono
function mct:donos/fetch_server_cents with storage mct:temp dono

# Guards: can't go below the on-server total, and nothing to do if it already matches
execute if score @s mct_dono_set < #cur_s_cents mct_const run return run tellraw @s [{"text":"<MCT> ","color":"red"},{"text":"Your personal total can't be less than your on-server total!","color":"white"}]
execute if score @s mct_dono_set = #cur_p_cents mct_const run return run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Your personal total is already that amount.","color":"white"}]

# Difference between the new total and the current one, applied as Just My Total
scoreboard players set #dono_location mct_const 2
scoreboard players operation #set_diff mct_const = @s mct_dono_set
scoreboard players operation #set_diff mct_const -= #cur_p_cents mct_const

# Higher: add the difference and stop
execute if score #set_diff mct_const matches 1.. run scoreboard players operation @s mct_dono_add = #set_diff mct_const
execute if score #set_diff mct_const matches 1.. run return run function mct:donos/dono_add

# Lower: subtract the difference
scoreboard players set @s mct_dono_remove 0
scoreboard players operation @s mct_dono_remove -= #set_diff mct_const
function mct:donos/dono_remove