set -l expr "6 * 7"
set -l result (eval "math '$expr'")
echo $result
