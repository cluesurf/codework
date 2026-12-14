proc isAllowedRole {role} {
    return [expr {$role in {admin editor viewer}}]
}

puts [isAllowedRole "editor"]
puts [isAllowedRole "guest"]
