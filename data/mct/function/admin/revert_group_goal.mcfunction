# Solo Mode copies the goal setting from the fundraiser, so leave it alone
execute if score #is_group_mode mct_const matches 0 run return 0

execute unless data storage mct:global data{goal_mode:"stretch"} run return 0

# Group goal in cents
data modify storage mct:temp num.raw set from storage mct:global data.campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_cents mct_const = #parsed_num mct_const
scoreboard players operation #cg_cents mct_const *= #100 mct_const
execute if score #cg_cents mct_const matches ..0 run return 0

# Stop unless the total was at or above the goal and is now below it
scoreboard players operation #prev_g_cents mct_const = #group_cents mct_const
scoreboard players operation #prev_g_cents mct_const += @s mct_dono_remove
execute if score #prev_g_cents mct_const < #cg_cents mct_const run return 0
execute if score #group_cents mct_const >= #cg_cents mct_const run return 0

data modify storage mct:global data.goal_mode set value "campaign"
function mct:admin/update_group_goal