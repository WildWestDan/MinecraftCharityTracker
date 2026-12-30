scoreboard players set #group_locked mct_const 1
scoreboard players set #hide_global mct_const 0
scoreboard objectives setdisplay sidebar mct_global

function mct:admin/clear_group_data

# Refresh personal & group headers/totals
function mct:boards/sync_solo_mode

# Now run give_group_book (which sees #group_locked = 1 and gives the book)
function mct:admin/give_group_book