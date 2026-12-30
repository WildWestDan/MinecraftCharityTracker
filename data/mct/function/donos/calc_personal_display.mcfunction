$execute store result score #p_cents mct_const run data get storage mct:players p$(id).cents
# In Solo Mode, the Global Display shows this total too
execute if score #is_group_mode mct_const matches 0 run scoreboard players operation #solo_cents mct_const = #p_cents mct_const

scoreboard players operation #p_dol mct_const = #p_cents mct_const
scoreboard players operation #p_cnt mct_const = #p_cents mct_const
scoreboard players operation #p_dol mct_const /= #100 mct_const
scoreboard players operation #p_cnt mct_const %= #100 mct_const

execute store result storage mct:temp pd.dol int 1 run scoreboard players get #p_dol mct_const
execute store result storage mct:temp pd.cnt int 1 run scoreboard players get #p_cnt mct_const
data modify storage mct:temp pd.pad set value ""
execute if score #p_cnt mct_const matches 0..9 run data modify storage mct:temp pd.pad set value "0"

# On-server total (shown on the board in split mode only)
$execute store result score #s_cents mct_const run data get storage mct:players p$(id).server_cents
execute if score #s_cents mct_const matches ..-1 run scoreboard players set #s_cents mct_const 0
$execute store result score #pd_split mct_const run data get storage mct:players p$(id).split
scoreboard players operation #s_dol mct_const = #s_cents mct_const
scoreboard players operation #s_cnt mct_const = #s_cents mct_const
scoreboard players operation #s_dol mct_const /= #100 mct_const
scoreboard players operation #s_cnt mct_const %= #100 mct_const
execute store result storage mct:temp pd.sdol int 1 run scoreboard players get #s_dol mct_const
execute store result storage mct:temp pd.scnt int 1 run scoreboard players get #s_cnt mct_const
data modify storage mct:temp pd.spad set value ""
execute if score #s_cnt mct_const matches 0..9 run data modify storage mct:temp pd.spad set value "0"

# Headings: default first, then this player's own if they set one
data modify storage mct:temp pd.l_personal set value "Personal Total"
execute if score #is_group_mode mct_const matches 0 run data modify storage mct:temp pd.l_personal set value "Current Total"
$data modify storage mct:temp pd.l_personal set from storage mct:players p$(id).labels.personal
data modify storage mct:temp pd.l_server set value "On Server"
$data modify storage mct:temp pd.l_server set from storage mct:players p$(id).labels.server

function mct:donos/write_personal_display with storage mct:temp pd