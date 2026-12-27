//time_unit = 1ns & time_precision = 1ps
`timescale 1ns/1ps

//testbench has no inputs or outputs

module Counter_tb();

    reg [3:0] in_tb;
    reg latch_tb;
    reg dec_tb;
    reg clock_tb;
    wire [3:0] Counter_tb; 
    wire zero_tb;

    // Counter uut (
    //     .in(in_tb), 
    //     .latch(latch_tb), 
    //     .dec(dec_tb), 
    //     .clk(clk_tb),
    //     .zero(zero_tb), 
    //     .counter(Counter_tb)
    // );

    // initial begin
    //     // Initialize Inputs
    //     in_tb = 0;
    //     latch_tb = 0;
    //     dec_tb = 0;
    //     clk_tb = 0;

    //     // Wait 100 ns for global reset to finish
    //     #100;
        
    //     // Add stimulus here
    //     in_tb = 1; latch_tb = 1; dec_tb = 0; clk_tb = 1; #10;
    //     clk_tb = 0; #10;
        
    //     in_tb = 1; latch_tb = 0; dec_tb = 1; clk_tb = 1; #10;
    //     clk_tb = 0; #10;

    //     in_tb = 0; latch_tb = 1; dec_tb = 0; clk_tb = 1; #10;
    //     clk_tb = 0; #10;

    //     in_tb = 1; latch_tb = 0; dec_tb = 1; clk_tb = 1; #10;
    //     clk_tb  = 0; #10;

    // end

    initial 
    begin
        $dumpfile("Counter.vcd");
        $dumpvars;
        clock_tb = 0;
        in_tb = 4'b1010; 
        latch_tb = 1'b0; 
        dec_tb = 1'b0;
        $display ("TEST CASE 1");
        #10;
        latch_tb = 1'b1;
        #10;
        if(Counter_tb == 4'b1010)
            $display ("TEST CASE 1 PASSED with counter value: %0h", Counter_tb);
        else
            $display ("TEST CASE 1 FAILED with counter value: %0h", Counter_tb);
        
        $display ("TEST CASE 2");
        latch_tb = 1'b1;
        dec_tb = 1'b1;
        #10;
        if(Counter_tb == 4'b1010)
            $display ("TEST CASE 2 PASSED with counter value: %0h", Counter_tb);
        else
            $display ("TEST CASE 2 FAILED with counter value: %0h", Counter_tb);

        $display ("TEST CASE 3");
        latch_tb = 1'b0;
        //dec_tb = 1'b0;
        #30;
        if(Counter_tb == 4'b0111)
            $display ("TEST CASE 3 PASSED with counter value: %0h", Counter_tb);
        else
            $display ("TEST CASE 3 FAILED with counter value: %0h", Counter_tb);

        $display ("TEST CASE 4");
        latch_tb = 1'b0;
        #80
        if(Counter_tb == 4'b0000 && zero_tb == 1'b1)
            $display ("TEST CASE 4 PASSED with counter value: %0h", Counter_tb);
        else
            $display ("TEST CASE 4 FAILED with counter value: %0h", Counter_tb);
            #100;
            $stop;
    end
    always #5 clock_tb = ~clock_tb; // Clock generation
    
    Counter DUT (
        .in(in_tb), 
        .latch(latch_tb), 
        .dec(dec_tb), 
        .clk(clock_tb),
        .zero(zero_tb), 
        .counter(Counter_tb)
        );
endmodule