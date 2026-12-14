function is_allowed_role --argument-names role
    if contains -- $role admin editor viewer
        echo "true"
    else
        echo "false"
    end
end

is_allowed_role "editor"
is_allowed_role "guest"
