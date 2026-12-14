typedef enum { Red, Yellow, Green } TrafficLight deriving (Bits, Eq);

function TrafficLight nextLight(TrafficLight light);
    case (light)
        Red:    return Green;
        Green:  return Yellow;
        Yellow: return Red;
    endcase
endfunction
