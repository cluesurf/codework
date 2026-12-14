set -l elements 10 20 30 40 50
# Fish lists are 1-indexed, so middle items [20, 30, 40] are 2..4
set -l middle $elements[2..4]
math (string join " + " -- $middle)
