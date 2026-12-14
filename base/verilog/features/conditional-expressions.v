module temperature_tier (
    input  wire signed [15:0] temp,
    output wire [31:0]        tier
);
    assign tier = (temp >= 16'sd30) ? "hot" :
                  (temp >= 16'sd15) ? "mild" :
                                      "cold";
endmodule
