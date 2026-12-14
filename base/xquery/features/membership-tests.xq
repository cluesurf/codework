xquery version "3.1";

declare function local:is-allowed-role($role as xs:string) as xs:boolean {
  $role = ("admin", "editor", "viewer")
};

(
  local:is-allowed-role("editor"),
  local:is-allowed-role("guest")
)
