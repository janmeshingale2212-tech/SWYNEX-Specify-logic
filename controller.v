// out is 1 only when reset is off, enable is on and both inputs are 1
module controller (
    input  wire clk,
    input  wire reset,     // synchronous, active high
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  out
);
    always @(posedge clk) begin
        if (reset)
            out <= 1'b0;
        else
            out <= enable & input_a & input_b;
    end
endmodule
