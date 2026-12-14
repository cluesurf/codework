let
  allowedRoles = [ "admin" "editor" "viewer" ];
  roleSet = { admin = true; editor = true; viewer = true; };
  isAllowedRole = role: builtins.elem role allowedRoles;
in
assert isAllowedRole "editor" == true;
assert isAllowedRole "guest" == false;
assert roleSet ? editor == true;
assert roleSet ? guest == false;
{
  inherit isAllowedRole;
  editor = isAllowedRole "editor";
  guest = isAllowedRole "guest";
}
