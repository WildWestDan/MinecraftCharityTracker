# Keep the group milestone that was on top, or use the last one if the book is shorter now
scoreboard players set @s mct_admin 0
execute store result score @s mct_admin run data get storage mct:global data.sel
execute store result score #ms_len mct_const run data get storage mct:global data.milestones
scoreboard players remove #ms_len mct_const 1
execute if score @s mct_admin > #ms_len mct_const run scoreboard players operation @s mct_admin = #ms_len mct_const
execute if score @s mct_admin matches ..-1 run scoreboard players set @s mct_admin 0

# The trigger value is the milestone's position + 200
scoreboard players add @s mct_admin 200