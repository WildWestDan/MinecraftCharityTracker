# No stretch goal set: once the total reaches the goal, label it "Goal Met!"
data modify storage mct:temp num.raw set from storage mct:global data.campaign_goal
function mct:milestones/parse_dollar
scoreboard players operation #gm_goal mct_const = #parsed_num mct_const

scoreboard players operation #gm_raised mct_const = #show_cents mct_const
scoreboard players operation #gm_raised mct_const /= #100 mct_const

execute if score #gm_goal mct_const matches 1.. if score #gm_raised mct_const >= #gm_goal mct_const run data modify storage mct:temp ggoal.label set value "Goal Met!"