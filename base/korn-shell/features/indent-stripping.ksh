#!/usr/bin/env ksh
poem=$(cat <<-POEM
	first
	  second
	POEM
)
print -r -- "$poem"
