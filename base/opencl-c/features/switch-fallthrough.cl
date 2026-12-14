enum Role { ROLE_ADMIN, ROLE_EDITOR, ROLE_VIEWER };

static int permissions(enum Role role, __constant char **out) {
    int count = 0;
    switch (role) {
        case ROLE_ADMIN:
            out[count++] = "delete";
            // fall through
        case ROLE_EDITOR:
            out[count++] = "write";
            // fall through
        case ROLE_VIEWER:
            out[count++] = "read";
            break;
    }
    return count;
}

__kernel void switch_fallthrough_demo(__global int *out_counts) {
    if (get_global_id(0) == 0) {
        __constant char *admin_perms[3];
        __constant char *viewer_perms[3];
        out_counts[0] = permissions(ROLE_ADMIN, admin_perms);
        out_counts[1] = permissions(ROLE_VIEWER, viewer_perms);
    }
}
