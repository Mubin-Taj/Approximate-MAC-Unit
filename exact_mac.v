//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2026 21:03:42
// Design Name: 
// Module Name: exact_mac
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

`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2026 10:34:31
// Design Name: 
// Module Name: exact_mac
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

module exact_mac (
    input  wire        clk,
    input  wire        rst,
    input  wire        clr_acc,
    input  wire [7:0]  A,
    input  wire [7:0]  B,
    output reg  [23:0] acc_out
);

    // Exact 8-bit multiplication
    wire [15:0] exact_mult;

    assign exact_mult = A * B;

    // Exact multiply-accumulate operation
    always @(posedge clk or posedge rst) begin
        if (rst)
            acc_out <= 24'b0;
        else if (clr_acc)
            acc_out <= 24'b0;
        else
            acc_out <= acc_out + {8'b0, exact_mult};
    end

endmodule

