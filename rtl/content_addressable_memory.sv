module content_addressable_memory(
  input logic clk, reset, write_en, invalidate,
  input logic [2:0] address, input logic [7:0] key, query,
  output logic [7:0] match_mask
);
  logic [7:0] entries [0:7];
  logic [7:0] valid;
  always_ff @(posedge clk) begin
    if (reset) valid <= 0;
    else if (invalidate) valid[address] <= 0;
    else if (write_en) begin
      entries[address] <= key;
      valid[address] <= 1;
    end
  end
  for (genvar i=0; i<8; i++)
    assign match_mask[i] = valid[i] && entries[i] == query;
endmodule
