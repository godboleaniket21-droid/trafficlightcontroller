module tb;
  reg clk;
  wire [2:0] light;
  
  traffic_light dut(clk,light);
  
  always #5 clk = ~clk;
  
  initial begin
    clk = 0;
    #100 $finish;
  end
  
  initial begin
    $dumpvars;
    $dumpfile("dump.vcd");
    $monitor($time,"RGY: %0b",light);
  end
endmodule
