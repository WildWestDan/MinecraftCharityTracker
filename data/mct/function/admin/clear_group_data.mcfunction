# Clear any previous solo-mirrored data so group milestones start clean
data modify storage mct:global data set value {goal_mode: "campaign", campaign_goal: "Not Set", stretch_goal: "Not Set", milestones: []}
scoreboard players reset .Header mct_global
scoreboard players reset .Line1 mct_global
scoreboard players reset .Line2 mct_global
scoreboard players reset .Line3 mct_global
scoreboard players reset .Spacer2 mct_global
scoreboard players reset .Goal mct_global
scoreboard players reset .Spacer1 mct_global