# Keep the milestone that was on top, or use the last one if the book is shorter now
scoreboard players set @s milestones 0
$execute store result score @s milestones run data get storage mct:players p$(id).sel
$execute store result score #ms_len mct_const run data get storage mct:players p$(id).milestones
scoreboard players remove #ms_len mct_const 1
execute if score @s milestones > #ms_len mct_const run scoreboard players operation @s milestones = #ms_len mct_const
execute if score @s milestones matches ..-1 run scoreboard players set @s milestones 0

# The trigger value is the milestone's position + 2
scoreboard players add @s milestones 2