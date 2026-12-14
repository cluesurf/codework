isoDate="2026-12-13"
if [[ $isoDate =~ '^([0-9]{4})-([0-9]{2})-([0-9]{2})$' ]]; then
  print -r -- "${match[2]}/${match[3]}/${match[1]}"
fi
