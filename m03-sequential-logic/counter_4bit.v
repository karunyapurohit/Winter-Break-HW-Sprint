module counter_4bit (input clk, rst, en, output reg [3:0] count);
  
  always @(posedge clk) begin
    
    if (rst == 1'b1)
      count <= 4'b0;
    
    else begin
      if (en == 1'b1)
        count <= count + 1;
      
    end
  end
  
endmodule