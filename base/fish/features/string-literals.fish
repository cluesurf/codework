# Double quotes escape \" while unquoted \n appends a literal line feed
set -l greeting "Hello, \"world\""\n
printf "%s" $greeting
string match -rq '\n$' -- $greeting; and echo "ends with LF"
