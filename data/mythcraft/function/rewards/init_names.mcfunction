# Initialize reward display name lookup storage
# Called on load to populate mythcraft:rewards with ID → display name mappings

# Item rewards
data modify storage mythcraft:rewards golden_apple set value "Enchanted Golden Apple"
data modify storage mythcraft:rewards ender_pearls set value "5 Ender Pearls"
data modify storage mythcraft:rewards wind_charges set value "5 Wind Charges"
data modify storage mythcraft:rewards strength_powder set value "Blaze Powder of Strength II"
data modify storage mythcraft:rewards harming_potions set value "3 Potions of Harming II"
data modify storage mythcraft:rewards trident set value "Sharpness V Trident"
data modify storage mythcraft:rewards invis_kelp set value "5 Invisibility Kelp"
data modify storage mythcraft:rewards wind_arrows set value "20 Wind-Charged Arrows"
data modify storage mythcraft:rewards levitation_arrows set value "5 Levitation Arrows"
data modify storage mythcraft:rewards poison_potions set value "3 Poison Splash Potions"
data modify storage mythcraft:rewards regen_tear set value "Ghast Tear of Regeneration"

# Buff rewards
data modify storage mythcraft:rewards buff_resistance set value "Resistance (5:00)"
data modify storage mythcraft:rewards buff_speed set value "Speed (5:00)"
data modify storage mythcraft:rewards buff_health_boost set value "Health Boost II (5:00)"
data modify storage mythcraft:rewards buff_strength set value "Strength (5:00)"

# City buff names for the menu tooltip and capture messages (no duration: they last while the city is owned)
data modify storage mythcraft:rewards cityBuffNames.buff_resistance set value "Resistance"
data modify storage mythcraft:rewards cityBuffNames.buff_speed set value "Speed"
data modify storage mythcraft:rewards cityBuffNames.buff_health_boost set value "Health Boost II"
data modify storage mythcraft:rewards cityBuffNames.buff_strength set value "Strength"

# Equipment rewards
data modify storage mythcraft:rewards nourishing_bread set value "64 Nourishing Bread"
