# Move to the next line of the page and put it in split.line1
data modify storage mct:temp split.raw set value ""
data modify storage mct:temp split.raw set from storage mct:temp split.rest
function mct:books/split_newline