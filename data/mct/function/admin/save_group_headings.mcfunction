data remove storage mct:global labels

# Line 2: main heading
function mct:books/next_line
execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} run data modify storage mct:global labels.title set from storage mct:temp split.line1

# Line 3: group total
function mct:books/next_line
execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} run data modify storage mct:global labels.total set from storage mct:temp split.line1

# Line 4: group goal
function mct:books/next_line
execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} run data modify storage mct:global labels.goal set from storage mct:temp split.line1