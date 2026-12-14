dsp onePole = _ : (+ ~ *(0.5));

let impulse: [Float] = [1.0, 0.0, 0.0, 0.0];
let response: [Float] = eval_dsp(onePole, impulse);
// response == [1.0, 0.5, 0.25, 0.125]
