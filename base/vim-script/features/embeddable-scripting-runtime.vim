vim9script

# Execute a self-contained Vim script snippet in an isolated Vim runtime instance
var output = system([
    'vim', '-Nu', 'NONE', '--not-a-term', '-es',
    '-c', 'vim9cmd echo 6 * 7',
    '-c', 'qall!',
])
echo str2nr(trim(output))
