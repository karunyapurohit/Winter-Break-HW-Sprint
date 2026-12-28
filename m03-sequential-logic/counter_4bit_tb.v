/*we need to test a few things in this tb
our verification plan is
1. initial reset --> count 0
2. enable count: count inc
3. disable count: holds onto prev. value
4. re-enable count: starts from prev. held value
5. rollover: should go back from 15 --> 0
6. reset while countining: count 0
7. resent + enable at same time: reset > en
*/

module counter_4bit_tb;
  reg clk;
  reg rst;
  reg en;
  wire [3:0] count;
  
  counter_4bit dut (
    .clk(clk),
    .rst(rst),
    .en(en),
    .count(count)
  
  );
  
  //clock generator to toggle
  initial clk = 1'b0;
  always #5 clk = ~clk;
  
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(1, counter_4bit_tb);
    $monitor("Time=%0t clk=%b rst=%b en=%b count=%b", $time, clk, rst, en, count);
  
    //1. initial reset
    
    rst = 1'b1;
    en = 1'b0;
    
    @(posedge clk);
    @(negedge clk);
    
    if (count !== 4'b000)
      $display("1. FAIL: initial reset");
    else
      $display("1. PASS: initial reset");
    
    //count to 3
    
    rst = 1'b0;
    en = 1'b1;
    
    repeat (3) @(posedge clk);
    @(negedge clk);
    
    if (count !== 4'b0011)
      $display("2. FAIL: count to 3");
    else
      $display("2. PASS: count to 3");
      
    //3. disable count
    
    rst = 1'b0;
    en = 1'b0;
    
    repeat (3) @(posedge clk);
    @(negedge clk);
    
    if (count !== 4'b0011)
      $display("3. FAIL: disable hold");
    else
      $display("3. PASS: disable hold");
               
	// 4. re-enable count
               
    rst = 1'b0;
    en = 1'b1;
    
    repeat (2) @(posedge clk);
    @(negedge clk);
    
    if (count !== 4'b0101)
      $display("4. FAIL: hold count to 5");
    else
      $display("4. PASS: hold count to 5");
               
    // 5. rollover test

    rst = 1'b0;
    en = 1'b1;

    repeat (10) @(posedge clk);
    @(negedge clk);

    if (count !== 4'd15)
      $display("5a. FAIL: Expected 15, got %0d", count);
    else
      $display("5a. PASS: Reached 15");

    @(posedge clk);
    @(negedge clk);

    if (count !== 4'd0)
      $display("5b. FAIL: Rollover, got %0d", count);
    else
      $display("5b. PASS: Rollover from 15 to 0");


    // 6. Reset while counting

    rst = 1'b0;
    en = 1'b1;

    repeat (6) @(posedge clk);
    @(negedge clk);

    rst = 1'b1;
    en = 1'b0;

    @(posedge clk);
    @(negedge clk);

    if (count !== 4'd0)
      $display("6. FAIL: Reset while counting");
    else
      $display("6. PASS: Reset while counting");


    // 7. Reset priority over enable

    rst = 1'b0;
    en = 1'b1;

    repeat (3) @(posedge clk);
    @(negedge clk);

    rst = 1'b1;
    en = 1'b1;

    @(posedge clk);
    @(negedge clk);

    if (count !== 4'd0)
      $display("7. FAIL: Reset priority");
    else
      $display("7. PASS: Reset priority");

    $finish;
  end

endmodule
    
    
 
  
  
  
  
  
  
  
  
  
  
    