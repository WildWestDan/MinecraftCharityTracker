# Only check if a stretch goal is actually set
$execute if data storage mct:players p$(id){stretch_goal:"Not Set"} run return 0
$execute if data storage mct:players p$(id){stretch_goal:""} run return 0
$execute if data storage mct:players p$(id){stretch_goal:" "} run return 0

# Parse selected milestone amount -> #ms_val
$data modify storage mct:temp num.raw set from storage mct:players p$(id).milestones[$(idx)].amt
function mct:milestones/parse_dollar
scoreboard players operation #ms_val mct_const = #parsed_num mct_const

# Parse campaign goal -> #cg_val
$data modify storage mct:temp num.raw set from storage mct:players p$(id).campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #cg_val mct_const = #parsed_num mct_const

# Total raised in whole dollars -> #raised_dol
$execute store result score #raised_dol mct_const run data get storage mct:players p$(id).cents
scoreboard players operation #raised_dol mct_const /= #100 mct_const

# Milestone is past the goal, or the goal is already reached -> stretch; otherwise -> campaign
$execute if score #ms_val mct_const > #cg_val mct_const run data modify storage mct:players p$(id).goal_mode set value "stretch"
$execute if score #cg_val mct_const matches 1.. if score #raised_dol mct_const >= #cg_val mct_const run data modify storage mct:players p$(id).goal_mode set value "stretch"
$execute if score #ms_val mct_const < #cg_val mct_const if score #raised_dol mct_const < #cg_val mct_const run data modify storage mct:players p$(id).goal_mode set value "campaign"