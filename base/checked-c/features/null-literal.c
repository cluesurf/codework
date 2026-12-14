#include <stdchecked.h>
#include <stdio.h>

nt_array_ptr<const char> display_name(nt_array_ptr<const char> nickname) _Checked {
    if (nickname == NULL) {
        return "guest";
    }
    return nickname;
}

int main(void) {
    nt_array_ptr<const char> nickname = NULL;
    printf("%s %s\n", display_name(nickname), display_name("ada"));
    return 0;
}
