enum { ROLE_ADMIN = 0, ROLE_EDITOR = 1, ROLE_VIEWER = 2 };
/*@ assigns \nothing;
  @ ensures role == ROLE_ADMIN ==> \result == 7;
  @ ensures role == ROLE_EDITOR ==> \result == 3;
  @ ensures role == ROLE_VIEWER ==> \result == 1;
  @*/
int permissions(int role) {
  int mask = 0;
  switch (role) {
    case ROLE_ADMIN:  mask |= 4;
    case ROLE_EDITOR: mask |= 2;
    case ROLE_VIEWER: mask |= 1; break;
    default: break;
  }
  return mask;
}
