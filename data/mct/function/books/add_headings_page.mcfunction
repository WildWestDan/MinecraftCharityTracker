# Defaults first, then this player's own headings on top
data modify storage mct:temp head set value {title:"FUNDRAISING",personal:"Personal Total",server:"On Server",goal:"Campaign Goal"}
$data modify storage mct:temp head merge from storage mct:players p$(id).labels
function mct:books/write_headings_page with storage mct:temp head