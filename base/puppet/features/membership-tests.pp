function is_allowed_role(String $role) >> Boolean {
  $role in ['admin', 'editor', 'viewer']
}

$ok     = is_allowed_role('editor')
$denied = is_allowed_role('guest')
