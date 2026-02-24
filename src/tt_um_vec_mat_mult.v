/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_vec_mat_mult (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  // All output pins must be assigned. If not used, assign to 0.
  assign uio_oe [7:0] = 8'b11111111; // All uio pins are outputs

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, uio_in, uio_out, uio_oe, 1'b0};

  // Instantiate the vector-matrix multiplication module
  vec_mat_mult vmm (
    .clk(clk),
    .reset_n(rst_n),
    .v0(ui_in[7:0]),  // Use lower 8 bits of ui_in as input vector
    .v1(uio_in[7:0]),  // Use upper 8 bits of uio_in as input vector
    .r0(uo_out[7:0]), // Output the result to lower 8 bits of uo_out
    .r1(uio_out[7:0])  // Output the result to upper 8 bits of uio_out
  );

endmodule
