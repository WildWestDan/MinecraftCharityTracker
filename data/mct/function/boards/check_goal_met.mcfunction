# No stretch goal set: once the total reaches the campaign goal, label it "Goal Met!"
$data modify storage mct:temp num.raw set from storage mct:players p$(id).campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #gm_goal mct_const = #parsed_num mct_const

$execute store result score #gm_raised mct_const run data get storage mct:players p$(id).cents
scoreboard players operation #gm_raised mct_const /= #100 mct_const

execute if score #gm_goal mct_const matches 1.. if score #gm_raised mct_const >= #gm_goal mct_const run data modify storage mct:temp goal_fmt.label set value "Goal Met!"