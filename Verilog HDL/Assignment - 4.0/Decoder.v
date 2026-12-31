module Decoder (
    input wire [0:1] IN,
    output reg [0:3] OUT
);

always @(*) begin
    OUT = 4'b0000;
    case (IN)
        2'b00: OUT = 4'b0001;
        2'b01: OUT = 4'b0010;
        2'b10: OUT = 4'b0100;
        2'b11: OUT = 4'b1000;
    endcase
end
endmodule

