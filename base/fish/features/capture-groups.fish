set -l iso "2026-12-13"
string match -rq '^(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})$' -- $iso
echo "$month/$day/$year"
