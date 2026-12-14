# Formatted deterministically with: fish_indent < file.fish
function greet --argument-names name
    echo "Hello, $name!"
end

greet "Ada"
