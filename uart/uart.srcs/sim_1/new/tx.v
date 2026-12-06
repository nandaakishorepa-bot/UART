`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 18:01:48
// Design Name: 
// Module Name: tx
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tx(
    input [7:0] data_in,
    input rst,clk,start,
    output reg tx_busy,tx,tx_done
   
    );

reg [1:0]state; 
reg [3:0]count;
reg [7:0]shift_reg;
wire tick;
reg [3:0]parity;

 localparam IDLE  = 2'b00;
 localparam START = 2'b01;
 localparam DATA  = 2'b10;
 localparam STOP  = 2'b11;

always @(posedge clk) begin 
    
    if(rst) begin
        shift_reg <= 8'b0;
        state <= IDLE;
        count <= 0;
        parity <= 0;
        tx_busy <= 1'b0;
        tx_done <= 1'b0;
        tx <= 1'b1;
    end  
    
    else begin 
        
        case(state)
            IDLE: begin  
                if(start==1'b0) begin
                  state <= START;
                  parity <= 0;
                  tx_busy <= 1'b1;
                  tx_done <= 1'b0;
                  shift_reg <= data_in;
                end
             end           
             START: begin
                tx <= 1'b0;
                if(tick)begin
                    state <= DATA;
                    count <= 0;   
                end 
             end
             DATA: begin
                tx <= shift_reg[0];
                if(tx)  parity = parity + 1;
                 
                
                if(tick)begin 
                  shift_reg <= shift_reg >> 1;
                  if(count == 7)begin
                    tx <= parity[0];
                    state <= STOP;
                    count <= 0;
                  end
                  else begin
                    count = count + 1;
                  end
                end
              end
            STOP: begin
                tx <= 1'b1;
              if(tick)begin
                state <= IDLE;
                tx_done <= 1'b1;
                tx_busy <= 1'b0;
              end
            end
            default:state <= IDLE;  
              
                
              
    
        endcase
    end
end
endmodule