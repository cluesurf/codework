# Reformat ISO date 2026-12-13 into 12/13/2026 using three capture groups
s/^\([0-9]\{4\}\)-\([0-9]\{2\}\)-\([0-9]\{2\}\)$/\2\/\3\/\1/
