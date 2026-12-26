module and_gate_tb;
  reg a;
  reg b;
  wire y;
  
  and_gate dut(
    .a(a),
    .b(b),
    .y(y)
  );
  
  initial begin 
    $dumpfile("dump.vcd");
    $dumpvars(1, and_gate_tb);
    $monitor("Time=%0t a=%b b=%b y=%b", $time, a, b, y);
    a = 1'b0;
    b = 1'b0;
    #10;
    
    if (y !== 0)
    	$display("FAIL");
	else
    	$display("PASS");
    
    a = 1'b0;
    b = 1'b1;
    #10;
    
    if (y !== 0)
    	$display("FAIL");
	else
    	$display("PASS");
    
    a = 1'b1;
    b = 1'b0;
    #10;
    
    if (y !== 0)
    	$display("FAIL");
	else
    	$display("PASS");
    
    a = 1'b1;
    b = 1'b1;
    #10;
    
    if (y !== 1)
    	$display("FAIL");
	else
    	$display("PASS");
  
    $finish;
  end
  
endmodule