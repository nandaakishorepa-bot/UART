

module rx(
    input rx,clk,rst,tick,half_tick,
    output reg [7:0]data_in,
    output reg rx_valid

    );
reg parity;    
reg [2:0]state; 
reg [3:0]count;

 localparam IDLE  = 3'b000;
 localparam START = 3'b001;
 localparam DATA  = 3'b010;
 localparam PAR  = 3'b011;
 localparam STOP = 3'b100;
always @(posedge clk )begin 
    
    if(rst)begin 
      
      data_in <= 0;
      count <= 0;
      parity <= 0;
      state <= IDLE;
      rx_valid <= 1'b0;
    end  
    else begin  
      case(state) 
        IDLE: begin 
              if(half_tick && !rx)begin
               state <= START; 
               rx_valid <= 1'b0;
               parity <= 0;
              end                 
        end
        START: begin
               if(!rx && half_tick)begin
                 state <= DATA;
                 count <= 0;
               end
               else state <= IDLE;
        end 
        DATA: begin
            
              if(tick) begin 
                data_in[count] <= rx;
                if(rx) parity <= ~parity;
                if(count == 7) begin
                  state <= PAR;
                  count <=0;
                end
                else begin
                  
                  
                  count <= count +1;
                end
              end 
          end
         PAR: begin
             if(tick)begin  
               if(parity==rx)begin
                 rx_valid <= 1'b1;
                 
               end
             state <= STOP;
            end    
        end           
        STOP: if(tick) state <= IDLE;
        default:state <= IDLE;      
      endcase
    end 
     
    
    


end 


endmodule
    