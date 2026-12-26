module mux_2to1 (input a,b,sel, output y);
  
  assign y = (a & ~sel) | (b & sel);

  
endmodule