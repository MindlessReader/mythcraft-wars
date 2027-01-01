# The Twins raid boss spawn template
# Params: $(cityDisplayName)
# Spawns a paired giant skeleton and zombie (12 blocks tall) with shared health pool
$function mythcraft:raidboss/spawn/twin_skeleton {cityDisplayName:"$(cityDisplayName)"}
$function mythcraft:raidboss/spawn/twin_zombie {cityDisplayName:"$(cityDisplayName)"}

# Continue with post-spawn setup (reads HP from one twin — both have same max)
function mythcraft:raidboss/post_spawn
