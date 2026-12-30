$data modify storage mct:players p$(id).campaign_goal set from storage mct:temp split.line1
$data modify storage mct:players p$(id).stretch_goal set from storage mct:temp split.line2
$execute if data storage mct:temp split{line2:""} run data modify storage mct:players p$(id).stretch_goal set value "Not Set"
$execute if data storage mct:temp split{line2:" "} run data modify storage mct:players p$(id).stretch_goal set value "Not Set"

# Start from the campaign goal, then switch to stretch below if it's already reached
$data modify storage mct:players p$(id).goal_mode set value "campaign"

function mct:boards/check_personal_dono_goal with storage mct:temp book