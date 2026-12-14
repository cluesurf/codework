// Host C embedding via libiovmall (<IoState.h>):
// IoState *state = IoState_new();
// IoState_init(state);
// IoObject *result = IoState_doCString_(state, "6 * 7");
// int value = IoNumber_asInt(result);
// IoState_free(state);

hostRunScript := method(source,
    sandbox := Lobby clone
    sandbox doString(source)
)

hostRunScript("6 * 7") println // 42
