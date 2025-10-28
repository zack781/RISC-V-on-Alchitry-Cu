module Clockworks
(
  input CLK,
  input RESET,
  output clk,
  output resetn
);
  parameter SLOW=21;

  generate

    if (SLOW != 0) begin
      localparam slow_bit = SLOW;

      reg [slow_bit:0] slow_CLK = 0;
      always @(posedge CLK) begin
        slow_CLK <= slow_CLK + 1;
      end
      assign clk = slow_CLK[slow_bit];

      assign resetn = !RESET;
    end
    // else begin
    //   assign clk=CLK;

    //   reg[15:0] reset_cnt = 0;
    //   assign resetn = &reset_cnt;

    //   always @(posedge clk, posedge RESET) begin
    //     if (RESET) begin
    //       reset_cnt <= 0;
    //     end else begin
    //       reset_cnt <= reset_cnt + !resetn;
    //     end
    //   end
    // end
  endgenerate
endmodule

