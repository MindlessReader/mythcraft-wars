# Params: $(verb), $(tail); label + name from mythcraft:temp countMsg
$data modify storage mythcraft:temp countMsg.verb set value "$(verb)"
$data modify storage mythcraft:temp countMsg.tail set value "$(tail)"
function mythcraft:locations/count_msg_do with storage mythcraft:temp countMsg
