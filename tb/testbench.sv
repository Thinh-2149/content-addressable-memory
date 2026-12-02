`timescale 1ns/1ps
module testbench;
  logic clk=0, reset=1;
  logic write_en=0,invalidate=0; logic [2:0] address=0; logic [7:0] key=42,query=42; wire [7:0] match_mask;
  content_addressable_memory dut(.*);
  task tick;
    begin #2; clk=1; #2; clk=0; #2; end
  endtask
  initial begin
    $dumpfile("build/trace.vcd");
    $dumpvars(0,testbench);
    tick;
    reset=0;
    $display("ROW Reset %0d %02h",query,match_mask);
write_en=1; address=2; tick; if(match_mask!==4) $fatal;
$display("ROW Write_R2 %0d %02h",query,match_mask);
address=5; tick; if(match_mask!==36) $fatal;
$display("ROW Write_R5 %0d %02h",query,match_mask);
write_en=0; invalidate=1; address=2; tick; if(match_mask!==32) $fatal;
$display("ROW Clear_R2 %0d %02h",query,match_mask);
    invalidate=0; query=99; #1; if(match_mask!==0) $fatal(1,"Absent key");
reset=1; tick; query=42; #1; if(match_mask!==0) $fatal(1,"Reset must invalidate every row");
    $display("CHECK_OK");
    $finish;
  end
endmodule
