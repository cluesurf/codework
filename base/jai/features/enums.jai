#import "Basic";

Traffic_Light :: enum {
    RED;
    YELLOW;
    GREEN;
}

next_light :: (light: Traffic_Light) -> Traffic_Light {
    #complete if light == {
        case .RED;    return .GREEN;
        case .GREEN;  return .YELLOW;
        case .YELLOW; return .RED;
    }
}

main :: () {
    print("% % %\n", next_light(.RED), next_light(.GREEN), next_light(.YELLOW));
}
