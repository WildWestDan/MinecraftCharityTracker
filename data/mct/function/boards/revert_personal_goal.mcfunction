$execute unless data storage mct:players p$(id){goal_mode:"stretch"} run return 0

# Campaign goal in cents
$data modify storage mct:temp num.raw set from storage mct:players p$(id).campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_cents mct_const = #parsed_num mct_const
scoreboard players operation #cg_cents mct_const *= #100 mct_const
execute if score #cg_cents mct_const matches ..0 run return 0

# Stop unless the total was at or above the goal and is now below it
execute if score #cur_p_cents mct_const < #cg_cents mct_const run return 0
$execute store result score #now_p_cents mct_const run data get storage mct:players p$(id).cents
execute if score #now_p_cents mct_const >= #cg_cents mct_const run return 0

$data modify storage mct:players p$(id).goal_mode set value "campaign"
function mct:boards/update_personal_goal with storage mct:temp dono
execute if score #is_group_mode mct_const matches 0 run function mct:boards/mirror_solo_to_global