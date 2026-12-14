% Test set membership directly with the native `in` operator.
enum Role = { Admin, Editor, Viewer, Guest };

set of Role: allowed_roles = { Admin, Editor, Viewer };

function bool: is_allowed_role(Role: role) =
  role in allowed_roles;

bool: editor_allowed = is_allowed_role(Editor);
bool: guest_allowed = is_allowed_role(Guest);

constraint assert(editor_allowed /\ not guest_allowed, "membership check failed");

solve satisfy;
output [
  "is_allowed_role(Editor) = ", show(editor_allowed), "\n",
  "is_allowed_role(Guest) = ", show(guest_allowed), "\n"
];
