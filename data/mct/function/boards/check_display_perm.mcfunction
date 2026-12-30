# Who can show or hide the Global Display for everyone:
# the solo fundraiser, an admin, or the last player to give up a color
scoreboard players set #can_show mct_const 0
execute if score #is_group_mode mct_const matches 0 if entity @s[tag=mct_active] run scoreboard players set #can_show mct_const 1
execute if entity @s[tag=mct_grant_group_config] run scoreboard players set #can_show mct_const 1
execute if entity @s[tag=mct_last_color] run scoreboard players set #can_show mct_const 1
tag @s remove mct_last_color