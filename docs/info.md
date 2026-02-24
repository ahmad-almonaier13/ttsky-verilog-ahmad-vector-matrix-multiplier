<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project implements a 2x1 vector multiplied by a 2x2 matrix in Verilog.  
- Inputs: `ui_in` (first vector element, 8-bit) and `uio_in` (second vector element, 8-bit).  
- Internal 2x2 weight matrix: m00= 3, m01=2, m10=1, m11=4.
- The module computes the dot products: 
-r0 = v0m00 + v1m01
-r1 = v0m10 + v1m11
- Outputs `r0` and `r1` are 8-bit each; any overflow is truncated.  
- A clock (`clk`) and synchronous reset (`rst_n`) are used to control the computation timing.

## How to test

- Use **Cocotb** to run simulations:  
1. Apply a clock to the `clk` input.  
2. Apply `rst_n = 0` for a few cycles to reset the module, then set `rst_n = 1`.  
3. Drive test vectors to `ui_in` and `uio_in`.  
4. Observe `uo_out` and `uio_out` for expected outputs.  
- Example test vectors: `(10,20), (0,0), (15,1), (5,5), (100,50)`  
- Cocotb assertions compare the DUT outputs to expected results.
- Do not forget to deploy pages for gds viewer to work.

## External hardware

A seven-degment can be used to see the results of the output vector multiplication
