#import "Basic";

User :: struct {
    id:   int;
    name: string;
}

field_names :: ($T: Type) -> [] string {
    struct_type := cast(*Type_Info_Struct) type_info(T);
    names: [..] string;
    for struct_type.members array_add(*names, it.name);
    return names;
}

field_count :: ($T: Type) -> int {
    struct_type := cast(*Type_Info_Struct) type_info(T);
    return struct_type.members.count;
}

USER_FIELDS :: #run field_names(User);
USER_COUNT  :: #run field_count(User);

main :: () {
    print("fields=% count=%\n", USER_FIELDS, USER_COUNT);
}
