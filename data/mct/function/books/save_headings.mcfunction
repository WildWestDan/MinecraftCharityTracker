# Start from the defaults, then save only the lines that were filled in
$data remove storage mct:players p$(id).labels

# Line 2: main heading
function mct:books/next_line
$execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} run data modify storage mct:players p$(id).labels.title set from storage mct:temp split.line1

# Line 3: personal total (the default text is skipped so Solo Mode can still say "Current Total")
function mct:books/next_line
$execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} unless data storage mct:temp split{line1:"Personal Total"} run data modify storage mct:players p$(id).labels.personal set from storage mct:temp split.line1

# Line 4: on-server total
function mct:books/next_line
$execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} run data modify storage mct:players p$(id).labels.server set from storage mct:temp split.line1

# Line 5: campaign goal
function mct:books/next_line
$execute unless data storage mct:temp split{line1:""} unless data storage mct:temp split{line1:" "} run data modify storage mct:players p$(id).labels.goal set from storage mct:temp split.line1