module encoder_8to3 (
    input  wire [7:0] in,   // 8 input lines
    output reg  [2:0] out   // 3 output lines
);
    always @(*) begin
        case (in)
            8'b0000_0001: out = 3'b000;  // Input 0
            8'b0000_0010: out = 3'b001;  // Input 1
            8'b0000_0100: out = 3'b010;  // Input 2
            8'b0000_1000: out = 3'b011;  // Input 3
            8'b0001_0000: out = 3'b100;  // Input 4
            8'b0010_0000: out = 3'b101;  // Input 5
            8'b0100_0000: out = 3'b110;  // Input 6
            8'b1000_0000: out = 3'b111;  // Input 7
            default:        out = 3'bxxx;  // Invalid input
        endcase
    end
endmodule
