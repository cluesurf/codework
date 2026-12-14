#!/bin/sh
# <<- strips leading tab characters while preserving space indentation.

poem=$(cat <<-'EOF'
	first
	  second
	EOF
)

printf '%s\n' "$poem"
