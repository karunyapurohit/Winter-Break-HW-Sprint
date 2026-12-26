module mux_2to1_tb;
  
  reg a;
  reg b;
  reg sel;
  wire y;
  integer i;
  
  mux_2to1 dut(
    .a(a),
    .b(b),
    .sel(sel),
    .y(y)
  );
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1, mux_2to1_tb);
    $monitor("Time=%0t a=%b b=%b sel=%b y=%b", $time, a, b,sel,  y);
  
   
  	for (i = 0; i < 8; i = i + 1) begin
      {a, b, sel} = i[2:0];
    	#10;
      if (y !== (sel ? b:a))
      	$display("FAIL");
      else
        $display("PASS");
    
    end

   
  
	$finish;
  end
  
endmodule