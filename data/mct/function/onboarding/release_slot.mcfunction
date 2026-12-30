# Solo Mode only: the whole total belongs to this fundraiser, so clear it and their goals from the Global Display
$execute if score #slot_$(id) mct_slots matches 1 if score #is_group_mode mct_const matches 0 run scoreboard players set #group_cents mct_const 0
$execute if score #slot_$(id) mct_slots matches 1 if score #is_group_mode mct_const matches 0 run function mct:admin/clear_group_data
$execute if score #slot_$(id) mct_slots matches 1 if score #is_group_mode mct_const matches 0 run scoreboard players set #hide_global mct_const 1
$execute if score #slot_$(id) mct_slots matches 1 if score #is_group_mode mct_const matches 0 run scoreboard objectives setdisplay sidebar

$scoreboard players set #slot_$(id) mct_slots 0
$data remove storage mct:players p$(id)
$scoreboard players reset .Line1 mct_p$(id)
$scoreboard players reset .Line2 mct_p$(id)
$scoreboard players reset .Line3 mct_p$(id)
$scoreboard players display name .PersonalTotal mct_p$(id) [{"text":"Personal:       ","color":"aqua"},{"text":"$0.00","color":"green","bold":true}]
$scoreboard players reset .Header mct_p$(id)
$scoreboard players reset .Spacer1 mct_p$(id)
$scoreboard players reset .Spacer2 mct_p$(id)
$scoreboard players reset .Goal mct_p$(id)
$scoreboard players reset .ServerTotal mct_p$(id)
$scoreboard objectives modify mct_p$(id) displayname {"text":"FUNDRAISING","color":"yellow","bold":true}
data remove storage mct:global solo_labels