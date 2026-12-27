module DigCt(
    input in1, 
    input in2, 
    input in3, 
    input in4, 
    input in5,
    input clk,
    output reg out1, 
    output reg out2, 
    output reg out3
    );

    reg d1, d2, d3, d4, d5;

    always @(posedge clk) begin
        out1 <= d2;
        out2 <= d3;
        out3 <= d5;
    end

    always @(*) begin
        d1 = ~(in1 | in2);
        d2 = ~(d1 & in3);
        d3 = ~(in2 & in3);
        d4 = in3 | (~in4);
        d5 = d4 | in5;
    end

endmodule