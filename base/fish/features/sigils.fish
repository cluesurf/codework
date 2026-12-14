# Fish uses the $ sigil to expand both scalar and list variables
set -l count 2
set -l scores 10 20
set -l meta active=1
set -l total (math $count + (count $scores))
echo "total=$total meta=$meta"
