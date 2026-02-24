`default_nettype none
module vec_mat_mult(
    input wire clk,
    input wire reset_n,         // synchronous reset
    input wire [7:0] v0,             // first 8-bit entity of the 2 x 1 input vector
    input wire [7:0] v1,             // second 8-bit entity of the 2 x 1 input vector
    output reg [7:0] r0,        // first 8-bit entity of the 2 x 1 output vector
    output reg [7:0] r1         // second 8-bit entity of the 2 x 1 output vector
);

    // Internal 2x2 weight matrix
    reg [7:0] m00 = 8'd3;       // first row, first column
    reg [7:0] m01 = 8'd2;       // first row, second column
    reg [7:0] m10 = 8'd1;       // second row, first column
    reg [7:0] m11 = 8'd4;       // second row, second column

    // Temporary wider registers for computation
    reg [15:0] temp0;
    reg [15:0] temp1;

    always @(posedge clk) begin
        if (!reset_n) begin
            r0 <= 8'd0;
            r1 <= 8'd0;
            temp0 <= 16'd0;
            temp1 <= 16'd0;
        end
        else begin
            // Compute dot products
            temp0 <= v0*m00 + v1*m01;
            temp1 <= v0*m10 + v1*m11;

            // Truncate to 8-bit outputs
            r0 <= temp0[7:0];
            r1 <= temp1[7:0];
        end
    end

endmodule