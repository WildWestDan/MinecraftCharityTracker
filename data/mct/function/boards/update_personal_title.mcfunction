$data modify storage mct:temp title set value {obj:"mct_p$(id)",text:"FUNDRAISING"}
$data modify storage mct:temp title.text set from storage mct:players p$(id).labels.title
function mct:boards/write_title with storage mct:temp title