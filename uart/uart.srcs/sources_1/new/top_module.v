`timescale 1ns / 1ps

module top_module(
    inout [7:0]data_in,
    input clk,rst,start,rx,
    output tx,tx_busy,tx_done,rx_valid

    );
    
wire tick,half_tick;
reg [7:0]sub_data;

always @(*)begin
    if(start)begin
      sub_data <= data_in;
    end
end
baud (
    .tick(tick),
    .half_tick(half_tick),
    .clk(clk),
    .rst(rst) 
  );
  
tx (
    .tick(tick),
    .tx(tx),
    .tx_done(tx_done),
    .tx_busy(tx_busy),
    .clk(clk),
    .rst(rst),
    .start(start),
    .data_in(sub_data)
    );
    
rx (
    .rx(rx),
    .rx_valid(rx_valid),
    .data_in(data_in),
    .rst(rst),
    .clk(clk),
    .tick(tick),
    .half_tick(half_tick)
    );

endmodule
