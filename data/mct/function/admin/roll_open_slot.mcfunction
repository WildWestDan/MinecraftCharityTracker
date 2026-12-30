execute store result score #rand_slot mct_const run random value 1..16
execute store result storage mct:temp roll.id int 1 run scoreboard players get #rand_slot mct_const
function mct:admin/check_roll_open with storage mct:temp roll

# Save White for last, since players without a color borrow it to hide the Global Display
execute if score #rand_slot mct_const matches 13 if score #active_count mct_const matches ..14 run scoreboard players set #found_open mct_const 0

execute if score #found_open mct_const matches 0 run function mct:admin/roll_open_slot