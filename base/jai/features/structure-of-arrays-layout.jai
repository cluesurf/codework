#import "Basic";

Particle :: struct {
    x:    float32;
    y:    float32;
    mass: float32;
}

SOA :: struct (T: Type, N: s64) {
    #insert -> string {
        builder: String_Builder;
        struct_type := cast(*Type_Info_Struct) type_info(T);
        for struct_type.members {
            print_to_builder(*builder, "%: [%] type_of(T.%);\n", it.name, N, it.name);
        }
        return builder_to_string(*builder);
    }
}

operator [] :: (soa: SOA(Particle, 4), index: s64) -> Particle {
    return .{ x = soa.x[index], y = soa.y[index], mass = soa.mass[index] };
}

main :: () {
    particles := SOA(Particle, 4).{
        x = float32.[1, 2, 3, 4], y = float32.[0, 0, 0, 0], mass = float32.[1, 1, 1, 1],
    };
    for * particles.x {
        <<it += 10;
    }
    print("particle[2].x=% x=%\n", particles[2].x, particles.x);
}
