# After a slot assignment or city count change: active flags, counts, sidebar, marker caches, config check
function mythcraft:locations/refresh
function mythcraft:respawn/init_counts
function mythcraft:setup/sidebar_rebuild
scoreboard players add #markerVer markerVer 1
function mythcraft:config/validate/run
