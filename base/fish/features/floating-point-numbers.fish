function circle_area --argument-names radius
    math --scale=15 "3.141592653589793 * $radius * $radius"
end

circle_area 2.5
# Fish math reports division-by-zero errors cleanly; inf/nan are checked via status
math "1.0 / 0.0" 2>/dev/null; or echo "Infinity (division by zero)"
math "0.0 / 0.0" 2>/dev/null; or echo "NaN (indeterminate)"
