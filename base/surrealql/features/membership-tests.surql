DEFINE FUNCTION fn::is_allowed_role($role: string) -> bool {
  RETURN $role IN ["admin", "editor", "viewer"];
};

RETURN {
  editor: fn::is_allowed_role("editor"),
  guest: fn::is_allowed_role("guest"),
};
