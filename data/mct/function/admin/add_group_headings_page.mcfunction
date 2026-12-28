data modify storage mct:temp head set value {title:"FUNDRAISING",total:"Group Total",goal:"Group Goal"}
data modify storage mct:temp head merge from storage mct:global labels
function mct:admin/write_group_headings_page with storage mct:temp head