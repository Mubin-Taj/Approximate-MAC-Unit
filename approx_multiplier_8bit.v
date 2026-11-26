//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2026 10:29:00
// Design Name: 
// Module Name: approx_multiplier_8bit
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
`timescale 1ns /1ps
module approx_multiplier_8bit (
    input  wire [7:0] A,
    input  wire [7:0] B,
    output wire [15:0] P
);

    wire [15:0] exact_product;
    wire [3:0] approx_lsb;

    // Exact reference multiplication
    assign exact_product = A * B;

    // Approximate LSB partial-product columns
    assign approx_lsb[0] =
        (A[0] & B[0]);

    assign approx_lsb[1] =
        (A[1] & B[0]) |
        (A[0] & B[1]);

    assign approx_lsb[2] =
        (A[2] & B[0]) |
        (A[1] & B[1]) |
        (A[0] & B[2]);

    assign approx_lsb[3] =
        (A[3] & B[0]) |
        (A[2] & B[1]) |
        (A[1] & B[2]) |
        (A[0] & B[3]);

    // Replace four LSBs with OR-based approximation
    assign P = {
        exact_product[15:4],
        approx_lsb
    };

endmodule


