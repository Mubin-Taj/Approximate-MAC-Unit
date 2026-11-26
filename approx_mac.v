
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.11.2026 20:59:20
// Design Name: 
// Module Name: approx_mac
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
module approx_mac (
    input  wire        clk,
    input  wire        rst,
    input  wire        clr_acc,
    input  wire [7:0]  A,
    input  wire [7:0]  B,
    output reg  [23:0] acc_out
);

    wire [15:0] mult_out;

    approx_multiplier_8bit mult_inst (
        .A(A),
        .B(B),
        .P(mult_out)
    );

    always @(posedge clk or posedge rst) begin
        if (rst)
            acc_out <= 24'd0;
        else if (clr_acc)
            acc_out <= 24'd0;
        else
            acc_out <= acc_out + {8'd0, mult_out};
    end

endmodule
