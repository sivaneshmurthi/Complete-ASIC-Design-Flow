module ARITHMETIC_UNIT 
#( parameter IN_DATA_WIDTH = 16, OUT_DATA_WIDTH = 32
)(
    input wire clk,
    input wire rst,
    input wire signed [IN_DATA_WIDTH-1:0] A,
    input wire signed [IN_DATA_WIDTH-1:0] B,
    input wire [1:0] ALU_FUN,
    input wire Arith_Enable,
    output reg signed [OUT_DATA_WIDTH-1:0] Arith_OUT,
    output reg Arith_Flag
);

reg [OUT_DATA_WIDTH-1:0] Arith_OUT_comb;
reg Arith_Flag_comb;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        Arith_OUT <= 0;
        Arith_Flag <= 0;
    end else begin
        Arith_OUT <= Arith_OUT_comb;
        Arith_Flag <= Arith_Flag_comb;
    end
end

always @(*) begin
    if(Arith_Enable)
    case(ALU_FUN)
        2'b00: begin
            Arith_OUT_comb = A + B;
            Arith_Flag_comb = 1'b1; // Overflow flag
        end
        2'b01: begin
            Arith_OUT_comb = A - B;
            Arith_Flag_comb = 1'b1; // Underflow flag
        end
        2'b10: begin
            Arith_OUT_comb = A * B;
            Arith_Flag_comb = 1'b1; // Overflow flag
        end
        2'b11: begin
            if (B != 0) begin
                Arith_OUT_comb = A / B;
                Arith_Flag_comb = 1'b1; // No overflow for division
            end else begin
                Arith_OUT_comb = 0;
                Arith_Flag_comb = 1'b1; // Division by zero flag
            end
        end
    endcase
    else
    begin
        Arith_OUT_comb = 0;
        Arith_Flag_comb = 1'b0;
    end
end

endmodule