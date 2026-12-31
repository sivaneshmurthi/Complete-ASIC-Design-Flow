module SHIFT_UNIT
#( parameter IN_DATA_WIDTH = 16, OUT_DATA_WIDTH = 17
)(
    input wire clk,
    input wire rst,
    input wire signed [IN_DATA_WIDTH-1:0] A,
    input wire signed [IN_DATA_WIDTH-1:0] B,
    input wire [1:0] ALU_FUN,
    input wire SHIFT_Enable,
    output reg signed [OUT_DATA_WIDTH-1:0] SHIFT_OUT,
    output reg SHIFT_Flag
);

reg [OUT_DATA_WIDTH-1:0] SHIFT_OUT_comb;
reg SHIFT_Flag_comb;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        SHIFT_OUT <= 'b0;
        SHIFT_Flag <= 'b0;
    end else begin
        SHIFT_OUT <= SHIFT_OUT_comb;
        SHIFT_Flag <= SHIFT_Flag_comb;
    end
end

always @(*) begin
    SHIFT_OUT_comb = 1'b0 ;
    SHIFT_Flag_comb = 1'b0 ;
    if(SHIFT_Enable)
    case(ALU_FUN)
        2'b00: begin
            SHIFT_OUT_comb = A >> 1; // Right shift
            SHIFT_Flag_comb = 1'b1; // Underflow flag
        end
        2'b01: begin
            SHIFT_OUT_comb = A << 1; // Left shift
            SHIFT_Flag_comb = 1'b1; // Overflow flag
        end
        2'b10: begin
            SHIFT_OUT_comb = B >> 1;
            SHIFT_Flag_comb = 1'b1; // Underflow flag
        end
        2'b11: begin
            SHIFT_OUT_comb = B << 1;
            SHIFT_Flag_comb = 1'b1; // Overflow flag
        end
    endcase
    else
    begin
        SHIFT_OUT_comb = 'b0;
        SHIFT_Flag_comb = 1'b0; // No operation
    end
end
endmodule