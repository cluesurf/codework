// Named option-set style enum record (Dataverse Choices use identical dot syntax)
TrafficLight = {
    Red: "Red",
    Yellow: "Yellow",
    Green: "Green"
};

nextLight(light: Text): Text =
    Switch(
        light,
        TrafficLight.Red, TrafficLight.Green,
        TrafficLight.Green, TrafficLight.Yellow,
        TrafficLight.Yellow, TrafficLight.Red,
        Error({ Kind: ErrorKind.InvalidArgument, Message: "Unknown TrafficLight" })
    );

afterRed = nextLight(TrafficLight.Red);       // "Green"
afterGreen = nextLight(TrafficLight.Green);   // "Yellow"
afterYellow = nextLight(TrafficLight.Yellow); // "Red"
