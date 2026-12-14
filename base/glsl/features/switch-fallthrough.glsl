#version 460 core

const int PERM_READ = 1;
const int PERM_WRITE = 2;
const int PERM_DELETE = 4;

int permissions(int role) {
    int mask = 0;
    switch (role) {
        case 2: // admin falls through to editor and viewer
            mask |= PERM_DELETE;
        case 1: // editor falls through to viewer
            mask |= PERM_WRITE;
        case 0: // viewer
            mask |= PERM_READ;
            break;
        default:
            break;
    }
    return mask;
}
