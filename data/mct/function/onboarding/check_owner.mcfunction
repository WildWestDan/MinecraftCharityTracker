# No saved color number (e.g. the tracker was reset while they were offline)
execute unless score @s mct_player matches 1..16 run return run function mct:onboarding/lost_color

execute store result storage mct:temp owner.id int 1 run scoreboard players get @s mct_player
function mct:onboarding/compare_epoch with storage mct:temp owner