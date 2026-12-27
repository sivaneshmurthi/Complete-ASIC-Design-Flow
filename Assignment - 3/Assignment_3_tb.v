`timescale 1us/1ns

module Assignment_3_tb();

    reg clk_tb;
    reg [15:0] op_A_tb;
    reg [15:0] op_B_tb;
    reg [3:0] alu_fun_tb;
    wire carry_flag_tb;
    wire arith_flag_tb;
    wire logic_flag_tb;
    wire cmp_flag_tb;
    wire shift_flag_tb;
    wire [15:0] alu_out;

    wire [3:0] Flags;


// parameters
parameter  CLK_PERIOD = 10 ;     // 100 KHz
  
  
  
assign Flags = {arith_flag_tb, logic_flag_tb , cmp_flag_tb , shift_flag_tb};
  
 
  
initial
  begin
    $dumpfile("ALU.vcd");
    $dumpvars ;
    
//initial values
clk_tb = 1'b0;
    
    $display ("*** TEST CASE 1 : Addition Without Carry ***");
    
op_A_tb = 16'd15;
op_B_tb = 16'd10;
alu_fun_tb = 4'b0000; 

#CLK_PERIOD
    
   if (alu_out == 16'd25 && carry_flag_tb == 1'b0 && Flags == 4'd8)
       $display ("Addition Without Carry IS PASSED") ;
   else
      begin
       $display ("Addition Without Carry IS FAILED") ;
      end
    
    $display ("*** TEST CASE 2 : Addition With Carry ***");
    
op_A_tb = 16'hfff2;
op_B_tb = 16'h000f;
alu_fun_tb = 4'b0000; 

#CLK_PERIOD
    
   if (alu_out == 16'h0001 && carry_flag_tb == 1'b1 && Flags == 4'd8)
       $display ("Addition With Carry IS PASSED") ;
   else
      begin
       $display ("Addition With Carry IS FAILED") ;
      end    

    $display ("*** TEST CASE 3 : Subtraction Without Borrow ***") ;

op_A_tb = 16'd15;
op_B_tb = 16'd10;
alu_fun_tb = 4'b0001; 

#CLK_PERIOD
    
   if (alu_out == 16'd5 && carry_flag_tb == 1'b0 && Flags == 4'd8)      
      $display ("Subtraction Without Borrow IS PASSED") ; 
   else
      $display ("Subtraction Without Borrow IS FAILED") ;


    $display ("*** TEST CASE 4 : Subtraction With Borrow ***") ;

op_A_tb = 16'd5;
op_B_tb = 16'd10;
alu_fun_tb = 4'b0001; 

#CLK_PERIOD
    
   if (alu_out == 16'hfffb && carry_flag_tb == 1'b1 && Flags == 4'd8)      
      $display ("Subtraction With Borrow IS PASSED") ; 
   else
      $display ("Subtraction With Borrow IS FAILED") ;

	  
    $display ("*** TEST CASE 5 : Multiplication ***") ;

op_A_tb = 16'd15;
op_B_tb = 16'd10;
alu_fun_tb = 4'b0010; 

#CLK_PERIOD
    
    if (alu_out == 16'd150 && Flags == 4'd8)         
    $display ("Multiplication IS PASSED") ; 
   else
     $display ("Multiplication IS FAILED") ;
    
    $display ("*** TEST CASE 6 : Division ***") ;
    
op_A_tb = 16'd15;
op_B_tb = 16'd10;
alu_fun_tb = 4'b0011;     

#CLK_PERIOD
    
   if (alu_out == 16'd1 && Flags == 4'd8)         
    $display ("Division IS PASSED") ; 
   else
     $display ("Division IS FAILED") ;   

    
    $display ("*** TEST CASE 7 : ANDING ***") ;
 
op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b0100;  

#CLK_PERIOD
        
   if (alu_out == 16'b0001 && Flags == 4'd4)     
    $display ("ANDING IS PASSED") ; 
   else
     $display ("ANDING IS FAILED") ;

    
    $display ("*** TEST CASE 8 : ORING ***") ;

op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b0101;  

#CLK_PERIOD
        
   if (alu_out == 16'b1011 && Flags == 4'd4)   
    $display ("ORING IS PASSED") ; 
   else
     $display ("ORING IS FAILED") ;

    
    $display ("*** TEST CASE 9 : NANDING ***") ;
 
op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b0110;  

#CLK_PERIOD
        
   if (alu_out == 16'hfffe && Flags == 4'd4)      
    $display ("NANDING IS PASSED") ; 
   else
     $display ("NANDING IS FAILED") ;

    
    $display ("*** TEST CASE 10 : NORING ***") ;

op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b0111;  

#CLK_PERIOD
        
   if (alu_out == 16'hfff4 && Flags == 4'd4)   
    $display ("NORING IS PASSED") ; 
   else
     $display ("NORING IS FAILED") ;

    
    $display ("*** TEST CASE 11 : XORING ***") ;

op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1000;  

#CLK_PERIOD
        
   if (alu_out == 16'b1010 && Flags == 4'd4)    
    $display ("XORING IS PASSED") ; 
   else
     $display ("XORING IS FAILED") ;


    $display ("*** TEST CASE 12 : XNORING ***") ;

op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1001;  

#CLK_PERIOD
        
    if (alu_out == 16'hfff5 && Flags == 4'd4)    
     $display ("XNORING IS PASSED") ; 
   else
     $display ("XNORING IS FAILED") ;
    
    
    $display ("*** TEST CASE 13 : CMP_EQ ***") ;

op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1010;  

#CLK_PERIOD
        
    if (alu_out == 16'b0000 && Flags == 4'd2)   
    $display ("CMP_EQ IS PASSED") ; 
   else
     $display ("CMP_EQ IS FAILED") ;

    
    $display ("*** TEST CASE 14 : CMP_GR ***") ;

op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1011;  

#CLK_PERIOD
        
    if (alu_out == 16'b0010 && Flags == 4'd2) 
    $display ("CMP_GR IS PASSED") ; 
   else
     $display ("CMP_GR IS FAILED") ;

    
    $display ("*** TEST CASE 15 : CMP_SM ***") ;
 
op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1100;  

#CLK_PERIOD
        
    if (alu_out == 16'b0000 && Flags == 4'd2)  
    $display ("CMP_SM IS PASSED") ; 
   else
     $display ("CMP_SM IS FAILED") ;

    
    $display ("*** TEST CASE 16 : SFT_R ***") ;
 
op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1101;  

#CLK_PERIOD
        
    if (alu_out == 16'b0100 && Flags == 4'd1)    
    $display ("SFT_R IS PASSED") ; 
   else
     $display ("SFT_R  IS FAILED") ;

    
    $display ("*** TEST CASE 17 : SFT_L ***") ;
 
op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1110;  

#CLK_PERIOD
        
    if (alu_out == 16'b10010 && Flags == 4'd1)    
    $display ("SFT_L IS PASSED") ; 
   else
     $display ("SFT_L IS FAILED") ;	 

    
    $display ("*** TEST CASE 18 : NO_FUN***") ;
 
op_A_tb = 16'b1001;
op_B_tb = 16'b0011;
alu_fun_tb = 4'b1111;  

#CLK_PERIOD
        
   if (alu_out == 16'b0000 && Flags == 4'd0)    
    $display ("NO_FUN IS PASSED") ; 
   else
     $display ("NO_FUN IS FAILED") ;	 

	 
   #100 $finish;  //finished with simulation 
end
  

// Clock Generator with 100 KHz (10 us)
always  #(CLK_PERIOD/2) clk_tb = ~ clk_tb;  

// instantiate Design Unit
Assignment_3 DUT (
    .clk(clk_tb),
    .op_A(op_A_tb),
    .op_B(op_B_tb),
    .alu_fun(alu_fun_tb),
    .carry_flag(carry_flag_tb),
    .arith_flag(arith_flag_tb),
    .logic_flag(logic_flag_tb),
    .cmp_flag(cmp_flag_tb),
    .shift_flag(shift_flag_tb),
    .alu_out(alu_out)
);

endmodule
