# Old chat link: others have joined since, so stay in Group Mode
execute if score #prev_active_count mct_const matches 2.. run return run tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"There's more than one fundraiser now, so Group Mode stays on.","color":"white"}]

# Count this as a new solo fundraiser, so the Global Display starts out hidden
scoreboard players set #prev_active_count mct_const 0
scoreboard players set #group_locked mct_const 0
function mct:boards/sync_solo_mode
tellraw @s [{"text":"<MCT> ","color":"aqua"},{"text":"Unlocked Group Mode and switched to Solo Mode.","color":"white"}]