module Assignment_3(
    input wire clk,
    input wire [15:0] op_A,
    input wire [15:0] op_B,
    input wire [3:0] alu_fun,
    output reg carry_flag,
    output reg arith_flag,
    output reg logic_flag,
    output reg cmp_flag,
    output reg shift_flag,
    output reg [15:0] alu_out
);

 reg [15:0] alu_out_comb;

 always @(posedge clk) begin
        alu_out <= alu_out_comb;
    end
    
    always @(*) begin
        arith_flag = 1'b0;
        logic_flag = 1'b0;
        cmp_flag = 1'b0;
        shift_flag = 1'b0;
        carry_flag = 1'b0;
        alu_out_comb = 16'd0;
        case (alu_fun)
            4'b0000: 
            begin
                {carry_flag, alu_out_comb} = op_A + op_B; // Addition
                arith_flag = 1'b1;
            end
            4'b0001: 
            begin
                {carry_flag, alu_out_comb} = op_A - op_B; // Subtraction
                arith_flag = 1'b1;
            end
            4'b0010: 
            begin
                alu_out_comb = op_A * op_B; // Multiplication
                arith_flag = 1'b1;
            end
            4'b0011: 
            begin
                alu_out_comb = op_A / op_B; // Division
                arith_flag = 1'b1;
            end
            4'b0100: 
            begin
                alu_out_comb = op_A & op_B; // Logic AND
                logic_flag = 1'b1;
            end
            4'b0101: 
            begin
                alu_out_comb = op_A | op_B; // Logic OR
                logic_flag = 1'b1;
            end
            4'b0110: 
            begin
                alu_out_comb = ~ (op_A & op_B); // Logic NAND
                logic_flag = 1'b1;
            end
            4'b0111: 
            begin
                alu_out_comb = ~ (op_A | op_B); // Logic NOR
                logic_flag = 1'b1;
            end
            4'b1000: 
            begin
                alu_out_comb = op_A ^ op_B; // Logic XOR
                logic_flag = 1'b1;
            end
            4'b1001: 
            begin
                alu_out_comb = ~ (op_A ^ op_B); // Logic XNOR
                logic_flag = 1'b1;
            end
            4'b1010: 
            begin
                alu_out_comb = (op_A == op_B) ? 16'd1 : 16'd0; // Equality check (1 if equal, 0 otherwise)
                cmp_flag = 1'b1;
            end
            4'b1011: 
            begin
                alu_out_comb = (op_A > op_B) ? 16'd2 : 16'd0; // Greater than check (1 if A > B, 0 otherwise)
                cmp_flag = 1'b1;
            end
            4'b1100: 
            begin
                alu_out_comb = (op_A < op_B) ? 16'd1 : 16'd0; // Less than check (1 if A < B, 0 otherwise)
                cmp_flag = 1'b1;
            end
            4'b1101: 
            begin
                alu_out_comb = op_A>>1;        // Logical Right Shift
                shift_flag = 1'b1;
            end
            4'b1110: 
            begin
                alu_out_comb = op_A<<1;        // Logical Left Shift
                shift_flag = 1'b1;
            end
            default: 
            begin
                carry_flag = 1'b0;
                arith_flag = 1'b0;
                logic_flag = 1'b0;
                cmp_flag = 1'b0;
                shift_flag = 1'b0;
                alu_out_comb = 16'd0;       // Default case
            end
            endcase
    end
endmodule