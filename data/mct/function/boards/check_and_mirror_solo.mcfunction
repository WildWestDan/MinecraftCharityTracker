$execute unless score #slot_$(id) mct_slots matches 1 run return 0

# Copy solo player's milestones & goal into global storage and render onto mct_global
$data modify storage mct:global data.milestones set from storage mct:players p$(id).milestones
$data modify storage mct:global data.campaign_goal set from storage mct:players p$(id).campaign_goal
$data modify storage mct:global data.stretch_goal set from storage mct:players p$(id).stretch_goal
$data modify storage mct:global data.goal_mode set from storage mct:players p$(id).goal_mode

data remove storage mct:global solo_labels
$data modify storage mct:global solo_labels set from storage mct:players p$(id).labels

# Render onto mct_global, starting from the milestone the player chose (200 = first)
scoreboard players set @s mct_admin 0
$execute store result score @s mct_admin run data get storage mct:players p$(id).sel
scoreboard players add @s mct_admin 200
function mct:admin/select_group_milestone
scoreboard players reset @s mct_admin