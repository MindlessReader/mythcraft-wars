# Place a city on the sidebar: the score holder is the city ID (display names can contain spaces,
# which score holders can't), and the visible text is set as the holder's display name
# Parameters: $(cityId), $(displayScore)
$scoreboard players set $(cityId) display $(displayScore)
$function mythcraft:setup/sidebar_name {cityId:$(cityId)}
