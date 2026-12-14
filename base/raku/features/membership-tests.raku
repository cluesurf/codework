sub isAllowedRole(Str $role --> Bool) {
    $role (elem) <admin editor viewer>
}

say isAllowedRole('editor');
say isAllowedRole('guest');
