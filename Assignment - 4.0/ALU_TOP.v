module ALU_TOP #(
    parameter OP_DATA_WIDTH = 16, 
    Arith_OUT_WIDTH = OP_DATA_WIDTH + OP_DATA_WIDTH, 
    Logic_OUT_WIDTH = OP_DATA_WIDTH,
    Shift_OUT_WIDTH = OP_DATA_WIDTH + 1,
    CMP_OUT_WIDTH = 2

) (
    input wire clk,
    input wire rst,
    input wire signed [15:0] A,
    input wire signed [15:0] B,
    input wire [3:0] ALU_FUN,
    output wire signed [Logic_OUT_WIDTH-1:0] LOGIC_OUT,
    output wire LOGIC_Flag,
    output wire signed [Arith_OUT_WIDTH-1:0] Arith_OUT,
    output wire Arith_Flag,
    output wire signed [Shift_OUT_WIDTH-1:0] Shift_OUT,
    output wire Shift_Flag,
    output wire signed [CMP_OUT_WIDTH-1:0] CMP_OUT,
    output wire CMP_Flag
);

wire CMP_enable;
wire Shift_enable;
wire Logic_enable;
wire Arith_enable;

Decoder U0 (
    .IN(ALU_FUN[3:2]),
    .OUT({Shift_enable, CMP_enable, Logic_enable, Arith_enable})
);

ARITHMETIC_UNIT #(
    .IN_DATA_WIDTH(OP_DATA_WIDTH), 
    .OUT_DATA_WIDTH(Arith_OUT_WIDTH)
) U0_ARITHMETIC_UNIT (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .clk(clk),
    .rst(rst),
    .Arith_Enable(Arith_enable),
    .Arith_OUT(Arith_OUT),
    .Arith_Flag(Arith_Flag)
);

LOGIC_UNIT #(
    .IN_DATA_WIDTH(OP_DATA_WIDTH), 
    .OUT_DATA_WIDTH(Logic_OUT_WIDTH)
) U0_LOGIC_UNIT (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .clk(clk),
    .rst(rst),
    .LOGIC_Enable(Logic_enable),
    .LOGIC_OUT(LOGIC_OUT),
    .LOGIC_Flag(LOGIC_Flag)
);

SHIFT_UNIT #(
    .IN_DATA_WIDTH(OP_DATA_WIDTH), 
    .OUT_DATA_WIDTH(Shift_OUT_WIDTH)
) U0_SHIFT_UNIT (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .clk(clk),
    .rst(rst),
    .SHIFT_Enable(Shift_enable),
    .SHIFT_OUT(Shift_OUT),
    .SHIFT_Flag(Shift_Flag)
);

CMP_UNIT #(
    .IN_DATA_WIDTH(OP_DATA_WIDTH),
    .OUT_DATA_WIDTH(CMP_OUT_WIDTH)
) U0_CMP_UNIT (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .clk(clk),
    .rst(rst),
    .CMP_Enable(CMP_enable),
    .CMP_OUT(CMP_OUT),
    .CMP_Flag(CMP_Flag)
);

endmodule