-- Desktop (Z390 + RTX 2070). Not tracked by git: see .gitignore.

hl.monitor({
	output = "DP-3",
	mode = "2560x1440@400",
	position = "0x0",
	scale = 1,
})

-- Any other display: native mode, placed to the right, no mirroring.
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})
