`timescale 1us/1us

module ALU_TOP_tb ();


parameter OP_DATA_WIDTH = 16;
parameter Arith_OUT_WIDTH = OP_DATA_WIDTH + OP_DATA_WIDTH; // full width is constrained by multiplication
parameter Logic_OUT_WIDTH = OP_DATA_WIDTH;
parameter Shift_OUT_WIDTH = OP_DATA_WIDTH + 1;
parameter CMP_OUT_WIDTH = 2;

parameter CLK_PERIOD = 10; // Clock period in time units
parameter HIGH_PERIOD = 0.6 * CLK_PERIOD; // High time for 60% duty cycle
parameter LOW_PERIOD = 0.4 * CLK_PERIOD; // Low time for 40% duty cycle


    reg signed [OP_DATA_WIDTH-1:0] A_tb;
    reg signed [OP_DATA_WIDTH-1:0] B_tb;
    reg [3:0] ALU_FUN_tb;
    reg ALU_Enable_tb;
    reg clk_tb;
    reg rst_tb;
    wire Arith_Flag_tb;
    wire [Arith_OUT_WIDTH-1:0] Arith_OUT_tb;
    wire [Logic_OUT_WIDTH-1:0] Logic_OUT_tb;
    wire Logic_Flag_tb;
    wire [Shift_OUT_WIDTH-1:0] Shift_OUT_tb;
    wire Shift_Flag_tb;
    wire [CMP_OUT_WIDTH-1:0] CMP_OUT_tb;
    wire CMP_Flag_tb;


wire [3:0] Flags;

assign Flags = {Arith_Flag_tb, Logic_Flag_tb, CMP_Flag_tb, Shift_Flag_tb};


initial
 begin 
    $dumpfile("ALU_tb.vcd");
    $dumpvars;

clk_tb = 1'b0;
rst_tb = 1'b1;

#CLK_PERIOD 
rst_tb = 1'b0; // Assert reset

#CLK_PERIOD
rst_tb = 1'b1; // Deassert reset

$display ("*** TEST CASE 1: ADDITION -- NEG + NEG ***");
A_tb = 'shFFFC;
B_tb = 'shFFF6;
ALU_FUN_tb = 4'b0000; // Addition

#CLK_PERIOD;

    if (Arith_OUT_tb == -'d14 && Flags == 4'd8) begin
        $display("Test Case 1 Passed: Addition of two negative numbers is correct.");
    end else begin
        $display("Test Case 1 Failed: Expected -14, got %d. Flags: %b", Arith_OUT_tb, Flags);
    end

      $display ("*** TEST CASE 2 -- Addition -- NEG + POS ***");
A_tb = 'shFFEA;  // -22
B_tb = 'sh001F;  // 31
ALU_FUN_tb = 4'b0000;

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd9 && Flags == 4'd8)
       $display ("Addition %0d + %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ;
   else
      begin
       $display ("Addition %0d + %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;
      end

    $display ("*** TEST CASE 3 -- Addition -- POS + NEG ***");

// A_TB = 'd227    
A_tb = 'sh00E3;
// B_TB = -'d22    
B_tb = 'shFFEA;
ALU_FUN_tb = 4'b0000; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd205 && Flags == 4'd8)
       $display ("Addition %0d + %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ;
   else
      begin
       $display ("Addition %0d + %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;
      end
	  
    $display ("*** TEST CASE 4 -- Addition -- POS + POS ***");

// A_TB = 'd19    
A_tb = 'sh0013;
// B_TB = 'd31    
B_tb = 'sh001F;
ALU_FUN_tb = 4'b0000; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd50 && Flags == 4'd8)
       $display ("Addition %0d + %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ;
   else
      begin
       $display ("Addition %0d + %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;
      end
	

    $display ("*** TEST CASE 5 -- Subtraction -- NEG - NEG  ***") ;

// A_TB = -'d22    
A_tb = 'shFFEA;
// B_tb = -'d10    
B_tb = 'shFFF6;
ALU_FUN_tb = 4'b0001; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == -'d12 && Flags == 'd8)      
      $display ("Subtraction %0d - %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Subtraction %0d - %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

    $display ("*** TEST CASE 6 -- Subtraction -- NEG - POS  ***") ;

// A_tb = -'d22    
A_tb = 'shFFEA;
// B_tb = 'd5    
B_tb = 'sh0005;
ALU_FUN_tb = 4'b0001; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == -'d27 && Flags == 'd8)      
      $display ("Subtraction %0d - %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Subtraction %0d - %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 7 -- Subtraction -- POS - NEG  ***") ;

// A_tb = 'd163    
A_tb = 'sh00A3;
// B_tb = -'d7    
B_tb = 'shFFF9;
ALU_FUN_tb = 4'b0001; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd170 && Flags == 'd8)      
      $display ("Subtraction %0d - %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Subtraction %0d - %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 8 -- Subtraction -- POS - POS  ***") ;

// A_tb = 'd12    
A_tb = 'sh000C;
// B_tb = 'd7    
B_tb = 'sh0007;
ALU_FUN_tb = 4'b0001; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd5 && Flags == 'd8)      
      $display ("Subtraction %0d - %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Subtraction %0d - %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;	
	  
	  
    $display ("*** TEST CASE 9 -- Multiplication -- NEG * NEG  ***") ;

// A_TB = -'d22    
A_tb = 'shFFEA;
// B_tb = -'d10    
B_tb = 'shFFF6;
ALU_FUN_tb = 4'b0010; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd220 && Flags == 'd8)      
      $display ("Multiplication %0d * %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Multiplication %0d * %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 10 -- Multiplication -- NEG * POS  ***") ;

// A_tb = -'d22    
A_tb = 'shFFEA;
// B_tb = 'd5    
B_tb = 'sh0005;
ALU_FUN_tb = 4'b0010; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == -'d110 && Flags == 'd8)      
      $display ("Multiplication %0d * %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Multiplication %0d * %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 11 -- Multiplication -- POS * NEG  ***") ;

// A_tb = 'd10   
A_tb = 'sh000A;
// B_tb = -'d7    
B_tb = 'shFFF9;
ALU_FUN_tb = 4'b0010; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == -'d70 && Flags == 'd8)      
      $display ("Multiplication %0d * %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Multiplication %0d * %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 12 -- Multiplication -- POS * POS  ***") ;

// A_tb = 'd12    
A_tb = 'sh000C;
// B_tb = 'd20    
B_tb = 'sh0014;
ALU_FUN_tb = 4'b0010; 

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd240 && Flags == 'd8)      
      $display ("Multiplication %0d * %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Multiplication %0d * %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;	  
	  

    $display ("*** TEST CASE 13 -- Division -- NEG / NEG  ***") ;

// A_tb = -'d22    
A_tb = 'shFFEA;
// B_tb = -'d10    
B_tb = 'shFFF6;
ALU_FUN_tb = 4'b0011;     

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd2 && Flags == 'd8)      
      $display ("Division %0d / %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Division %0d / %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 14 -- Division -- NEG / POS  ***") ;

// A_tb = -'d150    
A_tb = 'shFF6A;
// B_tb = 'd5    
B_tb = 'sh0005;
ALU_FUN_tb = 4'b0011;     

#CLK_PERIOD
    
   if (Arith_OUT_tb == -'d30 && Flags == 'd8)      
      $display ("Division %0d / %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Division %0d / %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 15 -- Division -- POS / NEG  ***") ;

// A_tb = 'd10   
A_tb = 'sh000A;
// B_tb = -'d2    
B_tb = 'shFFFE;
ALU_FUN_tb = 4'b0011;     

#CLK_PERIOD
    
   if (Arith_OUT_tb == -'d5 && Flags == 'd8)      
      $display ("Division %0d / %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Division %0d / %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;

	  
    $display ("*** TEST CASE 16 -- Division -- POS / POS  ***") ;

// A_tb = 'd20    
A_tb = 'sh0014;
// B_tb = 'd20    
B_tb = 'sh0014;
ALU_FUN_tb = 4'b0011;     

#CLK_PERIOD
    
   if (Arith_OUT_tb == 'd1 && Flags == 'd8)      
      $display ("Division %0d / %0d IS PASSED = %0d",A_tb,B_tb,Arith_OUT_tb) ; 
   else
      $display ("Division %0d / %0d IS FAILED = %0d",A_tb,B_tb,Arith_OUT_tb) ;	 	  

    
    $display ("*** TEST CASE 17 -- ANDING -- ***") ;
 
A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b0100;  

#CLK_PERIOD
        
   if (Logic_OUT_tb == 'b0001 && Flags == 'd4)     
    $display ("ANDING IS PASSED") ; 
   else
     $display ("ANDING IS FAILED") ;

    
    $display ("*** TEST CASE 18 -- ORING -- ***") ;

A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b0101;  

#CLK_PERIOD
        
   if (Logic_OUT_tb == 'b1011 && Flags == 'd4)   
    $display ("ORING IS PASSED") ; 
   else
     $display ("ORING IS FAILED") ;

    
    $display ("*** TEST CASE 19 -- NANDING -- ***") ;
 
A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b0110;  

#CLK_PERIOD
        
   if (Logic_OUT_tb == 'hfffe && Flags == 'd4)      
    $display ("NANDING IS PASSED") ; 
   else
     $display ("NANDING IS FAILED") ;

    
    $display ("*** TEST CASE 20 -- NORING -- ***") ;

A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b0111;  

#CLK_PERIOD
        
   if (Logic_OUT_tb == 'hfff4 && Flags == 'd4)   
    $display ("NORING IS PASSED") ; 
   else
     $display ("NORING IS FAILED") ;

    
    $display ("*** TEST CASE 21 -- NOP -- ***") ;

A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1000;  

#CLK_PERIOD
        
   if (CMP_OUT_tb == 3'b0 && Flags == 'd2)    
    $display ("NOP IS PASSED") ; 
   else
     $display ("NOP IS FAILED") ;


    $display ("*** TEST CASE 22 -- CMP_EQ -- ***") ;

A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1001;  

#CLK_PERIOD
        
    if (CMP_OUT_tb == 3'b0 && Flags == 'd2)    
     $display ("CMP_EQ IS PASSED") ; 
   else
     $display ("CMP_EQ IS FAILED") ;
    
    
    $display ("*** TEST CASE 23 -- CMP_GR -- ***") ;

A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1010;  

#CLK_PERIOD
        
    if (CMP_OUT_tb == 3'b10 && Flags == 'd2)   
    $display ("CMP_GR IS PASSED") ; 
   else
     $display ("CMP_GR IS FAILED") ;

    
    $display ("*** TEST CASE 24 -- CMP_LS -- ***") ;

A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1011;  

#CLK_PERIOD
        
    if (CMP_OUT_tb == 3'b0 && Flags == 'd2) 
    $display ("CMP_LS IS PASSED") ; 
   else
     $display ("CMP_LS IS FAILED") ;

    
    $display ("*** TEST CASE 25 -- A_SF_R -- ***") ;
 
A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1100;  

#CLK_PERIOD
        
    if (Shift_OUT_tb == 'b0100 && Flags == 'd1)  
    $display ("A_SF_R IS PASSED") ; 
   else
     $display ("A_SF_R IS FAILED") ;

    
    $display ("*** TEST CASE 26 -- A_SF_L -- ***") ;
 
A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1101;  

#CLK_PERIOD
        
    if (Shift_OUT_tb == 'b10010 && Flags == 'd1)    
    $display ("A_SF_L IS PASSED") ; 
   else
     $display ("A_SF_L IS FAILED") ;

    
    $display ("*** TEST CASE 27 -- B_SF_R -- ***") ;
 
A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1110;  

#CLK_PERIOD
        
    if (Shift_OUT_tb == 'b01 && Flags == 'd1)    
    $display ("B_SF_R IS PASSED") ; 
   else
     $display ("B_SF_R IS FAILED") ;	 

    
    $display ("*** TEST CASE 28 -- B_SF_L -- ***") ;
 
A_tb = 'b1001;
B_tb = 'b0011;
ALU_FUN_tb = 4'b1111;  

#CLK_PERIOD
        
   if (Shift_OUT_tb == 'b0110 && Flags == 'd1)    
    $display ("B_SF_L IS PASSED") ; 
   else
     $display ("B_SF_L IS FAILED") ;	 
	 
   #100 $stop;  //finished with simulation 
  end
  
  
// Clock Generator with 100 KHz (10 us)
  always  
   begin
    #LOW_PERIOD  clk_tb = ~ clk_tb ;
    #HIGH_PERIOD clk_tb = ~ clk_tb ;
   end

   // instantiate Design Unit
ALU_TOP # (.OP_DATA_WIDTH(OP_DATA_WIDTH)) DUT (
.A(A_tb), 
.B(B_tb),
.ALU_FUN(ALU_FUN_tb),
.clk(clk_tb),
.rst(rst_tb),
.Arith_OUT(Arith_OUT_tb),
.Arith_Flag(Arith_Flag_tb),
.LOGIC_OUT(Logic_OUT_tb),
.LOGIC_Flag(Logic_Flag_tb),
.Shift_OUT(Shift_OUT_tb),
.Shift_Flag(Shift_Flag_tb),
.CMP_OUT(CMP_OUT_tb),
.CMP_Flag(CMP_Flag_tb)
);

endmodule
