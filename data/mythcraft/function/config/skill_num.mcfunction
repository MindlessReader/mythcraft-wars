# Set mythcraft:temp skillNum (1-4) for $(skill); the skill dialogs build adminNav ids from it
data modify storage mythcraft:nav skillNums set value {Attack:1,Defense:2,Magic:3,Special:4}
$data modify storage mythcraft:temp skillNum set from storage mythcraft:nav skillNums.$(skill)
