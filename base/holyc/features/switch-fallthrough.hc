U0 Permissions(U8 *role, U8 *out)
{
  I64 level = 3;
  if (!StrCmp(role, "admin")) level = 0;
  else if (!StrCmp(role, "editor")) level = 1;
  else if (!StrCmp(role, "viewer")) level = 2;
  switch (level) {
    case 0: StrCat(out, "delete ");
    case 1: StrCat(out, "write ");
    case 2: StrCat(out, "read"); break;
    default: break;
  }
}

U8 perms[64] = "";
Permissions("admin", perms);
"%s\n", perms;
