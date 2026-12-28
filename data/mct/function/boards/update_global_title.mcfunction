data modify storage mct:temp title set value {obj:"mct_global",text:"FUNDRAISING"}
execute if score #is_group_mode mct_const matches 0 run data modify storage mct:temp title.text set from storage mct:global solo_labels.title
execute if score #is_group_mode mct_const matches 1 run data modify storage mct:temp title.text set from storage mct:global labels.title
function mct:boards/write_title with storage mct:temp title