class SignalController extends Object;

enum TrafficLight {
    TL_Red,
    TL_Yellow,
    TL_Green
};

function TrafficLight NextLight(TrafficLight Light) {
    switch (Light) {
        case TL_Red:    return TL_Green;
        case TL_Green:  return TL_Yellow;
        default:        return TL_Red;
    }
}
