define function circle-area (radius :: <double-float>) => (area :: <double-float>)
  3.141592653589793d0 * radius * radius
end function;

let area = circle-area(2.5d0);             // 19.634954084936208d0
let pos-inf = $double-float-positive-infinity;
let not-a-number = pos-inf - pos-inf;      // NaN
let nan-self-neq = (not-a-number ~= not-a-number); // #t
