module LOGIC_UNIT
#( parameter IN_DATA_WIDTH = 16, OUT_DATA_WIDTH = 16
)(
    input wire clk,
    input wire rst,
    input wire signed [IN_DATA_WIDTH-1:0] A,
    input wire signed [IN_DATA_WIDTH-1:0] B,
    input wire [1:0] ALU_FUN,
    input wire LOGIC_Enable,
    output reg signed [OUT_DATA_WIDTH-1:0] LOGIC_OUT,
    output reg LOGIC_Flag
);

reg [OUT_DATA_WIDTH-1:0] LOGIC_OUT_comb;
reg LOGIC_Flag_comb;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        LOGIC_OUT <= 'b0;
        LOGIC_Flag <= 'b0;
    end else begin
        LOGIC_OUT <= LOGIC_OUT_comb;
        LOGIC_Flag <= LOGIC_Flag_comb;
    end
end

always @(*) begin
    LOGIC_OUT_comb = 1'b0 ;
    LOGIC_Flag_comb = 1'b0 ;
    if(LOGIC_Enable)
    case(ALU_FUN)
        2'b00: begin
            LOGIC_OUT_comb = A & B;
            LOGIC_Flag_comb = 1'b1; // No overflow for AND operation
        end
        2'b01: begin
            LOGIC_OUT_comb = A | B;
            LOGIC_Flag_comb = 1'b1; // No overflow for OR operation
        end
        2'b10: begin
            LOGIC_OUT_comb = ~(A & B);
            LOGIC_Flag_comb = 1'b1; // No overflow for NAND operation
        end
        2'b11: begin
            LOGIC_OUT_comb = ~(A | B);
            LOGIC_Flag_comb = 1'b1; // No overflow for NOR operation
        end
    endcase
    else
    begin
        LOGIC_OUT_comb = 1'b0;
        LOGIC_Flag_comb = 1'b0; // No operation
    end
end
endmodule
