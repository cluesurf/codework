# Puppet variables are single-assignment within a given scope
$answer = 42
$consistent = ($answer == 42)

# Attempting `$answer = 99` here fails compilation with Cannot reassign variable
notice("answer=${answer}, consistent=${consistent}")
