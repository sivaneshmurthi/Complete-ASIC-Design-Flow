module Assignment_2(
    input wire [4:0] in,
    input wire load,
    input wire up,
    input wire down,
    input wire clock,
    output wire high,
    output wire low,
    output reg [4:0] counter
    );

    always @(posedge clock) begin
        if (load)
        begin
            counter <= in;
        end 
        else if (down) 
        begin
            if (!low)
            counter <= counter - 1;
        end
        else if (up) 
        begin
            if (!high)
            counter <= counter + 1;
        end 
    end

    assign high = (counter == 5'b11111);
    assign low = (counter == 5'b00000);

endmodule