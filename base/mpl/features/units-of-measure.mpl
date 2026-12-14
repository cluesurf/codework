unit Meter;
unit Second;

let distance: Float<Meter> = 100.0<Meter>;
let elapsed: Float<Second> = 10.0<Second>;
let speed: Float<Meter/Second> = distance / elapsed; // 10.0<Meter/Second>
// let bad = 5.0<Meter> + 2.0<Second>; // compile error: incompatible units
