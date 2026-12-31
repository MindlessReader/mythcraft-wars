# Returns 1 if $(name) can be used inside quoted command arguments and chat text.
# A name with a " or \ breaks the macro, so the function fails before reaching the return.
$data modify storage mythcraft:temp _nameTest set value {text:"$(name)"}
return 1
