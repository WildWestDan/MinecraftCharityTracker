# Solo fundraiser: show their own total. Otherwise: show the group total
scoreboard players operation #show_cents mct_const = #group_cents mct_const
execute if score #is_group_mode mct_const matches 0 if score #prev_active_count mct_const matches 1 run scoreboard players operation #show_cents mct_const = #solo_cents mct_const

scoreboard players operation #g_dol mct_const = #show_cents mct_const
scoreboard players operation #g_cnt mct_const = #show_cents mct_const
scoreboard players operation #g_dol mct_const /= #100 mct_const
scoreboard players operation #g_cnt mct_const %= #100 mct_const

execute store result storage mct:temp gd.dol int 1 run scoreboard players get #g_dol mct_const
execute store result storage mct:temp gd.cnt int 1 run scoreboard players get #g_cnt mct_const
data modify storage mct:temp gd.pad set value ""
execute if score #g_cnt mct_const matches 0..9 run data modify storage mct:temp gd.pad set value "0"

# Heading: default first, then the custom one if set
data modify storage mct:temp gd.l_total set value "Group Total"
execute if score #is_group_mode mct_const matches 0 run data modify storage mct:temp gd.l_total set value "Current Total"
execute if score #is_group_mode mct_const matches 0 run data modify storage mct:temp gd.l_total set from storage mct:global solo_labels.personal
execute if score #is_group_mode mct_const matches 1 run data modify storage mct:temp gd.l_total set from storage mct:global labels.total

# Write to Global Board
function mct:donos/write_global_line with storage mct:temp gd

# Loop through all 16 Personal Boards
scoreboard players set #g_idx mct_const 0
function mct:donos/group_board_loop
function mct:admin/update_group_goal