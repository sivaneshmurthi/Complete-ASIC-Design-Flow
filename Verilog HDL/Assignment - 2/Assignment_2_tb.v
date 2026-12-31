`timescale 1ns/1ps

module Assignment_2_tb ();

    reg [4:0] in_tb;
    reg load_tb;
    reg up_tb;
    reg down_tb;
    reg clock_tb;
    wire high_tb;
    wire low_tb;
    wire [4:0] counter_tb;

initial 
    begin
        $dumpfile("Assignment_2.vcd");
        $dumpvars;
        clock_tb = 0;
        in_tb = 5'b01101; 
        load_tb = 1'b0; 
        up_tb = 1'b0;
        down_tb = 1'b0;
        #10;


        $display ("TEST CASE 1: Load");
        #10;
        load_tb = 1'b1;
        #10;
        if(counter_tb == 5'b01101)
            $display ("TEST CASE 1 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 1 FAILED with counter value: %0h", counter_tb);

        $display ("TEST CASE 2");
        load_tb = 1'b1;
        up_tb = 1'b1;
        #10;
        if(counter_tb == 5'b01101)
            $display ("TEST CASE 2 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 2 FAILED with counter value: %0h", counter_tb);

        $display ("TEST CASE 3: Down");
        load_tb = 1'b1;
        up_tb = 1'b0;
        down_tb = 1'b1;
        #10;
        if(counter_tb == 5'b01101)
            $display ("TEST CASE 3 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 3 FAILED with counter value: %0h", counter_tb);

        $display ("TEST CASE 4: Count Down 3");
        load_tb = 1'b0;
        #30;
        if(counter_tb == 5'd10)
            $display ("TEST CASE 4 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 4 FAILED with counter value: %0h", counter_tb);

        $display ("TEST CASE 5: Decrement to 0");
        #320
        if(counter_tb == 5'b00000 && low_tb == 1'b1 && high_tb == 1'b0)
            $display ("TEST CASE 5 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 5 FAILED with counter value: %0h", counter_tb);

        $display ("TEST CASE 6: Up and Down Together");
        up_tb = 1'b1;
        #30
        if(counter_tb == 5'd0)
            $display ("TEST CASE 6 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 6 FAILED with counter value: %0h", counter_tb);

        $display ("TEST CASE 7: Count up to 16");
        down_tb = 1'b0;
        #160
        if(counter_tb == 5'd16 && low_tb == 1'b0 && high_tb == 1'b0)
            $display ("TEST CASE 7 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 7 FAILED with counter value: %0h", counter_tb);
            
        $display ("TEST CASE 8: Count up to 31");
        #320
        if(counter_tb == 5'd31 && low_tb == 1'b0 && high_tb == 1'b1)
            $display ("TEST CASE 8 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 8 FAILED with counter value: %0h", counter_tb);
            
        $display ("TEST CASE 9: Down has priority over Up");
        down_tb = 1'b1;
        #30
        if(counter_tb == 5'd28)
            $display ("TEST CASE 9 PASSED with counter value: %0h", counter_tb);
        else
            $display ("TEST CASE 9 FAILED with counter value: %0h", counter_tb);
        
            #100;
            $stop;
    end
    always #5 clock_tb = ~clock_tb; // Clock generation
    
    Assignment_2 DUT (
        .in(in_tb), 
        .load(load_tb), 
        .up(up_tb), 
        .down(down_tb),
        .clock(clock_tb),
        .high(high_tb),
        .low(low_tb),
        .counter(counter_tb)
        );
endmodule