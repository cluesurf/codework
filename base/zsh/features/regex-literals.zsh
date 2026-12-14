semver='^[0-9]+\.[0-9]+\.[0-9]+$'

[[ "1.4.2" =~ $semver ]] && print -r -- "1.4.2 -> true" || print -r -- "1.4.2 -> false"
[[ "v1.4" =~ $semver ]] && print -r -- "v1.4 -> true" || print -r -- "v1.4 -> false"
