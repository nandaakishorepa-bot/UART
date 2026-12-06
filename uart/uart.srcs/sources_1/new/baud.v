`timescale 1ns / 1ps



module baud(
    input clk,rst,
    output reg tick,half_tick
    );

    localparam integer CLKS_PER_BIT = 10417;

    reg [13:0] count;
   
    always @(posedge clk) begin

        if (rst) begin
            count <= 1;
            tick <= 0;
            half_tick <= 0;
        end

        else begin
            if (count == CLKS_PER_BIT/2) half_tick <= 1;
            else if(tick) half_tick <= 1;
            else half_tick <= 0;
            
            if (count == CLKS_PER_BIT) begin
                count <= 1;
                tick <= 1;
            end

            else begin
                count <= count + 1;
                tick <= 0;
            end

        end
    end

endmodule

