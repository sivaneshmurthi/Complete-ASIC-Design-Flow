module CMP_UNIT
#( parameter IN_DATA_WIDTH = 16, OUT_DATA_WIDTH = 2
)(
    input wire clk,
    input wire rst,
    input wire signed [IN_DATA_WIDTH-1:0] A,
    input wire signed [IN_DATA_WIDTH-1:0] B,
    input wire [1:0] ALU_FUN,
    input wire CMP_Enable,
    output reg signed [OUT_DATA_WIDTH-1:0] CMP_OUT,
    output reg CMP_Flag
);

reg [OUT_DATA_WIDTH-1:0] CMP_OUT_comb;
reg CMP_Flag_comb;

always @(posedge clk or negedge rst) begin
    if (!rst) begin
        CMP_OUT <= 'b0;
        CMP_Flag <= 'b0;
    end else begin
        CMP_OUT <= CMP_OUT_comb;
        CMP_Flag <= CMP_Flag_comb;
    end
end
always @(*) 
begin
    CMP_OUT_comb = 1'b0 ;
    CMP_Flag_comb = 1'b0 ;
    if(CMP_Enable)
    case(ALU_FUN)
        2'b00: begin
            CMP_OUT_comb = 'b0;
            CMP_Flag_comb = 1'b1; // Clear operation
        end
        2'b01: begin
            CMP_OUT_comb = ( A == B) ? 'b1 : 'b0; // Equality check
            CMP_Flag_comb = 1'b1; // No overflow for equality check
        end
        2'b10: begin
            CMP_OUT_comb = ( A > B) ? 'b10 : 'b0; // Greater than check
            CMP_Flag_comb = 1'b1; // No overflow for greater than check
        end
        2'b11: begin
            CMP_OUT_comb = ( A < B) ? 'b11 : 'b0; // Less than check
            CMP_Flag_comb = 1'b1; // No overflow for less than check
        end
    endcase
    else
    begin
        CMP_OUT_comb = 'b0;
        CMP_Flag_comb = 1'b0; // No operation
    end
end
endmodule