/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_lock_puzzle (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);


wire match3 =  ui_in[3];
wire match2 = ~ui_in[2];
wire match1 =  ui_in[1];
wire match0 = ~ui_in[0];
wire [2:0] match_count = match3 + match2 + match1 + match0;

  // cold output
  assign uo_out[0] = (match_count < 2);
  // warm output
  assign uo_out[1] = (match_count == 2) || (match_count == 3);
  //correct output
  assign uo_out[2] = (match_count ==4);
  assign uo_out[7:3] = 5'b00000;
  assign uio_out = 0;
  assign uio_oe  = 0;

  wire _unused = &{ena, clk, rst_n, 1'b0};

endmodule
