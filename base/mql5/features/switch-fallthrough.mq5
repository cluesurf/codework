enum Role { ROLE_ADMIN, ROLE_EDITOR, ROLE_VIEWER };

string Permissions(Role role) {
   string grants = "";
   switch (role) {
      case ROLE_ADMIN:
         grants += "delete,";
      case ROLE_EDITOR:
         grants += "write,";
      case ROLE_VIEWER:
         grants += "read";
         break;
   }
   return grants;
}

void OnStart() {
   Print(Permissions(ROLE_ADMIN));
}
