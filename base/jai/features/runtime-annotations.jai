#import "Basic";
#import "String";

Route_Handler :: #type () -> string;

Endpoints :: struct {
    health_check: Route_Handler @Route(/health);
}

get_route_path :: ($T: Type, member_name: string) -> string {
    struct_type := cast(*Type_Info_Struct) type_info(T);
    for member: struct_type.members {
        if member.name != member_name continue;
        for note: member.notes {
            if begins_with(note, "Route(") && ends_with(note, ")") {
                return slice(note, 6, note.count - 7);
            }
        }
    }
    return "";
}

main :: () {
    print("%\n", get_route_path(Endpoints, "health_check"));
}
