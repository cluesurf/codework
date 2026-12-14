vim9script

const isReady: bool = true
const hasError: bool = false
echo [isReady && !hasError, !isReady || hasError]
# In Vim9, assigning number 1 to a bool variable raises a type mismatch error
